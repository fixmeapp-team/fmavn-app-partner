import 'dart:ui';

import 'package:flutter_test/flutter_test.dart';
import 'package:fmavn_app_partner/app_language/language_controller.dart';
import 'package:fmavn_app_partner/app_language/language_option.dart';
import 'package:fmavn_app_partner/l10n/generated/app_texts_ja.dart';
import 'package:fmavn_app_partner/l10n/generated/app_texts_vi.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  Future<LanguageController> createController(
    List<Locale> deviceLocales,
  ) async => LanguageController(
    sharedPreferences: await SharedPreferences.getInstance(),
    deviceLocales: deviceLocales,
  );

  setUp(() => SharedPreferences.setMockInitialValues({}));

  test('uses the first device language that the app has', () async {
    final languageController = await createController(const [
      Locale('fr', 'FR'),
      Locale('ja', 'JP'),
      Locale('en', 'US'),
    ]);
    expect(languageController.currentLanguage, LanguageOption.japanese);
  });

  test('uses Vietnamese on a device in French', () async {
    final languageController = await createController(const [Locale('fr')]);
    expect(languageController.currentLanguage, LanguageOption.vietnamese);
  });

  test('remembers the choice over the device language', () async {
    final firstController = await createController(const [Locale('en')]);
    await firstController.chooseLanguage(LanguageOption.japanese);
    final restartedController = await createController(const [Locale('en')]);
    expect(restartedController.currentLanguage, LanguageOption.japanese);
  });

  test('a text missing in Japanese is shown in Vietnamese', () {
    // `appTitle` is only in app_vi.arb.
    expect(AppTextsJa().appTitle, AppTextsVi().appTitle);
  });
}
