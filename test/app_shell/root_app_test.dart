import 'package:flutter_test/flutter_test.dart';
import 'package:fmavn_app_partner/app_language/language_controller.dart';
import 'package:fmavn_app_partner/app_language/language_option.dart';
import 'package:fmavn_app_partner/app_shell/app_brand.dart';
import 'package:fmavn_app_partner/app_shell/root_app.dart';
import 'package:fmavn_app_partner/app_theme/color_tokens.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  late LanguageController languageController;

  Future<void> startApp(WidgetTester widgetTester) async {
    SharedPreferences.setMockInitialValues({});
    languageController = LanguageController(
      sharedPreferences: await SharedPreferences.getInstance(),
      deviceLocales: const [Locale('vi')],
    );
    await widgetTester.pumpWidget(
      RootApp(languageController: languageController),
    );
    await widgetTester.pumpAndSettle();
  }

  testWidgets('starts and changes language without a restart', (
    widgetTester,
  ) async {
    await startApp(widgetTester);
    expect(find.text('FixMeApp - Partners'), findsOneWidget);
    expect(find.text('Màn hình chính sẽ sớm có mặt.'), findsOneWidget);

    await languageController.chooseLanguage(LanguageOption.english);
    await widgetTester.pumpAndSettle();
    expect(find.text('The home screen is coming soon.'), findsOneWidget);

    await languageController.chooseLanguage(LanguageOption.japanese);
    await widgetTester.pumpAndSettle();
    expect(find.text('ホーム画面は準備中です。'), findsOneWidget);
  });

  testWidgets('follows the light and dark setting of the device', (
    widgetTester,
  ) async {
    addTearDown(
      widgetTester.platformDispatcher.clearPlatformBrightnessTestValue,
    );
    await startApp(widgetTester);
    ColorTokens readColors() =>
        ColorTokens.of(widgetTester.element(find.byType(Scaffold)));
    expect(readColors().pageBackground, AppBrand.lightColors.pageBackground);

    widgetTester.platformDispatcher.platformBrightnessTestValue =
        Brightness.dark;
    await widgetTester.pumpAndSettle();
    expect(readColors().pageBackground, AppBrand.darkColors.pageBackground);
  });
}
