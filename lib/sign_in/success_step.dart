import 'package:material_ui/material_ui.dart';

import '../app_theme/color_tokens.dart';
import '../l10n/generated/app_texts.dart';
import '../shared_widgets/brand_logo.dart';
import '../shared_widgets/brand_paths.dart';
import '../shared_widgets/shape_drawing.dart';
import '../shared_widgets/window_layout.dart';
import 'sign_in_motion.dart';

/// Shown for a moment after signing in: the symbol closes with its bar.
class SuccessStep extends StatelessWidget {
  const SuccessStep({super.key});

  @override
  Widget build(BuildContext context) {
    final appTexts = AppTexts.of(context);
    final colorTokens = ColorTokens.of(context);
    const symbolBox = Rect.fromLTWH(-103, -21, 206, 168);
    return Center(
      child: SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(24, 0, 24, isWideWindow(context) ? 0 : 60),
        child: Semantics(
          liveRegion: true,
          child: Column(
            children: [
              SizedBox(
                width: symbolBox.width,
                height: symbolBox.height,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    TweenAnimationBuilder<double>(
                      tween: Tween(begin: 0, end: 1),
                      duration: readMotionDuration(
                        context,
                        const Duration(milliseconds: 500),
                      ),
                      curve: signInCurve,
                      builder: (_, barScale, symbolBar) =>
                          Transform.scale(scaleX: barScale, child: symbolBar),
                      child: CustomPaint(
                        painter: ShapePainter(
                          viewBox: symbolBox,
                          filledShapes: [
                            FilledShape(
                              symbolBasePath,
                              colorTokens.primaryText,
                            ),
                          ],
                        ),
                      ),
                    ),
                    CustomPaint(
                      painter: ShapePainter(
                        viewBox: symbolBox,
                        filledShapes: [
                          const FilledShape(symbolLeftPath, logoRed),
                          const FilledShape(symbolRightPath, logoTeal),
                          FilledShape(symbolPinPath, colorTokens.primaryText),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 36),
              Text(
                appTexts.signedInTitle,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 24,
                  height: 34 / 24,
                  fontWeight: FontWeight.w700,
                  letterSpacing: -0.48,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                appTexts.openingHome,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 15,
                  height: 23 / 15,
                  color: colorTokens.secondaryText,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
