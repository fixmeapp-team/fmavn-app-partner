import 'package:flutter/widgets.dart';

import '../app_theme/color_tokens.dart';
import '../shared_widgets/brand_paths.dart';
import '../shared_widgets/shape_drawing.dart';

/// The large roof behind the sign-in steps. Always the same size, so on every
/// screen its sides run out at the edges.
class RoofDrawing extends StatelessWidget {
  const RoofDrawing({super.key});

  static const Size drawingSize = Size(390, 390);

  @override
  Widget build(BuildContext context) {
    final colorTokens = ColorTokens.of(context);
    return CustomPaint(
      size: drawingSize,
      painter: ShapePainter(
        viewBox: const Rect.fromLTWH(-150, -25, 300, 300),
        filledShapes: [
          FilledShape(roofLeftPath, colorTokens.leftRoof),
          FilledShape(roofRightPath, colorTokens.rightRoof),
          FilledShape(symbolPinPath, colorTokens.primaryText),
        ],
      ),
    );
  }
}
