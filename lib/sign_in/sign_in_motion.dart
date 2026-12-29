import 'package:flutter/widgets.dart';

const Curve signInCurve = Cubic(0.2, 0.8, 0.2, 1);

/// No movement when the device asks for reduced motion.
Duration readMotionDuration(BuildContext context, Duration fullDuration) =>
    MediaQuery.disableAnimationsOf(context) ? Duration.zero : fullDuration;
