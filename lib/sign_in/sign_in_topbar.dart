import 'package:material_ui/material_ui.dart';

import '../app_shell/app_brand.dart';
import '../app_theme/color_tokens.dart';
import '../l10n/generated/app_texts.dart';
import '../shared_widgets/app_button.dart';
import '../shared_widgets/brand_logo.dart';
import '../shared_widgets/shape_drawing.dart';
import '../shared_widgets/window_layout.dart';

/// Logo in the centre, with a back button on the code step.
class SignInTopbar extends StatelessWidget {
  const SignInTopbar({this.onBack, super.key});

  static const double barHeight = 56;

  /// `null` hides the back button.
  final VoidCallback? onBack;

  @override
  Widget build(BuildContext context) {
    final colorTokens = ColorTokens.of(context);
    final topbarLabel = AppBrand.topbarLabel;
    return ColoredBox(
      color: colorTokens.topbarBackground,
      child: SafeArea(
        bottom: false,
        child: Center(
          heightFactor: 1,
          child: SizedBox(
            height: barHeight,
            // Keeps the back button next to the content in a wide window.
            width: isWideWindow(context) ? contentColumnWidth : double.infinity,
            child: Stack(
              alignment: Alignment.center,
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: _buttonSpace),
                  // On the smallest phones, logo and label do not fit next to the
                  // back button in full size.
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      spacing: 8,
                      children: [
                        Transform.translate(
                          offset: const Offset(0, 1),
                          child: const BrandLogo(),
                        ),
                        if (topbarLabel != null) _TopbarLabel(topbarLabel),
                      ],
                    ),
                  ),
                ),
                if (onBack != null)
                  Positioned(
                    left: _buttonMargin,
                    child: AppButton(
                      semanticLabel: AppTexts.of(context).backToPhone,
                      onPressed: onBack,
                      contentPadding: EdgeInsets.zero,
                      child: LineIconView(
                        LineIcon.backArrow,
                        iconSize: 24,
                        iconColor: colorTokens.primaryText,
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  static const double _buttonMargin = 8;
  static const double _buttonSpace = _buttonMargin + 44;
}

class _TopbarLabel extends StatelessWidget {
  const _TopbarLabel(this.labelText);

  final String labelText;

  @override
  Widget build(BuildContext context) {
    final colorTokens = ColorTokens.of(context);
    return Container(
      height: 24,
      padding: const EdgeInsets.symmetric(horizontal: 8),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: colorTokens.labelBackground,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        labelText,
        // Part of the logo, which does not grow with the text size either.
        textScaler: TextScaler.noScaling,
        style: TextStyle(
          fontSize: 14,
          height: 1,
          fontWeight: FontWeight.w600,
          color: colorTokens.labelText,
        ),
      ),
    );
  }
}
