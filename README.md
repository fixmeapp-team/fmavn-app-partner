# fmavn-app-partner

**FixMeApp - Partners**, the app for repair pros, on iOS, Android and web. One Flutter codebase ([ADR 0011](https://github.com/fixmeapp-team/fmavn-contracts/blob/main/docs/adr/0011-flutter-for-mobile-and-web-apps.md)). The app for customers is [`fmavn-app-customer`](https://github.com/fixmeapp-team/fmavn-app-customer).

## Run it

1. Install Flutter 3.50.4, for example with `tool/install_flutter.sh ~/flutter-3.50.4`, and put its `bin` folder in your `PATH`.
2. Start the API as its [README](https://github.com/fixmeapp-team/fmavn-api) says. It listens on `http://localhost:8080`.
3. Start the app:

```sh
flutter run                                                    # iOS simulator or browser
flutter run --dart-define=API_ORIGIN=http://10.0.2.2:8080      # Android emulator
```

## Settings

Given when the app is built, with `--dart-define=NAME=value`:

| Name | Meaning | Default |
|---|---|---|
| `API_ORIGIN` | Scheme, host and port of the API | `http://localhost:8080` |

## Checks

CI runs these on every pull request, and builds the app for web, Android and iOS:

```sh
dart format $(git ls-files 'lib/*.dart' 'test/*.dart')
flutter analyze
flutter test
```

## Where things are

| Folder | Content |
|---|---|
| `lib/app_shell` | The root of the app, its settings, and `app_brand.dart` with everything that differs from FixMeApp |
| `lib/app_theme` | Colours of the design in light and dark, and the fonts |
| `lib/app_language` | Language choice: Vietnamese, English, Japanese |
| `lib/l10n` | Every text of the app. `app_vi.arb` is the template; a text missing elsewhere falls back to Vietnamese |
| `lib/api_access` | Creates the API client |
| `packages/fmavn_api_client` | Generated from a released contract. Never edit it; run `tool/generate_api_client.sh` |
| `assets/fonts` | Be Vietnam Pro, and Noto Sans JP cut down to the characters of JIS X 0208. Both have the SIL Open Font License |
