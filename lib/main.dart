import 'dart:async';
import 'dart:ui';

import 'package:flutter/widgets.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'api_access/client_factory.dart';
import 'app_language/language_controller.dart';
import 'app_shell/app_config.dart';
import 'app_shell/root_app.dart';
import 'sign_in/sign_in_api.dart';
import 'user_session/session_controller.dart';
import 'user_session/session_store.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final languageController = LanguageController(
    sharedPreferences: await SharedPreferences.getInstance(),
    deviceLocales: PlatformDispatcher.instance.locales,
  );
  final identityApi = createApiClient(
    apiOrigin: AppConfig.apiOrigin,
    languageController: languageController,
  ).getIdentityApi();
  final sessionController = SessionController(
    identityApi: identityApi,
    sessionStore: const SecureSessionStore(),
  );
  unawaited(sessionController.restoreSession());
  runApp(
    RootApp(
      languageController: languageController,
      sessionController: sessionController,
      signInApi: SignInApi(identityApi),
    ),
  );
}
