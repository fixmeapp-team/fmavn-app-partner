import 'package:material_ui/material_ui.dart';

import '../app_theme/color_tokens.dart';
import '../app_theme/font_loader.dart';

/// The one button of the design. Everything that can be pressed uses it, so
/// size, focus ring and screen reader behaviour are the same everywhere.
class AppButton extends StatelessWidget {
  const AppButton({
    required this.onPressed,
    required this.child,
    this.backgroundColor,
    this.foregroundColor,
    this.minimumHeight = 44,
    this.minimumWidth = 44,
    this.contentPadding = const EdgeInsets.symmetric(horizontal: 14),
    this.cornerRadius = 12,
    this.textStyle,
    this.focusNode,
    this.semanticLabel,
    super.key,
  });

  /// `null` shows the button without letting anyone press it.
  final VoidCallback? onPressed;
  final Widget child;
  final Color? backgroundColor;
  final Color? foregroundColor;
  final double minimumHeight;
  final double minimumWidth;
  final EdgeInsets contentPadding;
  final double cornerRadius;
  final TextStyle? textStyle;
  final FocusNode? focusNode;

  /// Needed when [child] is only an icon.
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final colorTokens = ColorTokens.of(context);
    final textColor = foregroundColor ?? colorTokens.primaryText;
    return TextButton(
      onPressed: onPressed,
      focusNode: focusNode,
      style:
          TextButton.styleFrom(
            backgroundColor: backgroundColor,
            disabledBackgroundColor: backgroundColor,
            foregroundColor: textColor,
            disabledForegroundColor: textColor,
            minimumSize: Size(minimumWidth, minimumHeight),
            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            visualDensity: VisualDensity.standard,
            padding: contentPadding,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(cornerRadius),
            ),
            textStyle: const TextStyle(
              fontFamily: 'Be Vietnam Pro',
              fontFamilyFallback: [japaneseFontFamily],
              letterSpacing: 0,
            ).merge(textStyle),
          ).copyWith(
            side: WidgetStateProperty.resolveWith(
              (widgetStates) => widgetStates.contains(WidgetState.focused)
                  ? BorderSide(
                      color: colorTokens.focusRing,
                      width: _ringWidth,
                      strokeAlign: _ringAlignment,
                    )
                  : BorderSide.none,
            ),
          ),
      child: Semantics(label: semanticLabel, child: child),
    );
  }

  static const double _ringWidth = 3;

  /// Leaves 2 pixels between the button and its ring. The centre of the line is
  /// `strokeAlign * width / 2` outside the edge.
  static const double _ringAlignment = (2 + _ringWidth / 2) * 2 / _ringWidth;
}
