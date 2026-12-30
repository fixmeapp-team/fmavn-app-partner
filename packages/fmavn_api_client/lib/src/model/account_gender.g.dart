// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'account_gender.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const AccountGender _$female = const AccountGender._('female');
const AccountGender _$male = const AccountGender._('male');
const AccountGender _$other = const AccountGender._('other');

AccountGender _$valueOf(String name) {
  switch (name) {
    case 'female':
      return _$female;
    case 'male':
      return _$male;
    case 'other':
      return _$other;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<AccountGender> _$values =
    BuiltSet<AccountGender>(const <AccountGender>[
  _$female,
  _$male,
  _$other,
]);

class _$AccountGenderMeta {
  const _$AccountGenderMeta();
  AccountGender get female => _$female;
  AccountGender get male => _$male;
  AccountGender get other => _$other;
  AccountGender valueOf(String name) => _$valueOf(name);
  BuiltSet<AccountGender> get values => _$values;
}

abstract class _$AccountGenderMixin {
  // ignore: non_constant_identifier_names
  _$AccountGenderMeta get AccountGender => const _$AccountGenderMeta();
}

Serializer<AccountGender> _$accountGenderSerializer =
    _$AccountGenderSerializer();

class _$AccountGenderSerializer implements PrimitiveSerializer<AccountGender> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'female': 'female',
    'male': 'male',
    'other': 'other',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'female': 'female',
    'male': 'male',
    'other': 'other',
  };

  @override
  final Iterable<Type> types = const <Type>[AccountGender];
  @override
  final String wireName = 'AccountGender';

  @override
  Object serialize(Serializers serializers, AccountGender object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  AccountGender deserialize(Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      AccountGender.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
