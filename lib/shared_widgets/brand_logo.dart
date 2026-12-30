import 'package:flutter/widgets.dart';

import '../app_theme/color_tokens.dart';
import 'brand_paths.dart';
import 'shape_drawing.dart';

/// Red and teal of the logo. They stay the same in light and dark.
const Color logoRed = Color(0xFFF2272C);
const Color logoTeal = Color(0xFF0FA3A3);

class BrandLogo extends StatelessWidget {
  const BrandLogo({super.key});

  @override
  Widget build(BuildContext context) {
    final inkColor = ColorTokens.of(context).primaryText;
    FilledShape placeSymbol(String pathData, Color fillColor) => FilledShape(
      pathData,
      fillColor,
      shapeOffset: const Offset(790.11, 42.95),
      shapeScale: 1.126,
    );
    return Semantics(
      label: 'FixMeApp',
      image: true,
      child: CustomPaint(
        size: const Size(144, 28),
        painter: ShapePainter(
          viewBox: const Rect.fromLTWH(-2, 21.8, 1199.32, 232.77),
          filledShapes: [
            const FilledShape(logoFixPath, logoRed),
            const FilledShape(logoMePath, logoTeal),
            placeSymbol(logoBasePath, inkColor),
            placeSymbol(logoLeftPath, logoRed),
            placeSymbol(logoRightPath, logoTeal),
            placeSymbol(logoPinPath, inkColor),
            FilledShape(logoEndPath, inkColor),
          ],
        ),
      ),
    );
  }
}
