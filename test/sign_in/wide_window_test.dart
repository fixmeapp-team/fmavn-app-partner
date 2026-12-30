import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fmavn_app_partner/shared_widgets/app_button.dart';
import 'package:fmavn_app_partner/sign_in/roof_drawing.dart';
import 'package:fmavn_app_partner/sign_in/sign_in_topbar.dart';
import 'package:material_ui/material_ui.dart';

import '../test_support/app_robot.dart';

/// Space between the content and its column, on each side.
const double sidePadding = 24;

void main() {
  Finder findButton(String buttonText) => find.ancestor(
    of: find.text(buttonText),
    matching: find.byType(AppButton),
  );

  void expectCentered(WidgetTester widgetTester, Finder contentFinder) {
    final windowWidth = widgetTester.view.physicalSize.width;
    final contentBox = widgetTester.getRect(contentFinder);
    expect(contentBox.left, moreOrLessEquals(windowWidth - contentBox.right));
  }

  for (final windowSize in [
    AppRobot.laptopSize,
    const Size(1920, 1080),
    const Size(1280, 1200),
  ]) {
    testWidgets('centers the content at $windowSize', (widgetTester) async {
      final appRobot = AppRobot(widgetTester);
      await appRobot.startInBrowser(windowSize: windowSize);
      expectCentered(widgetTester, findButton('Nhận mã đăng nhập'));
      expect(
        widgetTester.getSize(findButton('Nhận mã đăng nhập')).width,
        390 - 2 * sidePadding,
      );
      expect(
        widgetTester.getSize(find.byType(SignInTopbar)),
        Size(windowSize.width, SignInTopbar.barHeight),
      );
      expectCentered(
        widgetTester,
        find.descendant(
          of: find.byType(SignInTopbar),
          matching: find.byType(FittedBox),
        ),
      );

      // Top to bottom: from the roof to the last link, plus their margins.
      final spaceAbove =
          widgetTester.getTopLeft(find.byType(RoofDrawing)).dy -
          SignInTopbar.barHeight -
          13;
      final spaceBelow =
          windowSize.height -
          widgetTester.getBottomLeft(findButton('Mở FixMeApp')).dy -
          24;
      expect(spaceAbove, moreOrLessEquals(spaceBelow, epsilon: 1));

      await appRobot.openCodeStep();
      expectCentered(widgetTester, find.text('Nhập mã xác nhận'));
      expect(widgetTester.getSize(appRobot.textField).width, 342);

      appRobot.fakeApi.answerItems = [AppRobot.answerSignedIn()];
      await appRobot.typeText('048213');
      expectCentered(widgetTester, find.text('Đăng nhập thành công'));
      await widgetTester.pump(const Duration(seconds: 2));
    });
  }

  testWidgets('is wide from 600 on', (widgetTester) async {
    final appRobot = AppRobot(widgetTester);
    await appRobot.startInBrowser(windowSize: const Size(599, 900));
    double measureButton() =>
        widgetTester.getSize(findButton('Nhận mã đăng nhập')).width;
    expect(measureButton(), 599 - 2 * sidePadding);
    await appRobot.resizeWindow(const Size(600, 900));
    expect(measureButton(), 342);
    await appRobot.resizeWindow(const Size(601, 900));
    expect(measureButton(), 342);
  });

  testWidgets('looks like a phone in the smallest window', (
    widgetTester,
  ) async {
    final appRobot = AppRobot(widgetTester);
    await appRobot.startInBrowser(windowSize: const Size(320, 640));
    expect(
      widgetTester.getSize(findButton('Nhận mã đăng nhập')).width,
      320 - 2 * sidePadding,
    );
    await appRobot.openCodeStep();
    expect(widgetTester.takeException(), isNull);
  });

  testWidgets('scrolls in a low window', (widgetTester) async {
    final appRobot = AppRobot(widgetTester);
    await appRobot.startInBrowser(windowSize: const Size(1280, 500));
    final lastLink = findButton('Mở FixMeApp');
    expect(widgetTester.getBottomLeft(lastLink).dy, greaterThan(500));
    await widgetTester.drag(
      find.byType(SingleChildScrollView),
      const Offset(0, -1000),
    );
    await appRobot.settleScreen();
    expect(widgetTester.getBottomLeft(lastLink).dy, lessThan(500));
    expect(
      widgetTester.getTopLeft(lastLink).dy,
      greaterThan(
        widgetTester
            .getBottomLeft(findButton('VI - Tiếng Việt (Vietnamese)'))
            .dy,
      ),
    );
  });

  testWidgets('keeps what was typed when the window changes size', (
    widgetTester,
  ) async {
    final appRobot = AppRobot(widgetTester);
    await appRobot.startInBrowser();
    TextField readField() => widgetTester.widget(appRobot.textField);
    await appRobot.typeText('0912345678');
    await appRobot.resizeWindow(const Size(400, 800));
    expect(readField().controller!.text, '0912 345 678');
    expect(readField().focusNode!.hasFocus, isTrue);

    appRobot.fakeApi.answerItems = [appRobot.answerCodeSent()];
    await widgetTester.tap(find.text('Nhận mã đăng nhập'));
    await appRobot.receiveAnswer();
    await widgetTester.enterText(appRobot.textField, '482');
    widgetTester.view.physicalSize = AppRobot.laptopSize;
    await widgetTester.pump(const Duration(seconds: 20));
    expect(find.text('Gửi lại mã sau 0:40'), findsOneWidget);
    expect(readField().controller!.text, '482');
    expect(readField().focusNode!.hasFocus, isTrue);
  });

  testWidgets('works with the keyboard alone', (widgetTester) async {
    final appRobot = AppRobot(widgetTester);
    await appRobot.startInBrowser();
    Future<void> pressKey(LogicalKeyboardKey pressedKey) async {
      await widgetTester.sendKeyEvent(pressedKey);
      await appRobot.settleScreen();
    }

    bool isFocused(Finder buttonFinder) => Focus.of(
      widgetTester.element(
        find.descendant(of: buttonFinder, matching: find.byType(Text)),
      ),
    ).hasPrimaryFocus;

    await pressKey(LogicalKeyboardKey.tab);
    expect(
      widgetTester.widget<TextField>(appRobot.textField).focusNode!.hasFocus,
      isTrue,
    );
    await pressKey(LogicalKeyboardKey.tab);
    expect(isFocused(findButton('Nhận mã đăng nhập')), isTrue);
    await pressKey(LogicalKeyboardKey.tab);
    final languageButton = findButton('VI - Tiếng Việt (Vietnamese)');
    expect(isFocused(languageButton), isTrue);

    await pressKey(LogicalKeyboardKey.enter);
    expect(find.byType(Dialog), findsOneWidget);
    expect(
      widgetTester.getCenter(
        find.descendant(of: find.byType(Dialog), matching: find.byType(Column)),
      ),
      offsetMoreOrLessEquals(const Offset(640, 400), epsilon: 1),
    );
    await pressKey(LogicalKeyboardKey.escape);
    expect(find.byType(Dialog), findsNothing);
    expect(isFocused(languageButton), isTrue);

    appRobot.fakeApi.answerItems = [appRobot.answerCodeSent()];
    await appRobot.typeText('0912345678');
    await widgetTester.testTextInput.receiveAction(TextInputAction.done);
    await appRobot.settleScreen();
    expect(appRobot.fakeApi.requestItems, hasLength(1));
    expect(
      widgetTester.widget<TextField>(appRobot.textField).focusNode!.hasFocus,
      isTrue,
    );
  });

  for (final languageCode in ['vi', 'ja']) {
    testWidgets('shows large text in $languageCode', (widgetTester) async {
      final appRobot = AppRobot(widgetTester);
      await appRobot.startInBrowser(
        textScale: 2,
        deviceLocale: Locale(languageCode),
      );
      appRobot.fakeApi.answerItems = [
        AppRobot.answerProblem(400, 'validation_failed'),
        appRobot.answerCodeSent(),
      ];
      await appRobot.typeText('0912345678');
      for (var requestCount = 0; requestCount < 2; requestCount++) {
        await widgetTester.testTextInput.receiveAction(TextInputAction.done);
        await appRobot.settleScreen();
      }
      expect(appRobot.fakeApi.requestItems, hasLength(2));
      // Text that does not fit would have thrown an overflow error.
      expect(widgetTester.takeException(), isNull);
    });
  }
}
