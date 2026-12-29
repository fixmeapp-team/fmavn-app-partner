//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:fmavn_api_client/src/model/date.dart';
import 'package:fmavn_api_client/src/model/account_gender.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'account_update.g.dart';

/// Fields to change. Fields left out keep their value; `null` clears a field that allows it.
///
/// Properties:
/// * [displayName] - Name shown in the apps.
/// * [email] - Contact address. It is not verified and not used to sign in.
/// * [language] - BCP 47 language tag (ADR 0012). v1 supports `vi` (default) and `en`; `GET /v1/languages` returns the current list.
/// * [gender] - `null` clears it.
/// * [birthOn] - Birth date, in the past.
@BuiltValue()
abstract class AccountUpdate implements Built<AccountUpdate, AccountUpdateBuilder> {
  /// Name shown in the apps.
  @BuiltValueField(wireName: r'display_name')
  String? get displayName;

  /// Contact address. It is not verified and not used to sign in.
  @BuiltValueField(wireName: r'email')
  String? get email;

  /// BCP 47 language tag (ADR 0012). v1 supports `vi` (default) and `en`; `GET /v1/languages` returns the current list.
  @BuiltValueField(wireName: r'language')
  String? get language;

  /// `null` clears it.
  @BuiltValueField(wireName: r'gender')
  AccountGender? get gender;
  // enum genderEnum {  female,  male,  other,  };

  /// Birth date, in the past.
  @BuiltValueField(wireName: r'birth_on')
  Date? get birthOn;

  AccountUpdate._();

  factory AccountUpdate([void updates(AccountUpdateBuilder b)]) = _$AccountUpdate;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(AccountUpdateBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<AccountUpdate> get serializer => _$AccountUpdateSerializer();
}

class _$AccountUpdateSerializer implements PrimitiveSerializer<AccountUpdate> {
  @override
  final Iterable<Type> types = const [AccountUpdate, _$AccountUpdate];

  @override
  final String wireName = r'AccountUpdate';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    AccountUpdate object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.displayName != null) {
      yield r'display_name';
      yield serializers.serialize(
        object.displayName,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.email != null) {
      yield r'email';
      yield serializers.serialize(
        object.email,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.language != null) {
      yield r'language';
      yield serializers.serialize(
        object.language,
        specifiedType: const FullType(String),
      );
    }
    if (object.gender != null) {
      yield r'gender';
      yield serializers.serialize(
        object.gender,
        specifiedType: const FullType.nullable(AccountGender),
      );
    }
    if (object.birthOn != null) {
      yield r'birth_on';
      yield serializers.serialize(
        object.birthOn,
        specifiedType: const FullType.nullable(Date),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    AccountUpdate object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required AccountUpdateBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'display_name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.displayName = valueDes;
          break;
        case r'email':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.email = valueDes;
          break;
        case r'language':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.language = valueDes;
          break;
        case r'gender':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(AccountGender),
          ) as AccountGender?;
          if (valueDes == null) continue;
          result.gender = valueDes;
          break;
        case r'birth_on':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(Date),
          ) as Date?;
          if (valueDes == null) continue;
          result.birthOn = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  AccountUpdate deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = AccountUpdateBuilder();
    final serializedList = (serialized as Iterable<Object?>).toList();
    final unhandled = <Object?>[];
    _deserializeProperties(
      serializers,
      serialized,
      specifiedType: specifiedType,
      serializedList: serializedList,
      unhandled: unhandled,
      result: result,
    );
    return result.build();
  }
}


