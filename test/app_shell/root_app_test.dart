import 'package:flutter_test/flutter_test.dart';
import 'package:fmavn_app_partner/app_language/language_option.dart';
import 'package:fmavn_app_partner/app_shell/app_brand.dart';
import 'package:fmavn_app_partner/app_theme/color_tokens.dart';
import 'package:material_ui/material_ui.dart';

import '../test_support/app_robot.dart';

void main() {
  testWidgets('starts and changes language without a restart', (
    widgetTester,
  ) async {
    final appRobot = AppRobot(widgetTester);
    await appRobot.startApp();
    expect(find.text('Đăng nhập'), findsOneWidget);

    await appRobot.languageController.chooseLanguage(LanguageOption.english);
    await appRobot.settleScreen();
    expect(find.text('Log in'), findsOneWidget);

    await appRobot.languageController.chooseLanguage(LanguageOption.japanese);
    await appRobot.settleScreen();
    expect(find.text('ログイン'), findsOneWidget);
  });

  testWidgets('follows the light and dark setting of the device', (
    widgetTester,
  ) async {
    await AppRobot(widgetTester).startApp();
    ColorTokens readColors() =>
        ColorTokens.of(widgetTester.element(find.byType(Scaffold)));
    expect(readColors().pageBackground, AppBrand.lightColors.pageBackground);

    widgetTester.platformDispatcher.platformBrightnessTestValue =
        Brightness.dark;
    await widgetTester.pumpAndSettle();
    expect(readColors().pageBackground, AppBrand.darkColors.pageBackground);
  });
}
