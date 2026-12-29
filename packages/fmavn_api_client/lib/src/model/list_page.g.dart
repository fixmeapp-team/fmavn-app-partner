// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'list_page.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

abstract class ListPageBuilder {
  void replace(ListPage other);
  void update(void Function(ListPageBuilder) updates);
  String? get nextCursor;
  set nextCursor(String? nextCursor);

  bool? get hasMore;
  set hasMore(bool? hasMore);

  int? get totalCount;
  set totalCount(int? totalCount);
}

class _$$ListPage extends $ListPage {
  @override
  final String? nextCursor;
  @override
  final bool hasMore;
  @override
  final int? totalCount;

  factory _$$ListPage([void Function($ListPageBuilder)? updates]) =>
      ($ListPageBuilder()..update(updates))._build();

  _$$ListPage._({this.nextCursor, required this.hasMore, this.totalCount})
      : super._();
  @override
  $ListPage rebuild(void Function($ListPageBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  $ListPageBuilder toBuilder() => $ListPageBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is $ListPage &&
        nextCursor == other.nextCursor &&
        hasMore == other.hasMore &&
        totalCount == other.totalCount;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, nextCursor.hashCode);
    _$hash = $jc(_$hash, hasMore.hashCode);
    _$hash = $jc(_$hash, totalCount.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'$ListPage')
          ..add('nextCursor', nextCursor)
          ..add('hasMore', hasMore)
          ..add('totalCount', totalCount))
        .toString();
  }
}

class $ListPageBuilder
    implements Builder<$ListPage, $ListPageBuilder>, ListPageBuilder {
  _$$ListPage? _$v;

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

  $ListPageBuilder() {
    $ListPage._defaults(this);
  }

  $ListPageBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _nextCursor = $v.nextCursor;
      _hasMore = $v.hasMore;
      _totalCount = $v.totalCount;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(covariant $ListPage other) {
    _$v = other as _$$ListPage;
  }

  @override
  void update(void Function($ListPageBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  $ListPage build() => _build();

  _$$ListPage _build() {
    final _$result = _$v ??
        _$$ListPage._(
          nextCursor: nextCursor,
          hasMore: BuiltValueNullFieldError.checkNotNull(
              hasMore, r'$ListPage', 'hasMore'),
          totalCount: totalCount,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
