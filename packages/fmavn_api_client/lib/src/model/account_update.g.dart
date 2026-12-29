// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'account_update.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$AccountUpdate extends AccountUpdate {
  @override
  final String? displayName;
  @override
  final String? email;
  @override
  final String? language;
  @override
  final AccountGender? gender;
  @override
  final Date? birthOn;

  factory _$AccountUpdate([void Function(AccountUpdateBuilder)? updates]) =>
      (AccountUpdateBuilder()..update(updates))._build();

  _$AccountUpdate._(
      {this.displayName, this.email, this.language, this.gender, this.birthOn})
      : super._();
  @override
  AccountUpdate rebuild(void Function(AccountUpdateBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  AccountUpdateBuilder toBuilder() => AccountUpdateBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is AccountUpdate &&
        displayName == other.displayName &&
        email == other.email &&
        language == other.language &&
        gender == other.gender &&
        birthOn == other.birthOn;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, displayName.hashCode);
    _$hash = $jc(_$hash, email.hashCode);
    _$hash = $jc(_$hash, language.hashCode);
    _$hash = $jc(_$hash, gender.hashCode);
    _$hash = $jc(_$hash, birthOn.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'AccountUpdate')
          ..add('displayName', displayName)
          ..add('email', email)
          ..add('language', language)
          ..add('gender', gender)
          ..add('birthOn', birthOn))
        .toString();
  }
}

class AccountUpdateBuilder
    implements Builder<AccountUpdate, AccountUpdateBuilder> {
  _$AccountUpdate? _$v;

  String? _displayName;
  String? get displayName => _$this._displayName;
  set displayName(String? displayName) => _$this._displayName = displayName;

  String? _email;
  String? get email => _$this._email;
  set email(String? email) => _$this._email = email;

  String? _language;
  String? get language => _$this._language;
  set language(String? language) => _$this._language = language;

  AccountGender? _gender;
  AccountGender? get gender => _$this._gender;
  set gender(AccountGender? gender) => _$this._gender = gender;

  Date? _birthOn;
  Date? get birthOn => _$this._birthOn;
  set birthOn(Date? birthOn) => _$this._birthOn = birthOn;

  AccountUpdateBuilder() {
    AccountUpdate._defaults(this);
  }

  AccountUpdateBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _displayName = $v.displayName;
      _email = $v.email;
      _language = $v.language;
      _gender = $v.gender;
      _birthOn = $v.birthOn;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(AccountUpdate other) {
    _$v = other as _$AccountUpdate;
  }

  @override
  void update(void Function(AccountUpdateBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  AccountUpdate build() => _build();

  _$AccountUpdate _build() {
    final _$result = _$v ??
        _$AccountUpdate._(
          displayName: displayName,
          email: email,
          language: language,
          gender: gender,
          birthOn: birthOn,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
