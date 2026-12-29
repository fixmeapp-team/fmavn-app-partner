// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'language_list.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$LanguageList extends LanguageList {
  @override
  final BuiltList<LanguageItem> items;
  @override
  final String? nextCursor;
  @override
  final bool hasMore;
  @override
  final int? totalCount;

  factory _$LanguageList([void Function(LanguageListBuilder)? updates]) =>
      (LanguageListBuilder()..update(updates))._build();

  _$LanguageList._(
      {required this.items,
      this.nextCursor,
      required this.hasMore,
      this.totalCount})
      : super._();
  @override
  LanguageList rebuild(void Function(LanguageListBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  LanguageListBuilder toBuilder() => LanguageListBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is LanguageList &&
        items == other.items &&
        nextCursor == other.nextCursor &&
        hasMore == other.hasMore &&
        totalCount == other.totalCount;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, items.hashCode);
    _$hash = $jc(_$hash, nextCursor.hashCode);
    _$hash = $jc(_$hash, hasMore.hashCode);
    _$hash = $jc(_$hash, totalCount.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'LanguageList')
          ..add('items', items)
          ..add('nextCursor', nextCursor)
          ..add('hasMore', hasMore)
          ..add('totalCount', totalCount))
        .toString();
  }
}

class LanguageListBuilder
    implements Builder<LanguageList, LanguageListBuilder>, ListPageBuilder {
  _$LanguageList? _$v;

  ListBuilder<LanguageItem>? _items;
  ListBuilder<LanguageItem> get items =>
      _$this._items ??= ListBuilder<LanguageItem>();
  set items(covariant ListBuilder<LanguageItem>? items) =>
      _$this._items = items;

  String? _nextCursor;
  String? get nextCursor => _$this._nextCursor;
  set nextCursor(covariant String? nextCursor) =>
      _$this._nextCursor = nextCursor;

  bool? _hasMore;
  bool? get hasMore => _$this._hasMore;
  set hasMore(covariant bool? hasMore) => _$this._hasMore = hasMore;

  int? _totalCount;
  int? get totalCount => _$this._totalCount;
  set totalCount(covariant int? totalCount) => _$this._totalCount = totalCount;

  LanguageListBuilder() {
    LanguageList._defaults(this);
  }

  LanguageListBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _items = $v.items.toBuilder();
      _nextCursor = $v.nextCursor;
      _hasMore = $v.hasMore;
      _totalCount = $v.totalCount;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(covariant LanguageList other) {
    _$v = other as _$LanguageList;
  }

  @override
  void update(void Function(LanguageListBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  LanguageList build() => _build();

  _$LanguageList _build() {
    _$LanguageList _$result;
    try {
      _$result = _$v ??
          _$LanguageList._(
            items: items.build(),
            nextCursor: nextCursor,
            hasMore: BuiltValueNullFieldError.checkNotNull(
                hasMore, r'LanguageList', 'hasMore'),
            totalCount: totalCount,
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'items';
        items.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'LanguageList', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
