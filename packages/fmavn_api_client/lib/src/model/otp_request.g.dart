// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'otp_request.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$OtpRequest extends OtpRequest {
  @override
  final String phoneNumber;
  @override
  final ClientApp app;

  factory _$OtpRequest([void Function(OtpRequestBuilder)? updates]) =>
      (OtpRequestBuilder()..update(updates))._build();

  _$OtpRequest._({required this.phoneNumber, required this.app}) : super._();
  @override
  OtpRequest rebuild(void Function(OtpRequestBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  OtpRequestBuilder toBuilder() => OtpRequestBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is OtpRequest &&
        phoneNumber == other.phoneNumber &&
        app == other.app;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, phoneNumber.hashCode);
    _$hash = $jc(_$hash, app.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'OtpRequest')
          ..add('phoneNumber', phoneNumber)
          ..add('app', app))
        .toString();
  }
}

class OtpRequestBuilder implements Builder<OtpRequest, OtpRequestBuilder> {
  _$OtpRequest? _$v;

  String? _phoneNumber;
  String? get phoneNumber => _$this._phoneNumber;
  set phoneNumber(String? phoneNumber) => _$this._phoneNumber = phoneNumber;

  ClientApp? _app;
  ClientApp? get app => _$this._app;
  set app(ClientApp? app) => _$this._app = app;

  OtpRequestBuilder() {
    OtpRequest._defaults(this);
  }

  OtpRequestBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _phoneNumber = $v.phoneNumber;
      _app = $v.app;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(OtpRequest other) {
    _$v = other as _$OtpRequest;
  }

  @override
  void update(void Function(OtpRequestBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  OtpRequest build() => _build();

  _$OtpRequest _build() {
    final _$result = _$v ??
        _$OtpRequest._(
          phoneNumber: BuiltValueNullFieldError.checkNotNull(
              phoneNumber, r'OtpRequest', 'phoneNumber'),
          app: BuiltValueNullFieldError.checkNotNull(app, r'OtpRequest', 'app'),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
