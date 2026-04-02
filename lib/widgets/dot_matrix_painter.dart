import 'package:flutter/material.dart';

class DotMatrixPainter extends CustomPainter {
  final Color dotColor;
  final double spacing;
  final double dotRadius;

  DotMatrixPainter({
    this.dotColor = const Color(0xFFFFFFFF),
    this.spacing = 6.0,
    this.dotRadius = 1.0,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = dotColor.withOpacity(0.06) // 6% opacity for subtlety
      ..style = PaintingStyle.fill;

    for (double y = 0; y < size.height; y += spacing) {
      for (double x = 0; x < size.width; x += spacing) {
        canvas.drawCircle(Offset(x, y), dotRadius, paint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
