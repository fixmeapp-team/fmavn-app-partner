import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../test_support/app_robot.dart';

/// One picture per state of the design, at the design's size. After a wanted
/// change, look at the new pictures of `flutter test --update-goldens`.
void main() {
  for (final deviceBrightness in Brightness.values) {
    final themeName = deviceBrightness.name;

    Future<void> comparePicture(String stateName) => expectLater(
      find.byType(MaterialApp),
      matchesGoldenFile('goldens/${stateName}_$themeName.png'),
    );

    testWidgets('phone number, $themeName', (widgetTester) async {
      final appRobot = AppRobot(widgetTester);
      await appRobot.startApp(deviceBrightness: deviceBrightness);
      await comparePicture('phone_start');

      await appRobot.tapText('VI - Tiếng Việt (Vietnamese)');
      await comparePicture('language_list');
      await appRobot.tapLabel('Đóng');

      appRobot.openKeyboard();
      await appRobot.typeText('0912345');
      await comparePicture('phone_typing');

      await appRobot.typeText('0212345678');
      await appRobot.tapText('Nhận mã đăng nhập');
      await comparePicture('phone_wrong');
    });

    testWidgets('wide window, $themeName', (widgetTester) async {
      final appRobot = AppRobot(widgetTester);
      await appRobot.startInBrowser(deviceBrightness: deviceBrightness);
      await comparePicture('wide_phone_start');

      await appRobot.tapText('VI - Tiếng Việt (Vietnamese)');
      await comparePicture('wide_language_list');
      await appRobot.tapLabel('Đóng');

      await appRobot.typeText('0212345678');
      await appRobot.tapText('Nhận mã đăng nhập');
      await comparePicture('wide_phone_wrong');

      await appRobot.openCodeStep(resendSeconds: 43);
      await appRobot.typeText('482');
      await comparePicture('wide_code_typing');

      appRobot.fakeApi.answerItems = [
        AppRobot.answerProblem(422, 'invalid_otp'),
        AppRobot.answerSignedIn(),
      ];
      await appRobot.typeText('000000');
      await comparePicture('wide_code_wrong');

      await appRobot.typeText('048213');
      await comparePicture('wide_signed_in');
      await widgetTester.pump(const Duration(seconds: 2));
    });

    testWidgets('code and success, $themeName', (widgetTester) async {
      final appRobot = AppRobot(widgetTester);
      await appRobot.startApp(deviceBrightness: deviceBrightness);
      appRobot.openKeyboard();
      await appRobot.openCodeStep(resendSeconds: 43);
      await appRobot.typeText('482');
      await comparePicture('code_typing');

      await widgetTester.pump(const Duration(seconds: 45));
      appRobot.fakeApi.answerItems = [
        AppRobot.answerProblem(422, 'invalid_otp'),
        AppRobot.answerSignedIn(),
      ];
      await appRobot.typeText('000000');
      await comparePicture('code_wrong');

      await appRobot.typeText('048213');
      appRobot.closeKeyboard();
      await appRobot.settleScreen();
      await comparePicture('signed_in');
      await widgetTester.pump(const Duration(seconds: 2));
    });
  }

  for (final languageCode in ['en', 'ja']) {
    testWidgets('phone number in $languageCode', (widgetTester) async {
      final appRobot = AppRobot(widgetTester);
      await appRobot.startApp(deviceLocale: Locale(languageCode));
      await expectLater(
        find.byType(MaterialApp),
        matchesGoldenFile('goldens/phone_start_$languageCode.png'),
      );
    });
  }
}
