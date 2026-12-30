// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'account_role.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const AccountRole _$customer = const AccountRole._('customer');
const AccountRole _$partner = const AccountRole._('partner');

AccountRole _$valueOf(String name) {
  switch (name) {
    case 'customer':
      return _$customer;
    case 'partner':
      return _$partner;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<AccountRole> _$values =
    BuiltSet<AccountRole>(const <AccountRole>[
  _$customer,
  _$partner,
]);

class _$AccountRoleMeta {
  const _$AccountRoleMeta();
  AccountRole get customer => _$customer;
  AccountRole get partner => _$partner;
  AccountRole valueOf(String name) => _$valueOf(name);
  BuiltSet<AccountRole> get values => _$values;
}

abstract class _$AccountRoleMixin {
  // ignore: non_constant_identifier_names
  _$AccountRoleMeta get AccountRole => const _$AccountRoleMeta();
}

Serializer<AccountRole> _$accountRoleSerializer = _$AccountRoleSerializer();

class _$AccountRoleSerializer implements PrimitiveSerializer<AccountRole> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'customer': 'customer',
    'partner': 'partner',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'customer': 'customer',
    'partner': 'partner',
  };

  @override
  final Iterable<Type> types = const <Type>[AccountRole];
  @override
  final String wireName = 'AccountRole';

  @override
  Object serialize(Serializers serializers, AccountRole object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  AccountRole deserialize(Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      AccountRole.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
