//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:fmavn_api_client/src/model/client_app.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'otp_verification.g.dart';

/// Proves that the person holds the phone number.
///
/// Properties:
/// * [phoneNumber] - Mobile phone number in E.164 format. v1 accepts Vietnamese mobile numbers only. Apps turn `0901234567` into `+84901234567` before sending.
/// * [app] 
/// * [code] - The 6-digit code from the SMS, as a string, because it may start with 0.
@BuiltValue()
abstract class OtpVerification implements Built<OtpVerification, OtpVerificationBuilder> {
  /// Mobile phone number in E.164 format. v1 accepts Vietnamese mobile numbers only. Apps turn `0901234567` into `+84901234567` before sending.
  @BuiltValueField(wireName: r'phone_number')
  String get phoneNumber;

  @BuiltValueField(wireName: r'app')
  ClientApp get app;
  // enum appEnum {  customer,  partner,  };

  /// The 6-digit code from the SMS, as a string, because it may start with 0.
  @BuiltValueField(wireName: r'code')
  String get code;

  OtpVerification._();

  factory OtpVerification([void updates(OtpVerificationBuilder b)]) = _$OtpVerification;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(OtpVerificationBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<OtpVerification> get serializer => _$OtpVerificationSerializer();
}

class _$OtpVerificationSerializer implements PrimitiveSerializer<OtpVerification> {
  @override
  final Iterable<Type> types = const [OtpVerification, _$OtpVerification];

  @override
  final String wireName = r'OtpVerification';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    OtpVerification object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'phone_number';
    yield serializers.serialize(
      object.phoneNumber,
      specifiedType: const FullType(String),
    );
    yield r'app';
    yield serializers.serialize(
      object.app,
      specifiedType: const FullType(ClientApp),
    );
    yield r'code';
    yield serializers.serialize(
      object.code,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    OtpVerification object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required OtpVerificationBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'phone_number':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.phoneNumber = valueDes;
          break;
        case r'app':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(ClientApp),
          ) as ClientApp;
          result.app = valueDes;
          break;
        case r'code':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.code = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  OtpVerification deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = OtpVerificationBuilder();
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


