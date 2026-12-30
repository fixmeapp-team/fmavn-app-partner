// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'session_tokens.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

abstract class SessionTokensBuilder {
  void replace(SessionTokens other);
  void update(void Function(SessionTokensBuilder) updates);
  String? get accessToken;
  set accessToken(String? accessToken);

  DateTime? get accessTokenExpiresAt;
  set accessTokenExpiresAt(DateTime? accessTokenExpiresAt);

  String? get refreshToken;
  set refreshToken(String? refreshToken);

  DateTime? get refreshTokenExpiresAt;
  set refreshTokenExpiresAt(DateTime? refreshTokenExpiresAt);
}

class _$$SessionTokens extends $SessionTokens {
  @override
  final String accessToken;
  @override
  final DateTime accessTokenExpiresAt;
  @override
  final String refreshToken;
  @override
  final DateTime refreshTokenExpiresAt;

  factory _$$SessionTokens([void Function($SessionTokensBuilder)? updates]) =>
      ($SessionTokensBuilder()..update(updates))._build();

  _$$SessionTokens._(
      {required this.accessToken,
      required this.accessTokenExpiresAt,
      required this.refreshToken,
      required this.refreshTokenExpiresAt})
      : super._();
  @override
  $SessionTokens rebuild(void Function($SessionTokensBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  $SessionTokensBuilder toBuilder() => $SessionTokensBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is $SessionTokens &&
        accessToken == other.accessToken &&
        accessTokenExpiresAt == other.accessTokenExpiresAt &&
        refreshToken == other.refreshToken &&
        refreshTokenExpiresAt == other.refreshTokenExpiresAt;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, accessToken.hashCode);
    _$hash = $jc(_$hash, accessTokenExpiresAt.hashCode);
    _$hash = $jc(_$hash, refreshToken.hashCode);
    _$hash = $jc(_$hash, refreshTokenExpiresAt.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'$SessionTokens')
          ..add('accessToken', accessToken)
          ..add('accessTokenExpiresAt', accessTokenExpiresAt)
          ..add('refreshToken', refreshToken)
          ..add('refreshTokenExpiresAt', refreshTokenExpiresAt))
        .toString();
  }
}

class $SessionTokensBuilder
    implements
        Builder<$SessionTokens, $SessionTokensBuilder>,
        SessionTokensBuilder {
  _$$SessionTokens? _$v;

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

  $SessionTokensBuilder() {
    $SessionTokens._defaults(this);
  }

  $SessionTokensBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _accessToken = $v.accessToken;
      _accessTokenExpiresAt = $v.accessTokenExpiresAt;
      _refreshToken = $v.refreshToken;
      _refreshTokenExpiresAt = $v.refreshTokenExpiresAt;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(covariant $SessionTokens other) {
    _$v = other as _$$SessionTokens;
  }

  @override
  void update(void Function($SessionTokensBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  $SessionTokens build() => _build();

  _$$SessionTokens _build() {
    final _$result = _$v ??
        _$$SessionTokens._(
          accessToken: BuiltValueNullFieldError.checkNotNull(
              accessToken, r'$SessionTokens', 'accessToken'),
          accessTokenExpiresAt: BuiltValueNullFieldError.checkNotNull(
              accessTokenExpiresAt, r'$SessionTokens', 'accessTokenExpiresAt'),
          refreshToken: BuiltValueNullFieldError.checkNotNull(
              refreshToken, r'$SessionTokens', 'refreshToken'),
          refreshTokenExpiresAt: BuiltValueNullFieldError.checkNotNull(
              refreshTokenExpiresAt,
              r'$SessionTokens',
              'refreshTokenExpiresAt'),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
