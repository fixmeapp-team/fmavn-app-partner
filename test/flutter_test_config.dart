import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fmavn_app_partner/app_theme/font_loader.dart';

/// Runs before every test file. Loads the real fonts, so that text has its real
/// size and no font arrives in the middle of a test.
Future<void> testExecutable(FutureOr<void> Function() testMain) async {
  TestWidgetsFlutterBinding.ensureInitialized();
  final fontLoader = FontLoader('Be Vietnam Pro');
  for (final fontWeight in ['Regular', 'Medium', 'SemiBold', 'Bold']) {
    fontLoader.addFont(
      rootBundle.load('assets/fonts/BeVietnamPro-$fontWeight.ttf'),
    );
  }
  await fontLoader.load();
  await loadJapaneseFont();
  await testMain();
}
