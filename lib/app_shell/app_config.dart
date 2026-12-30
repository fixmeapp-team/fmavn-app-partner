/// Settings that differ per environment, given when the app is built:
/// `flutter build web --dart-define=API_ORIGIN=https://api.example.com`.
abstract final class AppConfig {
  static const String apiOrigin = String.fromEnvironment(
    'API_ORIGIN',
    defaultValue: 'http://localhost:8080',
  );

  /// Without an address, the text is shown but does nothing.
  static const String termsAddress = String.fromEnvironment('TERMS_URL');
  static const String privacyAddress = String.fromEnvironment('PRIVACY_URL');

  /// Where the other app is: FixMeApp - Partners here, FixMeApp for partners.
  static const String otherAppAddress = String.fromEnvironment('OTHER_APP_URL');
}
