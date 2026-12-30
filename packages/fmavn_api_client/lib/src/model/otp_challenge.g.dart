// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'otp_challenge.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$OtpChallenge extends OtpChallenge {
  @override
  final DateTime expiresAt;
  @override
  final DateTime resendAt;

  factory _$OtpChallenge([void Function(OtpChallengeBuilder)? updates]) =>
      (OtpChallengeBuilder()..update(updates))._build();

  _$OtpChallenge._({required this.expiresAt, required this.resendAt})
      : super._();
  @override
  OtpChallenge rebuild(void Function(OtpChallengeBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  OtpChallengeBuilder toBuilder() => OtpChallengeBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is OtpChallenge &&
        expiresAt == other.expiresAt &&
        resendAt == other.resendAt;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, expiresAt.hashCode);
    _$hash = $jc(_$hash, resendAt.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'OtpChallenge')
          ..add('expiresAt', expiresAt)
          ..add('resendAt', resendAt))
        .toString();
  }
}

class OtpChallengeBuilder
    implements Builder<OtpChallenge, OtpChallengeBuilder> {
  _$OtpChallenge? _$v;

  DateTime? _expiresAt;
  DateTime? get expiresAt => _$this._expiresAt;
  set expiresAt(DateTime? expiresAt) => _$this._expiresAt = expiresAt;

  DateTime? _resendAt;
  DateTime? get resendAt => _$this._resendAt;
  set resendAt(DateTime? resendAt) => _$this._resendAt = resendAt;

  OtpChallengeBuilder() {
    OtpChallenge._defaults(this);
  }

  OtpChallengeBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _expiresAt = $v.expiresAt;
      _resendAt = $v.resendAt;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(OtpChallenge other) {
    _$v = other as _$OtpChallenge;
  }

  @override
  void update(void Function(OtpChallengeBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  OtpChallenge build() => _build();

  _$OtpChallenge _build() {
    final _$result = _$v ??
        _$OtpChallenge._(
          expiresAt: BuiltValueNullFieldError.checkNotNull(
              expiresAt, r'OtpChallenge', 'expiresAt'),
          resendAt: BuiltValueNullFieldError.checkNotNull(
              resendAt, r'OtpChallenge', 'resendAt'),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
