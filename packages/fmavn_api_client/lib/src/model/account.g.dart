// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'account.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$Account extends Account {
  @override
  final String id;
  @override
  final String phoneNumber;
  @override
  final BuiltSet<AccountRole> roles;
  @override
  final String? displayName;
  @override
  final String? email;
  @override
  final String language;
  @override
  final String? avatarUrl;
  @override
  final AccountGender? gender;
  @override
  final Date? birthOn;
  @override
  final DateTime createdAt;

  factory _$Account([void Function(AccountBuilder)? updates]) =>
      (AccountBuilder()..update(updates))._build();

  _$Account._(
      {required this.id,
      required this.phoneNumber,
      required this.roles,
      this.displayName,
      this.email,
      required this.language,
      this.avatarUrl,
      this.gender,
      this.birthOn,
      required this.createdAt})
      : super._();
  @override
  Account rebuild(void Function(AccountBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  AccountBuilder toBuilder() => AccountBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is Account &&
        id == other.id &&
        phoneNumber == other.phoneNumber &&
        roles == other.roles &&
        displayName == other.displayName &&
        email == other.email &&
        language == other.language &&
        avatarUrl == other.avatarUrl &&
        gender == other.gender &&
        birthOn == other.birthOn &&
        createdAt == other.createdAt;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, phoneNumber.hashCode);
    _$hash = $jc(_$hash, roles.hashCode);
    _$hash = $jc(_$hash, displayName.hashCode);
    _$hash = $jc(_$hash, email.hashCode);
    _$hash = $jc(_$hash, language.hashCode);
    _$hash = $jc(_$hash, avatarUrl.hashCode);
    _$hash = $jc(_$hash, gender.hashCode);
    _$hash = $jc(_$hash, birthOn.hashCode);
    _$hash = $jc(_$hash, createdAt.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'Account')
          ..add('id', id)
          ..add('phoneNumber', phoneNumber)
          ..add('roles', roles)
          ..add('displayName', displayName)
          ..add('email', email)
          ..add('language', language)
          ..add('avatarUrl', avatarUrl)
          ..add('gender', gender)
          ..add('birthOn', birthOn)
          ..add('createdAt', createdAt))
        .toString();
  }
}

class AccountBuilder implements Builder<Account, AccountBuilder> {
  _$Account? _$v;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  String? _phoneNumber;
  String? get phoneNumber => _$this._phoneNumber;
  set phoneNumber(String? phoneNumber) => _$this._phoneNumber = phoneNumber;

  SetBuilder<AccountRole>? _roles;
  SetBuilder<AccountRole> get roles =>
      _$this._roles ??= SetBuilder<AccountRole>();
  set roles(SetBuilder<AccountRole>? roles) => _$this._roles = roles;

  String? _displayName;
  String? get displayName => _$this._displayName;
  set displayName(String? displayName) => _$this._displayName = displayName;

  String? _email;
  String? get email => _$this._email;
  set email(String? email) => _$this._email = email;

  String? _language;
  String? get language => _$this._language;
  set language(String? language) => _$this._language = language;

  String? _avatarUrl;
  String? get avatarUrl => _$this._avatarUrl;
  set avatarUrl(String? avatarUrl) => _$this._avatarUrl = avatarUrl;

  AccountGender? _gender;
  AccountGender? get gender => _$this._gender;
  set gender(AccountGender? gender) => _$this._gender = gender;

  Date? _birthOn;
  Date? get birthOn => _$this._birthOn;
  set birthOn(Date? birthOn) => _$this._birthOn = birthOn;

  DateTime? _createdAt;
  DateTime? get createdAt => _$this._createdAt;
  set createdAt(DateTime? createdAt) => _$this._createdAt = createdAt;

  AccountBuilder() {
    Account._defaults(this);
  }

  AccountBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _phoneNumber = $v.phoneNumber;
      _roles = $v.roles.toBuilder();
      _displayName = $v.displayName;
      _email = $v.email;
      _language = $v.language;
      _avatarUrl = $v.avatarUrl;
      _gender = $v.gender;
      _birthOn = $v.birthOn;
      _createdAt = $v.createdAt;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(Account other) {
    _$v = other as _$Account;
  }

  @override
  void update(void Function(AccountBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  Account build() => _build();

  _$Account _build() {
    _$Account _$result;
    try {
      _$result = _$v ??
          _$Account._(
            id: BuiltValueNullFieldError.checkNotNull(id, r'Account', 'id'),
            phoneNumber: BuiltValueNullFieldError.checkNotNull(
                phoneNumber, r'Account', 'phoneNumber'),
            roles: roles.build(),
            displayName: displayName,
            email: email,
            language: BuiltValueNullFieldError.checkNotNull(
                language, r'Account', 'language'),
            avatarUrl: avatarUrl,
            gender: gender,
            birthOn: birthOn,
            createdAt: BuiltValueNullFieldError.checkNotNull(
                createdAt, r'Account', 'createdAt'),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'roles';
        roles.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'Account', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
