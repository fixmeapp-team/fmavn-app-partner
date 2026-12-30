//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:fmavn_api_client/src/model/session_tokens.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'sign_in_result.g.dart';

/// Tokens of the new session, and whether this sign-in created the account.
///
/// Properties:
/// * [accessToken] - JWT for `Authorization: Bearer <token>`. Clients do not read what is inside.
/// * [accessTokenExpiresAt] - 15 minutes after the token was issued.
/// * [refreshToken] - Opaque and good for one use. Store it in the device's secure storage.
/// * [refreshTokenExpiresAt] - 30 days after the token was issued. Every refresh starts a new 30 days.
/// * [isNewAccount] - True when this sign-in created the account, so the app can ask for a name.
@BuiltValue()
abstract class SignInResult implements SessionTokens, Built<SignInResult, SignInResultBuilder> {
  /// True when this sign-in created the account, so the app can ask for a name.
  @BuiltValueField(wireName: r'is_new_account')
  bool get isNewAccount;

  SignInResult._();

  factory SignInResult([void updates(SignInResultBuilder b)]) = _$SignInResult;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(SignInResultBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<SignInResult> get serializer => _$SignInResultSerializer();
}

class _$SignInResultSerializer implements PrimitiveSerializer<SignInResult> {
  @override
  final Iterable<Type> types = const [SignInResult, _$SignInResult];

  @override
  final String wireName = r'SignInResult';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    SignInResult object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'refresh_token_expires_at';
    yield serializers.serialize(
      object.refreshTokenExpiresAt,
      specifiedType: const FullType(DateTime),
    );
    yield r'access_token';
    yield serializers.serialize(
      object.accessToken,
      specifiedType: const FullType(String),
    );
    yield r'access_token_expires_at';
    yield serializers.serialize(
      object.accessTokenExpiresAt,
      specifiedType: const FullType(DateTime),
    );
    yield r'is_new_account';
    yield serializers.serialize(
      object.isNewAccount,
      specifiedType: const FullType(bool),
    );
    yield r'refresh_token';
    yield serializers.serialize(
      object.refreshToken,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    SignInResult object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required SignInResultBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'refresh_token_expires_at':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(DateTime),
          ) as DateTime;
          result.refreshTokenExpiresAt = valueDes;
          break;
        case r'access_token':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.accessToken = valueDes;
          break;
        case r'access_token_expires_at':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(DateTime),
          ) as DateTime;
          result.accessTokenExpiresAt = valueDes;
          break;
        case r'is_new_account':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.isNewAccount = valueDes;
          break;
        case r'refresh_token':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.refreshToken = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  SignInResult deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = SignInResultBuilder();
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


