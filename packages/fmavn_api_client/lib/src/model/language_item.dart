//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'language_item.g.dart';

/// A language the apps and the API support (ADR 0012).
///
/// Properties:
/// * [code] - BCP 47 language tag (ADR 0012). v1 supports `vi` (default) and `en`; `GET /v1/languages` returns the current list.
/// * [name] - Name of the language in that language, for the language picker.
/// * [englishName] - Name of the language in English.
/// * [isDefault] - Whether this is the fallback language. Exactly one item is the default.
@BuiltValue()
abstract class LanguageItem implements Built<LanguageItem, LanguageItemBuilder> {
  /// BCP 47 language tag (ADR 0012). v1 supports `vi` (default) and `en`; `GET /v1/languages` returns the current list.
  @BuiltValueField(wireName: r'code')
  String get code;

  /// Name of the language in that language, for the language picker.
  @BuiltValueField(wireName: r'name')
  String get name;

  /// Name of the language in English.
  @BuiltValueField(wireName: r'english_name')
  String get englishName;

  /// Whether this is the fallback language. Exactly one item is the default.
  @BuiltValueField(wireName: r'is_default')
  bool get isDefault;

  LanguageItem._();

  factory LanguageItem([void updates(LanguageItemBuilder b)]) = _$LanguageItem;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(LanguageItemBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<LanguageItem> get serializer => _$LanguageItemSerializer();
}

class _$LanguageItemSerializer implements PrimitiveSerializer<LanguageItem> {
  @override
  final Iterable<Type> types = const [LanguageItem, _$LanguageItem];

  @override
  final String wireName = r'LanguageItem';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    LanguageItem object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'code';
    yield serializers.serialize(
      object.code,
      specifiedType: const FullType(String),
    );
    yield r'name';
    yield serializers.serialize(
      object.name,
      specifiedType: const FullType(String),
    );
    yield r'english_name';
    yield serializers.serialize(
      object.englishName,
      specifiedType: const FullType(String),
    );
    yield r'is_default';
    yield serializers.serialize(
      object.isDefault,
      specifiedType: const FullType(bool),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    LanguageItem object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required LanguageItemBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'code':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.code = valueDes;
          break;
        case r'name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.name = valueDes;
          break;
        case r'english_name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.englishName = valueDes;
          break;
        case r'is_default':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.isDefault = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  LanguageItem deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = LanguageItemBuilder();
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


