//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'session_tokens.g.dart';

/// Tokens of one signed-in session.
///
/// Properties:
/// * [accessToken] - JWT for `Authorization: Bearer <token>`. Clients do not read what is inside.
/// * [accessTokenExpiresAt] - 15 minutes after the token was issued.
/// * [refreshToken] - Opaque and good for one use. Store it in the device's secure storage.
/// * [refreshTokenExpiresAt] - 30 days after the token was issued. Every refresh starts a new 30 days.
@BuiltValue(instantiable: false)
abstract class SessionTokens  {
  /// JWT for `Authorization: Bearer <token>`. Clients do not read what is inside.
  @BuiltValueField(wireName: r'access_token')
  String get accessToken;

  /// 15 minutes after the token was issued.
  @BuiltValueField(wireName: r'access_token_expires_at')
  DateTime get accessTokenExpiresAt;

  /// Opaque and good for one use. Store it in the device's secure storage.
  @BuiltValueField(wireName: r'refresh_token')
  String get refreshToken;

  /// 30 days after the token was issued. Every refresh starts a new 30 days.
  @BuiltValueField(wireName: r'refresh_token_expires_at')
  DateTime get refreshTokenExpiresAt;

  @BuiltValueSerializer(custom: true)
  static Serializer<SessionTokens> get serializer => _$SessionTokensSerializer();
}

class _$SessionTokensSerializer implements PrimitiveSerializer<SessionTokens> {
  @override
  final Iterable<Type> types = const [SessionTokens];

  @override
  final String wireName = r'SessionTokens';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    SessionTokens object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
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
    yield r'refresh_token';
    yield serializers.serialize(
      object.refreshToken,
      specifiedType: const FullType(String),
    );
    yield r'refresh_token_expires_at';
    yield serializers.serialize(
      object.refreshTokenExpiresAt,
      specifiedType: const FullType(DateTime),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    SessionTokens object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  @override
  SessionTokens deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return serializers.deserialize(serialized, specifiedType: FullType($SessionTokens)) as $SessionTokens;
  }
}


/// a concrete implementation of [SessionTokens], since [SessionTokens] is not instantiable
@BuiltValue(instantiable: true)
abstract class $SessionTokens implements SessionTokens, Built<$SessionTokens, $SessionTokensBuilder> {
  $SessionTokens._();

  factory $SessionTokens([void Function($SessionTokensBuilder)? updates]) = _$$SessionTokens;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults($SessionTokensBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<$SessionTokens> get serializer => _$$SessionTokensSerializer();
}

class _$$SessionTokensSerializer implements PrimitiveSerializer<$SessionTokens> {
  @override
  final Iterable<Type> types = const [$SessionTokens, _$$SessionTokens];

  @override
  final String wireName = r'$SessionTokens';

  @override
  Object serialize(
    Serializers serializers,
    $SessionTokens object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return serializers.serialize(object, specifiedType: FullType(SessionTokens))!;
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required SessionTokensBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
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
        case r'refresh_token':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.refreshToken = valueDes;
          break;
        case r'refresh_token_expires_at':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(DateTime),
          ) as DateTime;
          result.refreshTokenExpiresAt = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  $SessionTokens deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = $SessionTokensBuilder();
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

