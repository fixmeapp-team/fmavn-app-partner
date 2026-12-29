// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'currency_code.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const CurrencyCode _$VND = const CurrencyCode._('VND');

CurrencyCode _$valueOf(String name) {
  switch (name) {
    case 'VND':
      return _$VND;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<CurrencyCode> _$values =
    BuiltSet<CurrencyCode>(const <CurrencyCode>[
  _$VND,
]);

class _$CurrencyCodeMeta {
  const _$CurrencyCodeMeta();
  CurrencyCode get VND => _$VND;
  CurrencyCode valueOf(String name) => _$valueOf(name);
  BuiltSet<CurrencyCode> get values => _$values;
}

abstract class _$CurrencyCodeMixin {
  // ignore: non_constant_identifier_names
  _$CurrencyCodeMeta get CurrencyCode => const _$CurrencyCodeMeta();
}

Serializer<CurrencyCode> _$currencyCodeSerializer = _$CurrencyCodeSerializer();

class _$CurrencyCodeSerializer implements PrimitiveSerializer<CurrencyCode> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'VND': 'VND',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'VND': 'VND',
  };

  @override
  final Iterable<Type> types = const <Type>[CurrencyCode];
  @override
  final String wireName = 'CurrencyCode';

  @override
  Object serialize(Serializers serializers, CurrencyCode object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  CurrencyCode deserialize(Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      CurrencyCode.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
