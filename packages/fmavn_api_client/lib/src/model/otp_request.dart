//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:fmavn_api_client/src/model/client_app.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'otp_request.g.dart';

/// Asks for a one-time code by SMS.
///
/// Properties:
/// * [phoneNumber] - Mobile phone number in E.164 format. v1 accepts Vietnamese mobile numbers only. Apps turn `0901234567` into `+84901234567` before sending.
/// * [app] 
@BuiltValue()
abstract class OtpRequest implements Built<OtpRequest, OtpRequestBuilder> {
  /// Mobile phone number in E.164 format. v1 accepts Vietnamese mobile numbers only. Apps turn `0901234567` into `+84901234567` before sending.
  @BuiltValueField(wireName: r'phone_number')
  String get phoneNumber;

  @BuiltValueField(wireName: r'app')
  ClientApp get app;
  // enum appEnum {  customer,  partner,  };

  OtpRequest._();

  factory OtpRequest([void updates(OtpRequestBuilder b)]) = _$OtpRequest;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(OtpRequestBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<OtpRequest> get serializer => _$OtpRequestSerializer();
}

class _$OtpRequestSerializer implements PrimitiveSerializer<OtpRequest> {
  @override
  final Iterable<Type> types = const [OtpRequest, _$OtpRequest];

  @override
  final String wireName = r'OtpRequest';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    OtpRequest object, {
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
  }

  @override
  Object serialize(
    Serializers serializers,
    OtpRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required OtpRequestBuilder result,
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
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  OtpRequest deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = OtpRequestBuilder();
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


