import 'package:flutter_secure_storage/flutter_secure_storage.dart';

/// Keeps the refresh token between starts of the app: in the Keychain on iOS,
/// encrypted with a Keystore key on Android, and in the local storage of the
/// browser on web, where any script of our own page could read it.
abstract interface class SessionStore {
  Future<String?> readRefreshToken();
  Future<void> writeRefreshToken(String refreshToken);
  Future<void> deleteRefreshToken();
}

class SecureSessionStore implements SessionStore {
  const SecureSessionStore();

  @override
  Future<String?> readRefreshToken() => _secureStorage.read(key: _tokenKey);

  @override
  Future<void> writeRefreshToken(String refreshToken) =>
      _secureStorage.write(key: _tokenKey, value: refreshToken);

  @override
  Future<void> deleteRefreshToken() => _secureStorage.delete(key: _tokenKey);

  static const String _tokenKey = 'refresh_token';

  static const FlutterSecureStorage _secureStorage = FlutterSecureStorage(
    iOptions: IOSOptions(
      accessibility: KeychainAccessibility.first_unlock_this_device,
    ),
  );
}
