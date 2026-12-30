import 'package:flutter/widgets.dart';

/// Width of the design. In wide windows, all content sits in a centered column
/// of this width.
const double contentColumnWidth = 390;

/// From here on a window is wide; below it looks like a phone.
const double wideWindowWidth = 600;

bool isWideWindow(BuildContext context) =>
    MediaQuery.widthOf(context) >= wideWindowWidth;
