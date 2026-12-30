# fmavn-app-partner: FixMeApp - Partners, for repair pros

Flutter app for iOS, Android and web. Mobile comes first; limits on web are acceptable when they are written down. Commands and folders are in [`README.md`](README.md).

## Sources of truth

- **API**: `packages/fmavn_api_client`, generated from a released `fmavn-contracts`. Never edit it and never call an endpoint by hand.
- **Decisions**: `fmavn-contracts/docs/adr/`.
- **Names**: `.claude/skills/naming-conventions`. Names fixed by Flutter (`build`, `createState`, `main.dart`), by tools (`l10n`) or by the generated client are exceptions.

## Rules

- The brand is **FixMeApp**, never "FixMe". This app is **FixMeApp - Partners**; the customer app is **FixMeApp**.
- `lib/` is the same in `fmavn-app-customer`, except `lib/app_shell/app_brand.dart` and the texts in `lib/l10n` (fmavn-contracts ADR 0013). Make a change that both apps need in both repositories.
- Import Material widgets from `package:material_ui/material_ui.dart`; the copy inside the Flutter SDK is the old one.
- No text in code: add it to `lib/l10n/app_vi.arb`, `app_en.arb` and `app_ja.arb`.
- No colour in code: use `ColorTokens.of(context)`.
- Never log or print a phone number, a code or a token.
