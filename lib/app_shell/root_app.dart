import 'package:material_ui/material_ui.dart';

import '../app_language/language_controller.dart';
import '../app_language/language_option.dart';
import '../app_theme/app_theme.dart';
import '../l10n/generated/app_texts.dart';
import '../sign_in/sign_in_api.dart';
import '../sign_in/sign_in_screen.dart';
import '../user_session/session_controller.dart';
import 'app_brand.dart';
import 'home_placeholder.dart';

/// The app: theme, languages, and sign-in or home.
class RootApp extends StatelessWidget {
  const RootApp({
    required this.languageController,
    required this.sessionController,
    required this.signInApi,
    this.readClock = DateTime.now,
    super.key,
  });

  final LanguageController languageController;
  final SessionController sessionController;
  final SignInApi signInApi;
  final DateTime Function() readClock;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: Listenable.merge([languageController, sessionController]),
      builder: (context, _) => MaterialApp(
        debugShowCheckedModeBanner: false,
        onGenerateTitle: (context) => AppTexts.of(context).appTitle,
        theme: buildAppTheme(AppBrand.lightColors, Brightness.light),
        darkTheme: buildAppTheme(AppBrand.darkColors, Brightness.dark),
        locale: languageController.currentLanguage.appLocale,
        supportedLocales: [
          for (final languageOption in LanguageOption.values)
            languageOption.appLocale,
        ],
        localizationsDelegates: const [
          AppTexts.delegate,
          ...GlobalMaterialLocalizations.delegates,
        ],
        home: switch (sessionController.sessionStatus) {
          SessionStatus.restoring => const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          ),
          SessionStatus.signedOut => SignInScreen(
            signInApi: signInApi,
            sessionController: sessionController,
            languageController: languageController,
            readClock: readClock,
          ),
          SessionStatus.signedIn => const HomePlaceholder(),
        },
      ),
    );
  }
}
