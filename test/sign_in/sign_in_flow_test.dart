import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fmavn_app_partner/app_shell/app_brand.dart';
import 'package:fmavn_app_partner/app_shell/home_placeholder.dart';
import 'package:fmavn_app_partner/sign_in/sign_in_topbar.dart';
import 'package:material_ui/material_ui.dart';

import '../test_support/app_robot.dart';

const String wrongCodeText = 'Mã chưa đúng. Bạn kiểm tra lại tin nhắn nhé.';
const String connectionText =
    'Không kết nối được. Bạn kiểm tra mạng rồi thử lại nhé.';

void main() {
  testWidgets('signs in and keeps the session', (widgetTester) async {
    final appRobot = AppRobot(widgetTester);
    await appRobot.startApp();
    await appRobot.openCodeStep();
    expect(find.textContaining('+84 912 345 678'), findsOneWidget);

    final codeRequest = appRobot.fakeApi.requestItems.single;
    expect(codeRequest.path, '/v1/auth/otp');
    expect(codeRequest.data, {
      'phone_number': '+84912345678',
      'app': AppBrand.clientApp.name,
    });
    expect(codeRequest.headers['Accept-Language'], 'vi');

    appRobot.fakeApi.answerItems = [AppRobot.answerSignedIn()];
    await appRobot.typeText('048213');
    expect(appRobot.fakeApi.requestItems, hasLength(2));
    expect(
      appRobot.fakeApi.requestItems.last.data,
      containsPair('code', '048213'),
    );
    expect(find.text('Đăng nhập thành công'), findsOneWidget);
    expect(appRobot.sessionStore.refreshToken, 'rt_first');

    await widgetTester.pump(const Duration(seconds: 2));
    await appRobot.settleScreen();
    expect(find.byType(HomePlaceholder), findsOneWidget);
  });

  testWidgets('asks for one code when the button is tapped twice', (
    widgetTester,
  ) async {
    final appRobot = AppRobot(widgetTester);
    await appRobot.startApp();
    final slowAnswer = Completer<void>();
    appRobot.fakeApi.answerItems = [
      (request) async {
        await slowAnswer.future;
        return appRobot.answerCodeSent()(request);
      },
    ];
    await appRobot.typeText('0912345678');
    await widgetTester.tap(find.text('Nhận mã đăng nhập'));
    await widgetTester.tap(find.text('Nhận mã đăng nhập'));
    await widgetTester.pump();
    await widgetTester.tap(find.text('Đang gửi mã…'));
    slowAnswer.complete();
    await appRobot.settleScreen();
    expect(appRobot.fakeApi.requestItems, hasLength(1));
    expect(find.text('Nhập mã xác nhận'), findsOneWidget);
  });

  testWidgets('sends a wrong number nowhere', (widgetTester) async {
    final appRobot = AppRobot(widgetTester);
    await appRobot.startApp();
    await appRobot.tapText('Nhận mã đăng nhập');
    expect(find.text('Số điện thoại chưa đủ chữ số.'), findsOneWidget);
    await appRobot.typeText('0');
    expect(find.text('Số điện thoại chưa đủ chữ số.'), findsNothing);
    expect(appRobot.fakeApi.requestItems, isEmpty);
  });

  testWidgets('keeps the focus in the field after Enter', (widgetTester) async {
    final appRobot = AppRobot(widgetTester);
    await appRobot.startApp();
    await appRobot.typeText('0212345678');
    await widgetTester.testTextInput.receiveAction(TextInputAction.done);
    await appRobot.settleScreen();
    expect(find.textContaining('Số di động bắt đầu bằng'), findsOneWidget);
    expect(
      widgetTester.widget<TextField>(appRobot.textField).focusNode!.hasFocus,
      isTrue,
    );
  });

  testWidgets('accepts a pasted number and clears it', (widgetTester) async {
    final appRobot = AppRobot(widgetTester);
    await appRobot.startApp();
    await appRobot.typeText('+84 912-345-678');
    expect(find.text('912 345 678'), findsWidgets);
    await appRobot.tapLabel('Xóa số điện thoại');
    expect(
      widgetTester.widget<TextField>(appRobot.textField).controller!.text,
      isEmpty,
    );
  });

  testWidgets('shows a number that the API refuses', (widgetTester) async {
    final appRobot = AppRobot(widgetTester);
    await appRobot.startApp();
    appRobot.fakeApi.answerItems = [
      AppRobot.answerProblem(400, 'validation_failed'),
    ];
    await appRobot.typeText('0912345678');
    await appRobot.tapText('Nhận mã đăng nhập');
    expect(
      find.text('Số điện thoại không hợp lệ. Bạn kiểm tra lại nhé.'),
      findsOneWidget,
    );
  });

  testWidgets('starts a new code after a wrong one', (widgetTester) async {
    final appRobot = AppRobot(widgetTester);
    await appRobot.startApp();
    await appRobot.openCodeStep();
    appRobot.fakeApi.answerItems = [
      AppRobot.answerProblem(422, 'invalid_otp'),
      AppRobot.answerSignedIn(),
    ];
    await appRobot.typeText('111111');
    expect(find.text(wrongCodeText), findsOneWidget);

    await appRobot.typeText('1111110');
    expect(find.text(wrongCodeText), findsNothing);
    expect(
      widgetTester.widget<TextField>(appRobot.textField).controller!.text,
      '0',
    );
    await appRobot.typeText('048213');
    expect(find.text('Đăng nhập thành công'), findsOneWidget);
    await widgetTester.pump(const Duration(seconds: 2));
  });

  const endedCodeMap = {
    'otp_expired': 'Mã đã hết hạn. Bạn hãy yêu cầu mã mới.',
    'otp_attempts_exceeded':
        'Bạn đã nhập sai quá nhiều lần. Hãy yêu cầu mã mới.',
  };
  for (final endedEntry in endedCodeMap.entries) {
    testWidgets('offers a new code after ${endedEntry.key}', (
      widgetTester,
    ) async {
      final appRobot = AppRobot(widgetTester);
      await appRobot.startApp();
      await appRobot.openCodeStep();
      await widgetTester.pump(const Duration(seconds: 61));
      appRobot.fakeApi.answerItems = [
        AppRobot.answerProblem(422, endedEntry.key),
        appRobot.answerCodeSent(),
      ];
      await appRobot.typeText('123456');
      expect(find.text(endedEntry.value), findsOneWidget);

      await appRobot.tapText('Gửi mã mới');
      expect(find.text(endedEntry.value), findsNothing);
      expect(appRobot.fakeApi.requestItems, hasLength(3));
      expect(find.textContaining('Gửi lại mã sau'), findsOneWidget);
      expect(
        widgetTester.widget<TextField>(appRobot.textField).controller!.text,
        isEmpty,
      );
    });
  }

  testWidgets('waits as long as Retry-After says', (widgetTester) async {
    final appRobot = AppRobot(widgetTester);
    await appRobot.startApp();
    appRobot.fakeApi.answerItems = [
      AppRobot.answerProblem(
        429,
        'rate_limited',
        headerMap: {'retry-after': '45'},
      ),
      appRobot.answerCodeSent(),
    ];
    await appRobot.typeText('0912345678');
    await widgetTester.tap(find.text('Nhận mã đăng nhập'));
    await appRobot.receiveAnswer();
    expect(
      find.text('Bạn đã thử quá nhiều lần. Hãy thử lại sau 0:45.'),
      findsOneWidget,
    );
    await widgetTester.pump(const Duration(seconds: 44));
    await widgetTester.tap(find.text('Nhận mã đăng nhập'));
    await widgetTester.pump();
    expect(appRobot.fakeApi.requestItems, hasLength(1));

    await widgetTester.pump(const Duration(seconds: 2));
    expect(find.textContaining('Bạn đã thử quá nhiều lần'), findsNothing);
    await appRobot.tapText('Nhận mã đăng nhập');
    expect(find.text('Nhập mã xác nhận'), findsOneWidget);
  });

  testWidgets('keeps a disabled account out', (widgetTester) async {
    final appRobot = AppRobot(widgetTester);
    await appRobot.startApp();
    await appRobot.openCodeStep();
    appRobot.fakeApi.answerItems = [
      AppRobot.answerProblem(403, 'account_disabled'),
    ];
    await appRobot.typeText('123456');
    expect(
      find.textContaining('Tài khoản này không thể đăng nhập.'),
      findsOneWidget,
    );
    expect(find.textContaining('Gửi'), findsNothing);
    expect(appRobot.sessionStore.refreshToken, isNull);
  });

  testWidgets('keeps the input when the API cannot be reached', (
    widgetTester,
  ) async {
    final appRobot = AppRobot(widgetTester);
    await appRobot.startApp();
    appRobot.fakeApi.answerItems = [
      (request) async => throw DioException.connectionError(
        requestOptions: request,
        reason: 'offline',
      ),
      appRobot.answerCodeSent(),
    ];
    await appRobot.typeText('0912345678');
    await appRobot.tapText('Nhận mã đăng nhập');
    expect(find.text(connectionText), findsOneWidget);
    expect(find.text('0912 345 678'), findsOneWidget);
    await appRobot.tapText('Thử lại');
    expect(find.text('Nhập mã xác nhận'), findsOneWidget);

    appRobot.fakeApi.answerItems = [
      AppRobot.answerProblem(503, 'service_unavailable'),
      AppRobot.answerSignedIn(),
    ];
    await appRobot.typeText('048213');
    expect(find.text(connectionText), findsOneWidget);
    expect(find.text('8'), findsOneWidget);
    await appRobot.tapText('Thử lại');
    expect(
      appRobot.fakeApi.requestItems.last.data,
      containsPair('code', '048213'),
    );
    expect(find.text('Đăng nhập thành công'), findsOneWidget);
    await widgetTester.pump(const Duration(seconds: 2));
  });

  testWidgets('offers a new code only when the countdown ends', (
    widgetTester,
  ) async {
    final appRobot = AppRobot(widgetTester);
    await appRobot.startApp();
    appRobot.fakeApi.answerItems = [appRobot.answerCodeSent()];
    await appRobot.typeText('0912345678');
    await widgetTester.tap(find.text('Nhận mã đăng nhập'));
    await appRobot.receiveAnswer();
    expect(find.text('Gửi lại mã sau 1:00'), findsOneWidget);
    await widgetTester.pump(const Duration(seconds: 59));
    expect(find.text('Gửi lại mã sau 0:01'), findsOneWidget);
    await widgetTester.pump(const Duration(seconds: 1));
    expect(find.text('Gửi lại mã'), findsOneWidget);
    await appRobot.tapText('Gửi lại mã');
    expect(appRobot.fakeApi.requestItems, hasLength(2));
  });

  testWidgets('counts on while the app is in the background', (
    widgetTester,
  ) async {
    final appRobot = AppRobot(widgetTester);
    await appRobot.startApp();
    appRobot.fakeApi.answerItems = [appRobot.answerCodeSent()];
    await appRobot.typeText('0912345678');
    await widgetTester.tap(find.text('Nhận mã đăng nhập'));
    await appRobot.receiveAnswer();
    for (final lifecycleState in [
      AppLifecycleState.inactive,
      AppLifecycleState.hidden,
      AppLifecycleState.paused,
    ]) {
      widgetTester.binding.handleAppLifecycleStateChanged(lifecycleState);
    }
    // One jump of the clock, as when the phone stops the app.
    await widgetTester.pump(const Duration(seconds: 30));
    for (final lifecycleState in [
      AppLifecycleState.hidden,
      AppLifecycleState.inactive,
      AppLifecycleState.resumed,
    ]) {
      widgetTester.binding.handleAppLifecycleStateChanged(lifecycleState);
    }
    await widgetTester.pump();
    expect(find.text('Gửi lại mã sau 0:30'), findsOneWidget);
  });

  testWidgets('goes back with the number and without the code', (
    widgetTester,
  ) async {
    final appRobot = AppRobot(widgetTester);
    await appRobot.startApp();
    await appRobot.openCodeStep();
    await appRobot.typeText('482');
    await appRobot.tapLabel('Quay lại để đổi số điện thoại');
    expect(find.text('0912 345 678'), findsOneWidget);

    // The code that was sent still works, so no new one is requested.
    await appRobot.tapText('Nhận mã đăng nhập');
    expect(find.text('Nhập mã xác nhận'), findsOneWidget);
    expect(find.text('4'), findsNothing);
    expect(appRobot.fakeApi.requestItems, hasLength(1));

    // The back gesture of the phone does the same.
    await widgetTester.binding.handlePopRoute();
    await appRobot.settleScreen();
    expect(find.text('Đăng nhập'), findsOneWidget);
    await appRobot.typeText('0987654321');
    await appRobot.tapText('Nhận mã đăng nhập');
    expect(appRobot.fakeApi.requestItems, hasLength(2));
  });

  testWidgets('changes the language and remembers it', (widgetTester) async {
    final appRobot = AppRobot(widgetTester);
    await appRobot.startApp();
    await appRobot.tapText('VI - Tiếng Việt (Vietnamese)');
    await appRobot.tapText('EN - English');
    expect(find.text('Log in'), findsOneWidget);
    await appRobot.tapText('EN - English');
    await appRobot.tapText('JA - 日本語 (Japanese)');
    expect(find.text('ログイン'), findsOneWidget);

    await appRobot.restartApp();
    expect(find.text('ログイン'), findsOneWidget);
    appRobot.fakeApi.answerItems = [
      AppRobot.answerProblem(400, 'validation_failed'),
    ];
    await appRobot.typeText('0912345678');
    await widgetTester.testTextInput.receiveAction(TextInputAction.done);
    await appRobot.settleScreen();
    expect(
      appRobot.fakeApi.requestItems.single.headers['Accept-Language'],
      'ja',
    );
  });

  group('after a restart', () {
    testWidgets('goes home with a valid session', (widgetTester) async {
      final appRobot = AppRobot(widgetTester);
      appRobot.sessionStore.refreshToken = 'rt_stored';
      appRobot.fakeApi.answerItems = [
        AppRobot.answerSignedIn(refreshToken: 'rt_second'),
      ];
      await appRobot.startApp();
      expect(find.byType(HomePlaceholder), findsOneWidget);
      expect(appRobot.fakeApi.requestItems.single.data, {
        'refresh_token': 'rt_stored',
      });
      expect(appRobot.sessionStore.refreshToken, 'rt_second');
    });

    testWidgets('asks for the number when the session is refused', (
      widgetTester,
    ) async {
      final appRobot = AppRobot(widgetTester);
      appRobot.sessionStore.refreshToken = 'rt_stored';
      appRobot.fakeApi.answerItems = [
        AppRobot.answerProblem(401, 'invalid_refresh_token'),
      ];
      await appRobot.startApp();
      expect(find.text('Đăng nhập'), findsOneWidget);
      expect(appRobot.sessionStore.refreshToken, isNull);
    });

    testWidgets('keeps the session without a network', (widgetTester) async {
      final appRobot = AppRobot(widgetTester);
      appRobot.sessionStore.refreshToken = 'rt_stored';
      appRobot.fakeApi.answerItems = [
        AppRobot.answerProblem(503, 'service_unavailable'),
      ];
      await appRobot.startApp();
      expect(find.byType(HomePlaceholder), findsOneWidget);
      expect(appRobot.sessionStore.refreshToken, 'rt_stored');
    });
  });

  testWidgets('tells screen readers the labels, help and errors', (
    widgetTester,
  ) async {
    final semanticsHandle = widgetTester.ensureSemantics();
    final appRobot = AppRobot(widgetTester);
    await appRobot.startApp();
    expect(
      find.semantics.byPredicate(
        (semanticsNode) =>
            semanticsNode.label.contains('Số điện thoại') &&
            semanticsNode.hint.contains('Mã đăng nhập sẽ được gửi') &&
            semanticsNode.flagsCollection.isTextField,
      ),
      findsOne,
    );
    expect(find.bySemanticsLabel('Mã quốc gia: Việt Nam +84'), findsWidgets);
    await expectLater(widgetTester, meetsGuideline(labeledTapTargetGuideline));
    await expectLater(widgetTester, meetsGuideline(iOSTapTargetGuideline));

    await appRobot.tapText('Nhận mã đăng nhập');
    expect(
      find.semantics.byPredicate(
        (semanticsNode) =>
            semanticsNode.label == 'Số điện thoại chưa đủ chữ số.' &&
            semanticsNode.flagsCollection.isLiveRegion,
      ),
      findsOne,
    );

    await appRobot.openCodeStep();
    expect(
      find.semantics.byPredicate(
        (semanticsNode) =>
            semanticsNode.label.contains('Nhập mã xác nhận') &&
            semanticsNode.hint.contains('Nhập đủ 6 số') &&
            semanticsNode.flagsCollection.isTextField,
      ),
      findsOne,
    );
    expect(
      find.bySemanticsLabel('Quay lại để đổi số điện thoại'),
      findsWidgets,
    );
    await expectLater(widgetTester, meetsGuideline(labeledTapTargetGuideline));
    await expectLater(widgetTester, meetsGuideline(iOSTapTargetGuideline));
    semanticsHandle.dispose();
  });

  testWidgets('prints no number, code or token', (widgetTester) async {
    final printedLines = <String>[];
    final usualPrint = debugPrint;
    debugPrint = (lineText, {wrapWidth}) => printedLines.add('$lineText');
    await runZoned(
      () async {
        final appRobot = AppRobot(widgetTester);
        await appRobot.startApp();
        await appRobot.openCodeStep();
        appRobot.fakeApi.answerItems = [
          AppRobot.answerProblem(422, 'invalid_otp'),
          AppRobot.answerSignedIn(),
        ];
        await appRobot.typeText('111111');
        await appRobot.typeText('048213');
        await widgetTester.pump(const Duration(seconds: 2));
      },
      zoneSpecification: ZoneSpecification(
        print: (_, _, _, lineText) => printedLines.add(lineText),
      ),
    );
    debugPrint = usualPrint;
    expect(printedLines, isEmpty);
  });

  for (final languageCode in ['vi', 'en', 'ja']) {
    testWidgets('fits a small phone with large text in $languageCode', (
      widgetTester,
    ) async {
      final appRobot = AppRobot(widgetTester);
      await appRobot.startApp(
        screenSize: const Size(320, 568),
        textScale: 2,
        deviceLocale: Locale(languageCode),
      );
      // Text that does not fit would throw an overflow error here.
      appRobot.openKeyboard();
      await appRobot.settleScreen();
      appRobot.fakeApi.answerItems = [appRobot.answerCodeSent()];
      await appRobot.typeText('0912345678');
      await widgetTester.testTextInput.receiveAction(TextInputAction.done);
      await appRobot.settleScreen();
      appRobot.fakeApi.answerItems = [
        AppRobot.answerProblem(422, 'otp_attempts_exceeded'),
      ];
      await appRobot.typeText('111111');
      expect(widgetTester.takeException(), isNull);
    });
  }

  testWidgets('fills the width with the topbar on both steps', (
    widgetTester,
  ) async {
    final appRobot = AppRobot(widgetTester);
    await appRobot.startApp();
    expect(widgetTester.getSize(find.byType(SignInTopbar)).width, 390);
    await appRobot.openCodeStep();
    expect(widgetTester.getSize(find.byType(SignInTopbar)).width, 390);
  });

  testWidgets('keeps the button above the keyboard on a small phone', (
    widgetTester,
  ) async {
    final appRobot = AppRobot(widgetTester);
    await appRobot.startApp(screenSize: const Size(320, 640));
    appRobot.openKeyboard();
    await widgetTester.showKeyboard(appRobot.textField);
    await appRobot.settleScreen();
    expect(
      widgetTester.getBottomLeft(find.text('Nhận mã đăng nhập')).dy,
      lessThan(640 - AppRobot.keyboardHeight),
    );
  });
}
