//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'list_page.g.dart';

/// Paging fields of every list response (`api-naming.md` section 8). A list response is `allOf` this schema plus an `items` array of the listed resource. 
///
/// Properties:
/// * [nextCursor] - Opaque cursor for the next page; `null` on the last page. Tied to the same `sort` and filters.
/// * [hasMore] - Whether another page exists.
/// * [totalCount] - Total number of matching items; only present when the request sets `include_total=true` on endpoints that offer it.
@BuiltValue(instantiable: false)
abstract class ListPage  {
  /// Opaque cursor for the next page; `null` on the last page. Tied to the same `sort` and filters.
  @BuiltValueField(wireName: r'next_cursor')
  String? get nextCursor;

  /// Whether another page exists.
  @BuiltValueField(wireName: r'has_more')
  bool get hasMore;

  /// Total number of matching items; only present when the request sets `include_total=true` on endpoints that offer it.
  @BuiltValueField(wireName: r'total_count')
  int? get totalCount;

  @BuiltValueSerializer(custom: true)
  static Serializer<ListPage> get serializer => _$ListPageSerializer();
}

class _$ListPageSerializer implements PrimitiveSerializer<ListPage> {
  @override
  final Iterable<Type> types = const [ListPage];

  @override
  final String wireName = r'ListPage';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ListPage object, {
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
  }

  @override
  Object serialize(
    Serializers serializers,
    ListPage object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  @override
  ListPage deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return serializers.deserialize(serialized, specifiedType: FullType($ListPage)) as $ListPage;
  }
}


/// a concrete implementation of [ListPage], since [ListPage] is not instantiable
@BuiltValue(instantiable: true)
abstract class $ListPage implements ListPage, Built<$ListPage, $ListPageBuilder> {
  $ListPage._();

  factory $ListPage([void Function($ListPageBuilder)? updates]) = _$$ListPage;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults($ListPageBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<$ListPage> get serializer => _$$ListPageSerializer();
}

class _$$ListPageSerializer implements PrimitiveSerializer<$ListPage> {
  @override
  final Iterable<Type> types = const [$ListPage, _$$ListPage];

  @override
  final String wireName = r'$ListPage';

  @override
  Object serialize(
    Serializers serializers,
    $ListPage object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return serializers.serialize(object, specifiedType: FullType(ListPage))!;
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ListPageBuilder result,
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
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  $ListPage deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = $ListPageBuilder();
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

