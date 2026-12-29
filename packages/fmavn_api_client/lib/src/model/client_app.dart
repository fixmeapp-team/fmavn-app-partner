//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'client_app.g.dart';

/// The app the person signs in to. It decides which role the account gets.
class ClientApp extends EnumClass {

  @BuiltValueEnumConst(wireName: r'customer')
  static const ClientApp customer = _$customer;
  @BuiltValueEnumConst(wireName: r'partner')
  static const ClientApp partner = _$partner;

  static Serializer<ClientApp> get serializer => _$clientAppSerializer;

  const ClientApp._(String name): super(name);

  static BuiltSet<ClientApp> get values => _$values;
  static ClientApp valueOf(String name) => _$valueOf(name);
}

/// Optionally, enum_class can generate a mixin to go with your enum for use
/// with Angular. It exposes your enum constants as getters. So, if you mix it
/// in to your Dart component class, the values become available to the
/// corresponding Angular template.
///
/// Trigger mixin generation by writing a line like this one next to your enum.
abstract class ClientAppMixin = Object with _$ClientAppMixin;

