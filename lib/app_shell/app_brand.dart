import 'package:flutter/painting.dart';
import 'package:fmavn_api_client/fmavn_api_client.dart';

import '../app_theme/color_tokens.dart';

/// Everything that makes this app FixMeApp - Partners and not FixMeApp, apart
/// from its texts in `lib/l10n`. The rest of `lib/` is the same in both apps
/// (fmavn-contracts ADR 0013), so a difference between them belongs here.
abstract final class AppBrand {
  /// Sent as `app` when signing in; it decides which role the account gets.
  static const ClientApp clientApp = ClientApp.partner;

  /// Shown next to the logo; a brand name, so it is never translated.
  static String? get topbarLabel => 'Partners';

  /// Errors need a sign when their colour alone does not stand out.
  static bool get showsErrorSign => true;

  static const ColorTokens lightColors = ColorTokens(
    pageBackground: Color(0xFFFFFFFF),
    primaryText: Color(0xFF0E1330),
    secondaryText: Color(0xFF535A78),
    topbarBackground: Color(0xFFFDECEC),
    buttonBackground: Color(0xFFC8161D),
    buttonText: Color(0xFFFFFFFF),
    linkText: Color(0xFFC8161D),
    errorText: Color(0xFF8A4B00),
    fieldBackground: Color(0xFFFFFFFF),
    fieldBorder: Color(0xFF7F87A5),
    focusBorder: Color(0xFFC8161D),
    focusRing: Color(0xFFD9444A),
    selectedRow: Color(0xFFFDECEC),
    sheetScrim: Color(0x800E1330),
    leftRoof: Color(0xFFF2272C),
    rightRoof: Color(0xFFCDE8E8),
    labelBackground: Color(0xFFC8161D),
    labelText: Color(0xFFFFFFFF),
  );

  static const ColorTokens darkColors = ColorTokens(
    pageBackground: Color(0xFF1D2338),
    primaryText: Color(0xFFCDD3E2),
    secondaryText: Color(0xFFA0A8C0),
    topbarBackground: Color(0xFF35293D),
    buttonBackground: Color(0xFF943C43),
    buttonText: Color(0xFFF4E4E5),
    linkText: Color(0xFFEFA3A4),
    errorText: Color(0xFFE5B878),
    fieldBackground: Color(0xFF262D45),
    fieldBorder: Color(0xFF76809F),
    focusBorder: Color(0xFFEFA3A4),
    focusRing: Color(0xFFD9444A),
    selectedRow: Color(0xFF3A2C40),
    sheetScrim: Color(0x8C080B18),
    leftRoof: Color(0xFFB8474B),
    rightRoof: Color(0xFF2A4456),
    labelBackground: Color(0xFF77323A),
    labelText: Color(0xFFF0DEDF),
  );
}
