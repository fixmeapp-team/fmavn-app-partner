//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:fmavn_api_client/src/model/field_error.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'problem_details.g.dart';

/// Error body for every 4xx and 5xx response (RFC 9457), sent as `application/problem+json`. Clients branch on `code`; `title`, `detail` and `errors[].message` are in the request language and safe to show to users. See `docs/conventions/api-naming.md` section 9. 
///
/// Properties:
/// * [type] - Identifies the problem type; relative to the API origin.
/// * [title] - Short summary of the problem type, in the request language.
/// * [status] - HTTP status code, repeated for convenience.
/// * [code] - Stable machine-readable code that clients branch on.
/// * [detail] - Explanation specific to this occurrence, in the request language.
/// * [traceId] - Server trace identifier; present on 5xx responses for support requests.
/// * [errors] - Field-level problems; present on 400 and 422 responses.
@BuiltValue()
abstract class ProblemDetails implements Built<ProblemDetails, ProblemDetailsBuilder> {
  /// Identifies the problem type; relative to the API origin.
  @BuiltValueField(wireName: r'type')
  String get type;

  /// Short summary of the problem type, in the request language.
  @BuiltValueField(wireName: r'title')
  String get title;

  /// HTTP status code, repeated for convenience.
  @BuiltValueField(wireName: r'status')
  int get status;

  /// Stable machine-readable code that clients branch on.
  @BuiltValueField(wireName: r'code')
  String get code;

  /// Explanation specific to this occurrence, in the request language.
  @BuiltValueField(wireName: r'detail')
  String? get detail;

  /// Server trace identifier; present on 5xx responses for support requests.
  @BuiltValueField(wireName: r'trace_id')
  String? get traceId;

  /// Field-level problems; present on 400 and 422 responses.
  @BuiltValueField(wireName: r'errors')
  BuiltList<FieldError>? get errors;

  ProblemDetails._();

  factory ProblemDetails([void updates(ProblemDetailsBuilder b)]) = _$ProblemDetails;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ProblemDetailsBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ProblemDetails> get serializer => _$ProblemDetailsSerializer();
}

class _$ProblemDetailsSerializer implements PrimitiveSerializer<ProblemDetails> {
  @override
  final Iterable<Type> types = const [ProblemDetails, _$ProblemDetails];

  @override
  final String wireName = r'ProblemDetails';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ProblemDetails object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'type';
    yield serializers.serialize(
      object.type,
      specifiedType: const FullType(String),
    );
    yield r'title';
    yield serializers.serialize(
      object.title,
      specifiedType: const FullType(String),
    );
    yield r'status';
    yield serializers.serialize(
      object.status,
      specifiedType: const FullType(int),
    );
    yield r'code';
    yield serializers.serialize(
      object.code,
      specifiedType: const FullType(String),
    );
    if (object.detail != null) {
      yield r'detail';
      yield serializers.serialize(
        object.detail,
        specifiedType: const FullType(String),
      );
    }
    if (object.traceId != null) {
      yield r'trace_id';
      yield serializers.serialize(
        object.traceId,
        specifiedType: const FullType(String),
      );
    }
    if (object.errors != null) {
      yield r'errors';
      yield serializers.serialize(
        object.errors,
        specifiedType: const FullType(BuiltList, [FullType(FieldError)]),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    ProblemDetails object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ProblemDetailsBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'type':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.type = valueDes;
          break;
        case r'title':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.title = valueDes;
          break;
        case r'status':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.status = valueDes;
          break;
        case r'code':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.code = valueDes;
          break;
        case r'detail':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.detail = valueDes;
          break;
        case r'trace_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.traceId = valueDes;
          break;
        case r'errors':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(FieldError)]),
          ) as BuiltList<FieldError>?;
          if (valueDes == null) continue;
          result.errors.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ProblemDetails deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ProblemDetailsBuilder();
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


