import 'package:material_ui/material_ui.dart';

import '../app_language/language_controller.dart';
import '../app_language/language_option.dart';
import '../app_theme/app_theme.dart';
import '../l10n/generated/app_texts.dart';
import 'app_brand.dart';
import 'home_placeholder.dart';

/// The app: theme, languages and the first screen.
class RootApp extends StatelessWidget {
  const RootApp({required this.languageController, super.key});

  final LanguageController languageController;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: languageController,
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
        home: const HomePlaceholder(),
      ),
    );
  }
}
