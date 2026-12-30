#!/bin/sh
# Generates packages/fmavn_api_client from a released version of fmavn-contracts.
# To move to a newer contract, change CONTRACT_VERSION and CONTRACT_CHECKSUM and
# run this again. Needs Java 11 or newer and Flutter.
set -eu

CONTRACT_VERSION=v0.1.0
CONTRACT_CHECKSUM=963f93d728b6f46a1356ed1dc48263b88575b89c9792cfeeb964a9ebcfb54a2f
GENERATOR_VERSION=7.25.0
GENERATOR_CHECKSUM=41ce4f6b07f196676439d710759fa1ced7a08066d06ff1bf314681470289efae

project_folder=$(cd "$(dirname "$0")/.." && pwd)
client_folder="$project_folder/packages/fmavn_api_client"
work_folder=$(mktemp -d)
trap 'rm -rf "$work_folder"' EXIT

download_file() {
  curl -fsSL -o "$work_folder/$1" "$2"
  downloaded_checksum=$(openssl dgst -sha256 -r "$work_folder/$1" | cut -d ' ' -f 1)
  if [ "$downloaded_checksum" != "$3" ]; then
    echo "$2 does not have the expected checksum" >&2
    exit 1
  fi
}

download_file openapi.yaml "https://github.com/fixmeapp-team/fmavn-contracts/releases/download/$CONTRACT_VERSION/openapi.yaml" "$CONTRACT_CHECKSUM"
download_file generator.jar "https://repo1.maven.org/maven2/org/openapitools/openapi-generator-cli/$GENERATOR_VERSION/openapi-generator-cli-$GENERATOR_VERSION.jar" "$GENERATOR_CHECKSUM"

java -jar "$work_folder/generator.jar" generate \
  --input-spec "$work_folder/openapi.yaml" \
  --generator-name dart-dio \
  --output "$work_folder/client" \
  --additional-properties "pubName=fmavn_api_client,pubVersion=${CONTRACT_VERSION#v}" \
  --global-property apiDocs=false,modelDocs=false,apiTests=false,modelTests=false

rm -rf "$client_folder"
mkdir -p "$client_folder"
cp -R "$work_folder/client/lib" "$work_folder/client/pubspec.yaml" "$client_folder/"
cd "$client_folder"
flutter pub get
dart run build_runner build
rm -rf .dart_tool pubspec.lock
