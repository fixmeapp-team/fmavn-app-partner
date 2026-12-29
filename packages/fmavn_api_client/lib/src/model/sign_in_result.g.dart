// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sign_in_result.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$SignInResult extends SignInResult {
  @override
  final bool isNewAccount;
  @override
  final String accessToken;
  @override
  final DateTime accessTokenExpiresAt;
  @override
  final String refreshToken;
  @override
  final DateTime refreshTokenExpiresAt;

  factory _$SignInResult([void Function(SignInResultBuilder)? updates]) =>
      (SignInResultBuilder()..update(updates))._build();

  _$SignInResult._(
      {required this.isNewAccount,
      required this.accessToken,
      required this.accessTokenExpiresAt,
      required this.refreshToken,
      required this.refreshTokenExpiresAt})
      : super._();
  @override
  SignInResult rebuild(void Function(SignInResultBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  SignInResultBuilder toBuilder() => SignInResultBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is SignInResult &&
        isNewAccount == other.isNewAccount &&
        accessToken == other.accessToken &&
        accessTokenExpiresAt == other.accessTokenExpiresAt &&
        refreshToken == other.refreshToken &&
        refreshTokenExpiresAt == other.refreshTokenExpiresAt;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, isNewAccount.hashCode);
    _$hash = $jc(_$hash, accessToken.hashCode);
    _$hash = $jc(_$hash, accessTokenExpiresAt.hashCode);
    _$hash = $jc(_$hash, refreshToken.hashCode);
    _$hash = $jc(_$hash, refreshTokenExpiresAt.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'SignInResult')
          ..add('isNewAccount', isNewAccount)
          ..add('accessToken', accessToken)
          ..add('accessTokenExpiresAt', accessTokenExpiresAt)
          ..add('refreshToken', refreshToken)
          ..add('refreshTokenExpiresAt', refreshTokenExpiresAt))
        .toString();
  }
}

class SignInResultBuilder
    implements
        Builder<SignInResult, SignInResultBuilder>,
        SessionTokensBuilder {
  _$SignInResult? _$v;

  bool? _isNewAccount;
  bool? get isNewAccount => _$this._isNewAccount;
  set isNewAccount(covariant bool? isNewAccount) =>
      _$this._isNewAccount = isNewAccount;

  String? _accessToken;
  String? get accessToken => _$this._accessToken;
  set accessToken(covariant String? accessToken) =>
      _$this._accessToken = accessToken;

  DateTime? _accessTokenExpiresAt;
  DateTime? get accessTokenExpiresAt => _$this._accessTokenExpiresAt;
  set accessTokenExpiresAt(covariant DateTime? accessTokenExpiresAt) =>
      _$this._accessTokenExpiresAt = accessTokenExpiresAt;

  String? _refreshToken;
  String? get refreshToken => _$this._refreshToken;
  set refreshToken(covariant String? refreshToken) =>
      _$this._refreshToken = refreshToken;

  DateTime? _refreshTokenExpiresAt;
  DateTime? get refreshTokenExpiresAt => _$this._refreshTokenExpiresAt;
  set refreshTokenExpiresAt(covariant DateTime? refreshTokenExpiresAt) =>
      _$this._refreshTokenExpiresAt = refreshTokenExpiresAt;

  SignInResultBuilder() {
    SignInResult._defaults(this);
  }

  SignInResultBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _isNewAccount = $v.isNewAccount;
      _accessToken = $v.accessToken;
      _accessTokenExpiresAt = $v.accessTokenExpiresAt;
      _refreshToken = $v.refreshToken;
      _refreshTokenExpiresAt = $v.refreshTokenExpiresAt;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(covariant SignInResult other) {
    _$v = other as _$SignInResult;
  }

  @override
  void update(void Function(SignInResultBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  SignInResult build() => _build();

  _$SignInResult _build() {
    final _$result = _$v ??
        _$SignInResult._(
          isNewAccount: BuiltValueNullFieldError.checkNotNull(
              isNewAccount, r'SignInResult', 'isNewAccount'),
          accessToken: BuiltValueNullFieldError.checkNotNull(
              accessToken, r'SignInResult', 'accessToken'),
          accessTokenExpiresAt: BuiltValueNullFieldError.checkNotNull(
              accessTokenExpiresAt, r'SignInResult', 'accessTokenExpiresAt'),
          refreshToken: BuiltValueNullFieldError.checkNotNull(
              refreshToken, r'SignInResult', 'refreshToken'),
          refreshTokenExpiresAt: BuiltValueNullFieldError.checkNotNull(
              refreshTokenExpiresAt, r'SignInResult', 'refreshTokenExpiresAt'),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
