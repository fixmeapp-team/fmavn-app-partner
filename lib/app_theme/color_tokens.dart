import 'package:material_ui/material_ui.dart';

/// Named colours of the 2027 design. Widgets read them with [ColorTokens.of]
/// and never write a colour themselves.
class ColorTokens extends ThemeExtension<ColorTokens> {
  const ColorTokens({
    required this.pageBackground,
    required this.primaryText,
    required this.secondaryText,
    required this.topbarBackground,
    required this.buttonBackground,
    required this.buttonText,
    required this.linkText,
    required this.errorText,
    required this.fieldBackground,
    required this.fieldBorder,
    required this.focusBorder,
    required this.focusRing,
    required this.selectedRow,
    required this.sheetScrim,
    required this.leftRoof,
    required this.rightRoof,
    required this.labelBackground,
    required this.labelText,
  });

  final Color pageBackground;
  final Color primaryText;
  final Color secondaryText;
  final Color topbarBackground;
  final Color buttonBackground;
  final Color buttonText;
  final Color linkText;
  final Color errorText;
  final Color fieldBackground;
  final Color fieldBorder;

  /// Border of the field that is being typed in.
  final Color focusBorder;

  /// Ring around the control that has the keyboard focus.
  final Color focusRing;
  final Color selectedRow;
  final Color sheetScrim;

  /// The two sides of the roof drawing behind the sign-in screens.
  final Color leftRoof;
  final Color rightRoof;

  /// The label next to the logo, in the app that has one.
  final Color labelBackground;
  final Color labelText;

  static ColorTokens of(BuildContext context) =>
      Theme.of(context).extension<ColorTokens>()!;

  /// Themes replace the whole set; nothing changes a single colour.
  @override
  ColorTokens copyWith() => this;

  @override
  ColorTokens lerp(ColorTokens? other, double t) {
    if (other == null) return this;
    Color mixColors(Color startColor, Color endColor) =>
        Color.lerp(startColor, endColor, t)!;
    return ColorTokens(
      pageBackground: mixColors(pageBackground, other.pageBackground),
      primaryText: mixColors(primaryText, other.primaryText),
      secondaryText: mixColors(secondaryText, other.secondaryText),
      topbarBackground: mixColors(topbarBackground, other.topbarBackground),
      buttonBackground: mixColors(buttonBackground, other.buttonBackground),
      buttonText: mixColors(buttonText, other.buttonText),
      linkText: mixColors(linkText, other.linkText),
      errorText: mixColors(errorText, other.errorText),
      fieldBackground: mixColors(fieldBackground, other.fieldBackground),
      fieldBorder: mixColors(fieldBorder, other.fieldBorder),
      focusBorder: mixColors(focusBorder, other.focusBorder),
      focusRing: mixColors(focusRing, other.focusRing),
      selectedRow: mixColors(selectedRow, other.selectedRow),
      sheetScrim: mixColors(sheetScrim, other.sheetScrim),
      leftRoof: mixColors(leftRoof, other.leftRoof),
      rightRoof: mixColors(rightRoof, other.rightRoof),
      labelBackground: mixColors(labelBackground, other.labelBackground),
      labelText: mixColors(labelText, other.labelText),
    );
  }
}
