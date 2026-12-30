import 'dart:ui';

/// Languages of the app, in the order the person sees them.
enum LanguageOption {
  vietnamese('vi', 'VI - Tiếng Việt (Vietnamese)'),
  english('en', 'EN - English'),
  japanese('ja', 'JA - 日本語 (Japanese)');

  const LanguageOption(this.languageCode, this.displayName);

  /// BCP 47 tag, as sent in `Accept-Language`.
  final String languageCode;

  /// Written for people who read that language, so it is never translated.
  final String displayName;

  static const LanguageOption defaultOption = vietnamese;

  Locale get appLocale => Locale(languageCode);

  static LanguageOption? findByCode(String? languageCode) {
    for (final languageOption in values) {
      if (languageOption.languageCode == languageCode) return languageOption;
    }
    return null;
  }

  /// The first language of the device that the app has, or Vietnamese.
  static LanguageOption findForDevice(Iterable<Locale> deviceLocales) {
    for (final deviceLocale in deviceLocales) {
      final languageOption = findByCode(deviceLocale.languageCode);
      if (languageOption != null) return languageOption;
    }
    return defaultOption;
  }
}
