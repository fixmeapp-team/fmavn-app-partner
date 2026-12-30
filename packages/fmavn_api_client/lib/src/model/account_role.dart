//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'account_role.g.dart';

/// What an account may act as. More roles may be added, so clients ignore values they do not know.
class AccountRole extends EnumClass {

  @BuiltValueEnumConst(wireName: r'customer')
  static const AccountRole customer = _$customer;
  @BuiltValueEnumConst(wireName: r'partner')
  static const AccountRole partner = _$partner;

  static Serializer<AccountRole> get serializer => _$accountRoleSerializer;

  const AccountRole._(String name): super(name);

  static BuiltSet<AccountRole> get values => _$values;
  static AccountRole valueOf(String name) => _$valueOf(name);
}

/// Optionally, enum_class can generate a mixin to go with your enum for use
/// with Angular. It exposes your enum constants as getters. So, if you mix it
/// in to your Dart component class, the values become available to the
/// corresponding Angular template.
///
/// Trigger mixin generation by writing a line like this one next to your enum.
abstract class AccountRoleMixin = Object with _$AccountRoleMixin;

