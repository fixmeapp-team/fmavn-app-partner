/// Settings that differ per environment, given when the app is built:
/// `flutter build web --dart-define=API_ORIGIN=https://api.example.com`.
abstract final class AppConfig {
  static const String apiOrigin = String.fromEnvironment(
    'API_ORIGIN',
    defaultValue: 'http://localhost:8080',
  );
}
