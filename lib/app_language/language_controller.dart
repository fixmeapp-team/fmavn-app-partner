import 'dart:async';
import 'dart:ui';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../app_theme/font_loader.dart';
import 'language_option.dart';

/// Holds the language of the app and remembers the person's choice.
class LanguageController extends ChangeNotifier {
  LanguageController({
    required this._sharedPreferences,
    required Iterable<Locale> deviceLocales,
  }) : _currentLanguage =
           LanguageOption.findByCode(
             _sharedPreferences.getString(storageKey),
           ) ??
           LanguageOption.findForDevice(deviceLocales) {
    _prepareFont();
  }

  static const String storageKey = 'chosen_language';

  LanguageOption get currentLanguage => _currentLanguage;

  Future<void> chooseLanguage(LanguageOption chosenLanguage) async {
    if (chosenLanguage != _currentLanguage) {
      _currentLanguage = chosenLanguage;
      _prepareFont();
      notifyListeners();
    }
    await _sharedPreferences.setString(storageKey, chosenLanguage.languageCode);
  }

  final SharedPreferences _sharedPreferences;
  LanguageOption _currentLanguage;

  void _prepareFont() {
    if (!kIsWeb || _currentLanguage == LanguageOption.japanese) {
      unawaited(loadJapaneseFont());
    }
  }
}
