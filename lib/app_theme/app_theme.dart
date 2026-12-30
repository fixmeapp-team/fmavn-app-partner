import 'package:material_ui/material_ui.dart';

import 'color_tokens.dart';
import 'font_loader.dart';

/// Turns the design's colours and fonts into a Material theme.
ThemeData buildAppTheme(ColorTokens colorTokens, Brightness themeBrightness) {
  return ThemeData(
    brightness: themeBrightness,
    fontFamily: 'Be Vietnam Pro',
    fontFamilyFallback: const [japaneseFontFamily],
    // Material spreads its letters; the design does not.
    textTheme: const TextTheme(
      bodyLarge: TextStyle(letterSpacing: 0),
      bodyMedium: TextStyle(letterSpacing: 0),
    ),
    scaffoldBackgroundColor: colorTokens.pageBackground,
    colorScheme:
        ColorScheme.fromSeed(
          seedColor: colorTokens.buttonBackground,
          brightness: themeBrightness,
        ).copyWith(
          primary: colorTokens.buttonBackground,
          onPrimary: colorTokens.buttonText,
          surface: colorTokens.pageBackground,
          onSurface: colorTokens.primaryText,
          error: colorTokens.errorText,
        ),
    textSelectionTheme: TextSelectionThemeData(
      cursorColor: colorTokens.focusBorder,
      selectionColor: colorTokens.focusBorder.withValues(alpha: 0.3),
      selectionHandleColor: colorTokens.focusBorder,
    ),
    extensions: [colorTokens],
  );
}
