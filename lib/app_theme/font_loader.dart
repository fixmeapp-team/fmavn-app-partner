import 'package:flutter/services.dart';

const String japaneseFontFamily = 'Noto Sans JP';

const String _japaneseFontAsset = 'assets/fonts/NotoSansJP-Subset.ttf';

Future<void>? _japaneseFontLoad;

/// Loads the bundled Japanese font once. It is not in the `fonts` list of
/// `pubspec.yaml`, because a browser downloads every font listed there before
/// the first screen, and this one is about 2 MB.
Future<void> loadJapaneseFont() {
  return _japaneseFontLoad ??= _readJapaneseFont();
}

Future<void> _readJapaneseFont() {
  final fontLoader = FontLoader(japaneseFontFamily)
    ..addFont(rootBundle.load(_japaneseFontAsset));
  return fontLoader.load();
}
