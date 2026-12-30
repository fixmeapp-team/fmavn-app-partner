import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:fmavn_app_partner/api_access/client_factory.dart';
import 'package:fmavn_app_partner/app_language/language_controller.dart';
import 'package:fmavn_app_partner/app_shell/root_app.dart';
import 'package:fmavn_app_partner/sign_in/sign_in_api.dart';
import 'package:fmavn_app_partner/user_session/session_controller.dart';
import 'package:fmavn_app_partner/user_session/session_store.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'fake_api.dart';

class FakeSessionStore implements SessionStore {
  String? refreshToken;

  @override
  Future<String?> readRefreshToken() async => refreshToken;

  @override
  Future<void> writeRefreshToken(String refreshToken) async =>
      this.refreshToken = refreshToken;

  @override
  Future<void> deleteRefreshToken() async => refreshToken = null;
}

/// Starts the whole app on a phone of the design's size, with a fake API, and
/// does what a person does.
class AppRobot {
  AppRobot(this.widgetTester);

  static const Size designSize = Size(390, 844);
  static const Size laptopSize = Size(1280, 800);
  static const double keyboardHeight = 274;

  final WidgetTester widgetTester;
  final FakeApi fakeApi = FakeApi();
  final FakeSessionStore sessionStore = FakeSessionStore();
  late LanguageController languageController;

  /// Moves on with the time of the test.
  DateTime readClock() => widgetTester.binding.clock.now();

  Future<void> startApp({
    Size screenSize = designSize,
    Brightness deviceBrightness = Brightness.light,
    Locale deviceLocale = const Locale('vi'),
    double textScale = 1,
    double statusBarHeight = 40,
    Map<String, Object> storedSettings = const {},
  }) async {
    final testView = widgetTester.view
      ..devicePixelRatio = 1
      ..physicalSize = screenSize
      ..padding = FakeViewPadding(top: statusBarHeight)
      ..viewPadding = FakeViewPadding(top: statusBarHeight);
    addTearDown(testView.reset);
    final testDispatcher = widgetTester.platformDispatcher
      ..platformBrightnessTestValue = deviceBrightness
      ..textScaleFactorTestValue = textScale;
    addTearDown(testDispatcher.clearAllTestValues);
    SharedPreferences.setMockInitialValues(storedSettings);
    await restartApp(deviceLocale: deviceLocale);
  }

  Future<void> restartApp({Locale deviceLocale = const Locale('vi')}) async {
    SharedPreferences.resetStatic();
    languageController = LanguageController(
      sharedPreferences: await SharedPreferences.getInstance(),
      deviceLocales: [deviceLocale],
    );
    final identityApi = createApiClient(
      apiOrigin: 'https://api.example.com',
      languageController: languageController,
      httpClientAdapter: fakeApi,
    ).getIdentityApi();
    final sessionController = SessionController(
      identityApi: identityApi,
      sessionStore: sessionStore,
    );
    await widgetTester.pumpWidget(
      RootApp(
        key: UniqueKey(),
        languageController: languageController,
        sessionController: sessionController,
        signInApi: SignInApi(identityApi, readClock: readClock),
        readClock: readClock,
      ),
    );
    // The HTTP client works with timers, which only run with the test's clock.
    unawaited(sessionController.restoreSession());
    await settleScreen();
  }

  /// Opens the app in a browser window, where there is no status bar.
  Future<void> startInBrowser({
    Size windowSize = laptopSize,
    Brightness deviceBrightness = Brightness.light,
    Locale deviceLocale = const Locale('vi'),
    double textScale = 1,
  }) => startApp(
    screenSize: windowSize,
    deviceBrightness: deviceBrightness,
    deviceLocale: deviceLocale,
    textScale: textScale,
    statusBarHeight: 0,
  );

  Future<void> resizeWindow(Size windowSize) async {
    widgetTester.view.physicalSize = windowSize;
    await settleScreen();
  }

  /// `pumpAndSettle` never ends while the countdown runs.
  Future<void> settleScreen() async {
    await widgetTester.pump();
    await widgetTester.pump(const Duration(milliseconds: 500));
    await widgetTester.pump(const Duration(milliseconds: 100));
  }

  /// Lets an answer arrive without moving the clock.
  Future<void> receiveAnswer() async {
    for (var pumpCount = 0; pumpCount < 5; pumpCount++) {
      await widgetTester.pump(Duration.zero);
    }
  }

  Finder get textField => find.byType(TextField);

  void openKeyboard() {
    widgetTester.view.viewInsets = const FakeViewPadding(
      bottom: keyboardHeight,
    );
  }

  void closeKeyboard() {
    widgetTester.view.viewInsets = FakeViewPadding.zero;
  }

  Future<void> typeText(String typedText) async {
    await widgetTester.enterText(textField, typedText);
    await settleScreen();
  }

  Future<void> tapText(String visibleText) async {
    await widgetTester.tap(find.text(visibleText));
    await settleScreen();
  }

  Future<void> tapLabel(String semanticLabel) async {
    await widgetTester.tap(find.bySemanticsLabel(semanticLabel).last);
    await settleScreen();
  }

  AnswerBuilder answerCodeSent({int resendSeconds = 60}) => (request) {
    final sentTime = readClock().toUtc();
    return FakeApi.answerJson(202, {
      'expires_at': sentTime.add(const Duration(minutes: 3)).toIso8601String(),
      'resend_at': sentTime
          .add(Duration(seconds: resendSeconds))
          .toIso8601String(),
    })(request);
  };

  static AnswerBuilder answerSignedIn({String refreshToken = 'rt_first'}) =>
      FakeApi.answerJson(200, {
        'access_token': 'access_secret',
        'access_token_expires_at': '2026-12-24T08:45:00Z',
        'refresh_token': refreshToken,
        'refresh_token_expires_at': '2027-01-23T08:30:00Z',
        'is_new_account': true,
      });

  static AnswerBuilder answerProblem(
    int statusCode,
    String problemCode, {
    Map<String, String> headerMap = const {},
  }) => FakeApi.answerJson(statusCode, {
    'type': '/problems/$problemCode',
    'title': 'Problem',
    'status': statusCode,
    'code': problemCode,
  }, headerMap: headerMap);

  /// Goes to the code step with the number of the design.
  Future<void> openCodeStep({int resendSeconds = 60}) async {
    fakeApi.answerItems = [answerCodeSent(resendSeconds: resendSeconds)];
    await typeText('0912345678');
    await tapText('Nhận mã đăng nhập');
  }
}
