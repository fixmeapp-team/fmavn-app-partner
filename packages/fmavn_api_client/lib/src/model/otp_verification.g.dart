// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'otp_verification.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$OtpVerification extends OtpVerification {
  @override
  final String phoneNumber;
  @override
  final ClientApp app;
  @override
  final String code;

  factory _$OtpVerification([void Function(OtpVerificationBuilder)? updates]) =>
      (OtpVerificationBuilder()..update(updates))._build();

  _$OtpVerification._(
      {required this.phoneNumber, required this.app, required this.code})
      : super._();
  @override
  OtpVerification rebuild(void Function(OtpVerificationBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  OtpVerificationBuilder toBuilder() => OtpVerificationBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is OtpVerification &&
        phoneNumber == other.phoneNumber &&
        app == other.app &&
        code == other.code;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, phoneNumber.hashCode);
    _$hash = $jc(_$hash, app.hashCode);
    _$hash = $jc(_$hash, code.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'OtpVerification')
          ..add('phoneNumber', phoneNumber)
          ..add('app', app)
          ..add('code', code))
        .toString();
  }
}

class OtpVerificationBuilder
    implements Builder<OtpVerification, OtpVerificationBuilder> {
  _$OtpVerification? _$v;

  String? _phoneNumber;
  String? get phoneNumber => _$this._phoneNumber;
  set phoneNumber(String? phoneNumber) => _$this._phoneNumber = phoneNumber;

  ClientApp? _app;
  ClientApp? get app => _$this._app;
  set app(ClientApp? app) => _$this._app = app;

  String? _code;
  String? get code => _$this._code;
  set code(String? code) => _$this._code = code;

  OtpVerificationBuilder() {
    OtpVerification._defaults(this);
  }

  OtpVerificationBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _phoneNumber = $v.phoneNumber;
      _app = $v.app;
      _code = $v.code;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(OtpVerification other) {
    _$v = other as _$OtpVerification;
  }

  @override
  void update(void Function(OtpVerificationBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  OtpVerification build() => _build();

  _$OtpVerification _build() {
    final _$result = _$v ??
        _$OtpVerification._(
          phoneNumber: BuiltValueNullFieldError.checkNotNull(
              phoneNumber, r'OtpVerification', 'phoneNumber'),
          app: BuiltValueNullFieldError.checkNotNull(
              app, r'OtpVerification', 'app'),
          code: BuiltValueNullFieldError.checkNotNull(
              code, r'OtpVerification', 'code'),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
