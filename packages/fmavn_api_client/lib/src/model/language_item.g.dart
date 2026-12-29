// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'language_item.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$LanguageItem extends LanguageItem {
  @override
  final String code;
  @override
  final String name;
  @override
  final String englishName;
  @override
  final bool isDefault;

  factory _$LanguageItem([void Function(LanguageItemBuilder)? updates]) =>
      (LanguageItemBuilder()..update(updates))._build();

  _$LanguageItem._(
      {required this.code,
      required this.name,
      required this.englishName,
      required this.isDefault})
      : super._();
  @override
  LanguageItem rebuild(void Function(LanguageItemBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  LanguageItemBuilder toBuilder() => LanguageItemBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is LanguageItem &&
        code == other.code &&
        name == other.name &&
        englishName == other.englishName &&
        isDefault == other.isDefault;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, code.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, englishName.hashCode);
    _$hash = $jc(_$hash, isDefault.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'LanguageItem')
          ..add('code', code)
          ..add('name', name)
          ..add('englishName', englishName)
          ..add('isDefault', isDefault))
        .toString();
  }
}

class LanguageItemBuilder
    implements Builder<LanguageItem, LanguageItemBuilder> {
  _$LanguageItem? _$v;

  String? _code;
  String? get code => _$this._code;
  set code(String? code) => _$this._code = code;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  String? _englishName;
  String? get englishName => _$this._englishName;
  set englishName(String? englishName) => _$this._englishName = englishName;

  bool? _isDefault;
  bool? get isDefault => _$this._isDefault;
  set isDefault(bool? isDefault) => _$this._isDefault = isDefault;

  LanguageItemBuilder() {
    LanguageItem._defaults(this);
  }

  LanguageItemBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _code = $v.code;
      _name = $v.name;
      _englishName = $v.englishName;
      _isDefault = $v.isDefault;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(LanguageItem other) {
    _$v = other as _$LanguageItem;
  }

  @override
  void update(void Function(LanguageItemBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  LanguageItem build() => _build();

  _$LanguageItem _build() {
    final _$result = _$v ??
        _$LanguageItem._(
          code: BuiltValueNullFieldError.checkNotNull(
              code, r'LanguageItem', 'code'),
          name: BuiltValueNullFieldError.checkNotNull(
              name, r'LanguageItem', 'name'),
          englishName: BuiltValueNullFieldError.checkNotNull(
              englishName, r'LanguageItem', 'englishName'),
          isDefault: BuiltValueNullFieldError.checkNotNull(
              isDefault, r'LanguageItem', 'isDefault'),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
