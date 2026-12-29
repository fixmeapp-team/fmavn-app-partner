//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:fmavn_api_client/src/model/date.dart';
import 'package:fmavn_api_client/src/model/account_role.dart';
import 'package:fmavn_api_client/src/model/account_gender.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'account.g.dart';

/// The signed-in person's own account. Never returned for anyone else.
///
/// Properties:
/// * [id] - Identifier of a resource. UUID version 7, so ids sort by creation time (`api-naming.md` section 3).
/// * [phoneNumber] - Mobile phone number in E.164 format. v1 accepts Vietnamese mobile numbers only. Apps turn `0901234567` into `+84901234567` before sending.
/// * [roles] - Roles of the account. One phone number has one account, which can be both customer and partner.
/// * [displayName] - Name shown in the apps; `null` until the person sets it.
/// * [email] - Contact address, not verified and not used to sign in.
/// * [language] - BCP 47 language tag (ADR 0012). v1 supports `vi` (default) and `en`; `GET /v1/languages` returns the current list.
/// * [avatarUrl] - Address of the profile picture; `null` when there is none.
/// * [gender] - `null` when not given.
/// * [birthOn] - Birth date; `null` when not given.
/// * [createdAt] - Point in time, RFC 3339 in UTC with `Z` (`api-naming.md` section 4). Fields of this type end in `_at`.
@BuiltValue()
abstract class Account implements Built<Account, AccountBuilder> {
  /// Identifier of a resource. UUID version 7, so ids sort by creation time (`api-naming.md` section 3).
  @BuiltValueField(wireName: r'id')
  String get id;

  /// Mobile phone number in E.164 format. v1 accepts Vietnamese mobile numbers only. Apps turn `0901234567` into `+84901234567` before sending.
  @BuiltValueField(wireName: r'phone_number')
  String get phoneNumber;

  /// Roles of the account. One phone number has one account, which can be both customer and partner.
  @BuiltValueField(wireName: r'roles')
  BuiltSet<AccountRole> get roles;

  /// Name shown in the apps; `null` until the person sets it.
  @BuiltValueField(wireName: r'display_name')
  String? get displayName;

  /// Contact address, not verified and not used to sign in.
  @BuiltValueField(wireName: r'email')
  String? get email;

  /// BCP 47 language tag (ADR 0012). v1 supports `vi` (default) and `en`; `GET /v1/languages` returns the current list.
  @BuiltValueField(wireName: r'language')
  String get language;

  /// Address of the profile picture; `null` when there is none.
  @BuiltValueField(wireName: r'avatar_url')
  String? get avatarUrl;

  /// `null` when not given.
  @BuiltValueField(wireName: r'gender')
  AccountGender? get gender;
  // enum genderEnum {  female,  male,  other,  };

  /// Birth date; `null` when not given.
  @BuiltValueField(wireName: r'birth_on')
  Date? get birthOn;

  /// Point in time, RFC 3339 in UTC with `Z` (`api-naming.md` section 4). Fields of this type end in `_at`.
  @BuiltValueField(wireName: r'created_at')
  DateTime get createdAt;

  Account._();

  factory Account([void updates(AccountBuilder b)]) = _$Account;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(AccountBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<Account> get serializer => _$AccountSerializer();
}

class _$AccountSerializer implements PrimitiveSerializer<Account> {
  @override
  final Iterable<Type> types = const [Account, _$Account];

  @override
  final String wireName = r'Account';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    Account object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'id';
    yield serializers.serialize(
      object.id,
      specifiedType: const FullType(String),
    );
    yield r'phone_number';
    yield serializers.serialize(
      object.phoneNumber,
      specifiedType: const FullType(String),
    );
    yield r'roles';
    yield serializers.serialize(
      object.roles,
      specifiedType: const FullType(BuiltSet, [FullType(AccountRole)]),
    );
    yield r'display_name';
    yield object.displayName == null ? null : serializers.serialize(
      object.displayName,
      specifiedType: const FullType.nullable(String),
    );
    yield r'email';
    yield object.email == null ? null : serializers.serialize(
      object.email,
      specifiedType: const FullType.nullable(String),
    );
    yield r'language';
    yield serializers.serialize(
      object.language,
      specifiedType: const FullType(String),
    );
    yield r'avatar_url';
    yield object.avatarUrl == null ? null : serializers.serialize(
      object.avatarUrl,
      specifiedType: const FullType.nullable(String),
    );
    yield r'gender';
    yield object.gender == null ? null : serializers.serialize(
      object.gender,
      specifiedType: const FullType.nullable(AccountGender),
    );
    yield r'birth_on';
    yield object.birthOn == null ? null : serializers.serialize(
      object.birthOn,
      specifiedType: const FullType.nullable(Date),
    );
    yield r'created_at';
    yield serializers.serialize(
      object.createdAt,
      specifiedType: const FullType(DateTime),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    Account object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required AccountBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.id = valueDes;
          break;
        case r'phone_number':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.phoneNumber = valueDes;
          break;
        case r'roles':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltSet, [FullType(AccountRole)]),
          ) as BuiltSet<AccountRole>;
          result.roles.replace(valueDes);
          break;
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
            specifiedType: const FullType(String),
          ) as String;
          result.language = valueDes;
          break;
        case r'avatar_url':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.avatarUrl = valueDes;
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
        case r'created_at':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(DateTime),
          ) as DateTime;
          result.createdAt = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  Account deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = AccountBuilder();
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


