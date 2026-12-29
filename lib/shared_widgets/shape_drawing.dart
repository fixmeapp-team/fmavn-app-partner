import 'package:flutter/widgets.dart';
import 'package:path_drawing/path_drawing.dart';

/// One filled shape of a drawing, from SVG path data.
class FilledShape {
  const FilledShape(
    this.pathData,
    this.fillColor, {
    this.shapeOffset = Offset.zero,
    this.shapeScale = 1,
  });

  final String pathData;
  final Color fillColor;

  /// Where the shape goes in the view box, and how large it is there.
  final Offset shapeOffset;
  final double shapeScale;
}

/// Paints shapes that share the coordinates of an SVG view box.
class ShapePainter extends CustomPainter {
  const ShapePainter({required this.viewBox, required this.filledShapes});

  final Rect viewBox;
  final List<FilledShape> filledShapes;

  @override
  void paint(Canvas canvas, Size size) {
    canvas
      ..scale(size.width / viewBox.width, size.height / viewBox.height)
      ..translate(-viewBox.left, -viewBox.top);
    for (final filledShape in filledShapes) {
      canvas
        ..save()
        ..translate(filledShape.shapeOffset.dx, filledShape.shapeOffset.dy)
        ..scale(filledShape.shapeScale)
        ..drawPath(
          _readPath(filledShape.pathData),
          Paint()..color = filledShape.fillColor,
        )
        ..restore();
    }
  }

  @override
  bool shouldRepaint(ShapePainter oldDelegate) =>
      oldDelegate.viewBox != viewBox ||
      oldDelegate.filledShapes.length != filledShapes.length ||
      [
        for (final (shapeIndex, filledShape) in filledShapes.indexed)
          filledShape.fillColor !=
                  oldDelegate.filledShapes[shapeIndex].fillColor ||
              filledShape.pathData !=
                  oldDelegate.filledShapes[shapeIndex].pathData,
      ].contains(true);
}

/// An icon of the design, drawn as a line.
enum LineIcon {
  backArrow('M15 5l-7 7 7 7', 24, 2.25),
  closeCross('M4 4l12 12M16 4L4 16', 20, 2),
  clearCross('M5 5l10 10M15 5L5 15', 20, 2),
  checkMark('M4 10.5l4 4 8-9', 20, 2.5),
  languageSign(
    'M5 8l6 6M4 14l6-6 2-3M2 5h12M7 2h1M22 22l-5-10-5 10M14 18h6',
    24,
    2,
  ),
  warningSign('M12 4l9 16H3zM12 10v4.5M12 17.3v.01', 24, 2);

  const LineIcon(this.pathData, this.viewSize, this.lineWidth);

  final String pathData;
  final double viewSize;
  final double lineWidth;
}

/// Shows a [LineIcon]. It is decoration: what it means is said by its button or
/// its text.
class LineIconView extends StatelessWidget {
  const LineIconView(
    this.lineIcon, {
    required this.iconSize,
    required this.iconColor,
    super.key,
  });

  final LineIcon lineIcon;
  final double iconSize;
  final Color iconColor;

  @override
  Widget build(BuildContext context) => CustomPaint(
    size: Size.square(iconSize),
    painter: _LineIconPainter(lineIcon, iconColor),
  );
}

class _LineIconPainter extends CustomPainter {
  const _LineIconPainter(this.lineIcon, this.iconColor);

  final LineIcon lineIcon;
  final Color iconColor;

  @override
  void paint(Canvas canvas, Size size) {
    canvas
      ..scale(size.width / lineIcon.viewSize)
      ..drawPath(
        _readPath(lineIcon.pathData),
        Paint()
          ..color = iconColor
          ..style = PaintingStyle.stroke
          ..strokeWidth = lineIcon.lineWidth
          ..strokeCap = StrokeCap.round
          ..strokeJoin = StrokeJoin.round,
      );
  }

  @override
  bool shouldRepaint(_LineIconPainter oldDelegate) =>
      oldDelegate.lineIcon != lineIcon || oldDelegate.iconColor != iconColor;
}

final Map<String, Path> _parsedPathMap = {};

/// Reads each path once. The holes in our shapes need the even-odd rule.
Path _readPath(String pathData) => _parsedPathMap.putIfAbsent(
  pathData,
  () => parseSvgPathData(pathData)..fillType = PathFillType.evenOdd,
);
