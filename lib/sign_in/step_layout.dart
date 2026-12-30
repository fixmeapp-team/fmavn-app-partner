import 'dart:math';

import 'package:material_ui/material_ui.dart';

import 'roof_drawing.dart';
import 'sign_in_motion.dart';

/// Places a step under the roof. When the on-screen keyboard opens, everything
/// moves up, so that the field and the button stay visible.
class StepLayout extends StatelessWidget {
  const StepLayout({
    required this.contentTop,
    required this.isKeyboardOpen,
    required this.stepContent,
    this.bottomContent,
    super.key,
  });

  /// Space between the topbar and the title while the keyboard is closed.
  final double contentTop;
  final bool isKeyboardOpen;
  final Widget stepContent;

  /// Sits at the bottom of the screen, or below the content when that is long.
  final Widget? bottomContent;

  @override
  Widget build(BuildContext context) {
    final contentShift = isKeyboardOpen ? -_keyboardShift : 0.0;
    final motionDuration = readMotionDuration(
      context,
      const Duration(milliseconds: 420),
    );
    return ClipRect(
      child: LayoutBuilder(
        builder: (context, visibleArea) => SingleChildScrollView(
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: visibleArea.maxHeight),
            child: Stack(
              fit: StackFit.passthrough,
              clipBehavior: Clip.none,
              children: [
                AnimatedPositioned(
                  duration: motionDuration,
                  curve: signInCurve,
                  top: _roofTop + contentShift,
                  left:
                      (visibleArea.maxWidth - RoofDrawing.drawingSize.width) /
                      2,
                  child: const RoofDrawing(),
                ),
                Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    AnimatedPadding(
                      duration: motionDuration,
                      curve: signInCurve,
                      padding: EdgeInsets.only(
                        top: contentTop + contentShift,
                        left: _sidePadding,
                        right: _sidePadding,
                        bottom: 8,
                      ),
                      child: stepContent,
                    ),
                    if (bottomContent case final bottomContent?)
                      Padding(
                        padding: EdgeInsets.fromLTRB(
                          _sidePadding,
                          0,
                          _sidePadding,
                          max(24, MediaQuery.paddingOf(context).bottom),
                        ),
                        child: bottomContent,
                      ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  static const double _keyboardShift = 208;
  static const double _roofTop = 13;
  static const double _sidePadding = 24;
}
