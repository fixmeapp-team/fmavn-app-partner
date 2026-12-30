//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:fmavn_api_client/src/model/language_item.dart';
import 'package:fmavn_api_client/src/model/list_page.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'language_list.g.dart';

/// Supported languages, in the standard list shape (one page, no paging needed today).
///
/// Properties:
/// * [nextCursor] - Opaque cursor for the next page; `null` on the last page. Tied to the same `sort` and filters.
/// * [hasMore] - Whether another page exists.
/// * [totalCount] - Total number of matching items; only present when the request sets `include_total=true` on endpoints that offer it.
/// * [items] 
@BuiltValue()
abstract class LanguageList implements ListPage, Built<LanguageList, LanguageListBuilder> {
  @BuiltValueField(wireName: r'items')
  BuiltList<LanguageItem> get items;

  LanguageList._();

  factory LanguageList([void updates(LanguageListBuilder b)]) = _$LanguageList;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(LanguageListBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<LanguageList> get serializer => _$LanguageListSerializer();
}

class _$LanguageListSerializer implements PrimitiveSerializer<LanguageList> {
  @override
  final Iterable<Type> types = const [LanguageList, _$LanguageList];

  @override
  final String wireName = r'LanguageList';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    LanguageList object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'next_cursor';
    yield object.nextCursor == null ? null : serializers.serialize(
      object.nextCursor,
      specifiedType: const FullType.nullable(String),
    );
    yield r'has_more';
    yield serializers.serialize(
      object.hasMore,
      specifiedType: const FullType(bool),
    );
    if (object.totalCount != null) {
      yield r'total_count';
      yield serializers.serialize(
        object.totalCount,
        specifiedType: const FullType(int),
      );
    }
    yield r'items';
    yield serializers.serialize(
      object.items,
      specifiedType: const FullType(BuiltList, [FullType(LanguageItem)]),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    LanguageList object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required LanguageListBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'next_cursor':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.nextCursor = valueDes;
          break;
        case r'has_more':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.hasMore = valueDes;
          break;
        case r'total_count':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.totalCount = valueDes;
          break;
        case r'items':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(LanguageItem)]),
          ) as BuiltList<LanguageItem>;
          result.items.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  LanguageList deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = LanguageListBuilder();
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


