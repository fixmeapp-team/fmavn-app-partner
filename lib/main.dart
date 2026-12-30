import 'dart:ui';

import 'package:flutter/widgets.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app_language/language_controller.dart';
import 'app_shell/root_app.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final languageController = LanguageController(
    sharedPreferences: await SharedPreferences.getInstance(),
    deviceLocales: PlatformDispatcher.instance.locales,
  );
  runApp(RootApp(languageController: languageController));
}
