//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'otp_challenge.g.dart';

/// When the code stops working and when a new one may be requested. The same for every phone number, with or without an account.
///
/// Properties:
/// * [expiresAt] - The code is valid until this time, 3 minutes after the request.
/// * [resendAt] - A new code may be requested from this time on, 60 seconds after the request.
@BuiltValue()
abstract class OtpChallenge implements Built<OtpChallenge, OtpChallengeBuilder> {
  /// The code is valid until this time, 3 minutes after the request.
  @BuiltValueField(wireName: r'expires_at')
  DateTime get expiresAt;

  /// A new code may be requested from this time on, 60 seconds after the request.
  @BuiltValueField(wireName: r'resend_at')
  DateTime get resendAt;

  OtpChallenge._();

  factory OtpChallenge([void updates(OtpChallengeBuilder b)]) = _$OtpChallenge;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(OtpChallengeBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<OtpChallenge> get serializer => _$OtpChallengeSerializer();
}

class _$OtpChallengeSerializer implements PrimitiveSerializer<OtpChallenge> {
  @override
  final Iterable<Type> types = const [OtpChallenge, _$OtpChallenge];

  @override
  final String wireName = r'OtpChallenge';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    OtpChallenge object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'expires_at';
    yield serializers.serialize(
      object.expiresAt,
      specifiedType: const FullType(DateTime),
    );
    yield r'resend_at';
    yield serializers.serialize(
      object.resendAt,
      specifiedType: const FullType(DateTime),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    OtpChallenge object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required OtpChallengeBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'expires_at':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(DateTime),
          ) as DateTime;
          result.expiresAt = valueDes;
          break;
        case r'resend_at':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(DateTime),
          ) as DateTime;
          result.resendAt = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  OtpChallenge deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = OtpChallengeBuilder();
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


