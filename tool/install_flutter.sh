#!/bin/sh
# Installs the Flutter version this app is built with into the given folder.
# CI uses it; on a computer it is one way to get the same version.
set -eu

FLUTTER_VERSION=3.50.4
FLUTTER_COMMIT=fd84ba6db81a704a5cc59ea539c3ecc244c930b3

install_folder=${1:?Usage: tool/install_flutter.sh <folder>}

git clone --quiet --depth 1 --branch "$FLUTTER_VERSION" https://github.com/flutter/flutter.git "$install_folder"
installed_commit=$(git -C "$install_folder" rev-parse HEAD)
if [ "$installed_commit" != "$FLUTTER_COMMIT" ]; then
  echo "Flutter $FLUTTER_VERSION is commit $installed_commit, expected $FLUTTER_COMMIT" >&2
  exit 1
fi
"$install_folder/bin/flutter" --version
