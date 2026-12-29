import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:fmavn_api_client/fmavn_api_client.dart';

import 'session_store.dart';

enum SessionStatus { restoring, signedOut, signedIn }

/// Knows whether somebody is signed in, and keeps the session over restarts.
class SessionController extends ChangeNotifier {
  SessionController({required this._identityApi, required this._sessionStore});

  SessionStatus get sessionStatus => _sessionStatus;

  /// For `Authorization: Bearer`. Only in memory; `null` when signed out, or
  /// when the app started without a network.
  String? get accessToken => _accessToken;

  /// Called once when the app starts.
  Future<void> restoreSession() async {
    final refreshToken = await _readStoredToken();
    if (refreshToken == null) {
      _changeStatus(SessionStatus.signedOut);
      return;
    }
    try {
      final apiAnswer = await _identityApi.refreshTokens(
        tokenRefresh: TokenRefresh(
          (refreshBuilder) => refreshBuilder.refreshToken = refreshToken,
        ),
      );
      await keepTokens(apiAnswer.data!);
      _changeStatus(SessionStatus.signedIn);
    } on DioException catch (apiError) {
      final isRefused = const {
        400,
        401,
        403,
      }.contains(apiError.response?.statusCode);
      if (isRefused) await _deleteStoredToken();
      // Without a network the session may well be valid, so it is kept.
      _changeStatus(
        isRefused ? SessionStatus.signedOut : SessionStatus.signedIn,
      );
    }
  }

  /// Stores the tokens of a new or refreshed session.
  Future<void> keepTokens(SessionTokens sessionTokens) async {
    _accessToken = sessionTokens.accessToken;
    try {
      await _sessionStore.writeRefreshToken(sessionTokens.refreshToken);
    } on Exception {
      // The storage of the device failed. The person can use the app now, and
      // signs in again after a restart.
    }
  }

  /// Leaves the sign-in screens, after they showed that it worked.
  void openHome() => _changeStatus(SessionStatus.signedIn);

  final IdentityApi _identityApi;
  final SessionStore _sessionStore;
  SessionStatus _sessionStatus = SessionStatus.restoring;
  String? _accessToken;

  Future<String?> _readStoredToken() async {
    try {
      return await _sessionStore.readRefreshToken();
    } on Exception {
      // Unreadable, for example after the keys of the device changed.
      await _deleteStoredToken();
      return null;
    }
  }

  Future<void> _deleteStoredToken() async {
    try {
      await _sessionStore.deleteRefreshToken();
    } on Exception {
      // Nothing more can be done; the next sign-in overwrites it.
    }
  }

  void _changeStatus(SessionStatus sessionStatus) {
    _sessionStatus = sessionStatus;
    notifyListeners();
  }
}
