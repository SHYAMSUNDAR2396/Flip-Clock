import 'package:flutter/material.dart';

class Responsive {
  // Assuming 800 roughly matches standard desktop/web landscape heights.
  static const double baseHeight = 800.0;

  static double scale(BuildContext context, double value) {
    double height = MediaQuery.of(context).size.height;
    // Cap minimum scaling so it doesn't get unreadably small on tiny screens
    double scaleFactor = (height / baseHeight).clamp(0.5, 1.5);
    return value * scaleFactor;
  }
}

extension ResponsiveExtension on num {
  double s(BuildContext context) => Responsive.scale(context, toDouble());
}
