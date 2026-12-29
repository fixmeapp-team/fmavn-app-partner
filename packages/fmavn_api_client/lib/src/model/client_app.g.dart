// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'client_app.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const ClientApp _$customer = const ClientApp._('customer');
const ClientApp _$partner = const ClientApp._('partner');

ClientApp _$valueOf(String name) {
  switch (name) {
    case 'customer':
      return _$customer;
    case 'partner':
      return _$partner;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<ClientApp> _$values = BuiltSet<ClientApp>(const <ClientApp>[
  _$customer,
  _$partner,
]);

class _$ClientAppMeta {
  const _$ClientAppMeta();
  ClientApp get customer => _$customer;
  ClientApp get partner => _$partner;
  ClientApp valueOf(String name) => _$valueOf(name);
  BuiltSet<ClientApp> get values => _$values;
}

abstract class _$ClientAppMixin {
  // ignore: non_constant_identifier_names
  _$ClientAppMeta get ClientApp => const _$ClientAppMeta();
}

Serializer<ClientApp> _$clientAppSerializer = _$ClientAppSerializer();

class _$ClientAppSerializer implements PrimitiveSerializer<ClientApp> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'customer': 'customer',
    'partner': 'partner',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'customer': 'customer',
    'partner': 'partner',
  };

  @override
  final Iterable<Type> types = const <Type>[ClientApp];
  @override
  final String wireName = 'ClientApp';

  @override
  Object serialize(Serializers serializers, ClientApp object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  ClientApp deserialize(Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      ClientApp.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
