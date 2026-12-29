import 'package:flutter_test/flutter_test.dart';
import 'package:fmavn_app_partner/app_shell/app_brand.dart';
import 'package:fmavn_app_partner/shared_widgets/app_button.dart';
import 'package:fmavn_app_partner/shared_widgets/brand_logo.dart';
import 'package:fmavn_app_partner/shared_widgets/shape_drawing.dart';
import 'package:fmavn_app_partner/sign_in/problem_message.dart';
import 'package:fmavn_app_partner/sign_in/sign_in_topbar.dart';
import 'package:material_ui/material_ui.dart';

import '../test_support/app_robot.dart';

/// What only FixMeApp - Partners has. The other tests are the same in both apps.
void main() {
  for (final deviceBrightness in Brightness.values) {
    testWidgets('shows the Partners label, ${deviceBrightness.name}', (
      widgetTester,
    ) async {
      final appRobot = AppRobot(widgetTester);
      await appRobot.startApp(
        deviceBrightness: deviceBrightness,
        screenSize: const Size(320, 844),
      );
      expect(find.bySemanticsLabel('Partners'), findsOneWidget);

      await appRobot.openCodeStep();
      expect(find.bySemanticsLabel('Partners'), findsOneWidget);
      // On the smallest phone, the logo stays clear of the back button.
      expect(
        widgetTester.getTopLeft(find.byType(BrandLogo)).dx,
        greaterThanOrEqualTo(
          widgetTester
              .getTopRight(
                find.descendant(
                  of: find.byType(SignInTopbar),
                  matching: find.byType(AppButton),
                ),
              )
              .dx,
        ),
      );
    });

    testWidgets('shows errors with a sign, ${deviceBrightness.name}', (
      widgetTester,
    ) async {
      final appRobot = AppRobot(widgetTester);
      await appRobot.startApp(deviceBrightness: deviceBrightness);
      final brandColors = deviceBrightness == Brightness.light
          ? AppBrand.lightColors
          : AppBrand.darkColors;

      void expectSignedError(String errorText) {
        expect(
          widgetTester.widget<Text>(find.text(errorText)).style!.color,
          brandColors.errorText,
        );
        final errorSign = widgetTester.widget<LineIconView>(
          find.descendant(
            of: find.byType(ProblemMessage),
            matching: find.byType(LineIconView),
          ),
        );
        expect(errorSign.iconColor, brandColors.errorText);
      }

      await appRobot.tapText('Nhận mã đăng nhập');
      expectSignedError('Số điện thoại chưa đủ chữ số.');

      await appRobot.openCodeStep();
      appRobot.fakeApi.answerItems = [
        AppRobot.answerProblem(422, 'invalid_otp'),
      ];
      await appRobot.typeText('111111');
      expectSignedError('Mã chưa đúng. Bạn kiểm tra lại tin nhắn nhé.');
    });
  }

  for (final windowWidth in <double>[320, 390, 1280, 1920]) {
    testWidgets('centers logo and label together at $windowWidth', (
      widgetTester,
    ) async {
      final appRobot = AppRobot(widgetTester);
      await appRobot.startInBrowser(windowSize: Size(windowWidth, 900));
      final logoStart = widgetTester.getTopLeft(find.byType(BrandLogo)).dx;
      final labelEnd = widgetTester
          .getTopRight(
            find
                .ancestor(
                  of: find.text('Partners'),
                  matching: find.byType(Container),
                )
                .first,
          )
          .dx;
      expect(logoStart, greaterThanOrEqualTo(0));
      expect(
        logoStart,
        moreOrLessEquals(windowWidth - labelEnd, epsilon: 0.01),
      );
    });
  }

  testWidgets('keeps the error and its sign inside the column', (
    widgetTester,
  ) async {
    final appRobot = AppRobot(widgetTester);
    await appRobot.startInBrowser();
    await appRobot.typeText('0212345678');
    await appRobot.tapText('Nhận mã đăng nhập');
    final errorBox = widgetTester.getRect(find.byType(ProblemMessage));
    expect(errorBox.left, greaterThanOrEqualTo((1280 - 342) / 2));
    expect(errorBox.right, lessThanOrEqualTo((1280 + 342) / 2));
    expect(
      find.descendant(
        of: find.byType(ProblemMessage),
        matching: find.byType(LineIconView),
      ),
      findsOneWidget,
    );
  });
}
