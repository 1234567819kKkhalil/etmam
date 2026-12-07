import 'dart:math' as math;

import 'package:flutter/material.dart';

/// إطار منقّط (مربعات رفع الملفات، الصورة الشخصية الفاضية).
class DashedBorder extends StatelessWidget {
  const DashedBorder({
    required this.child,
    required this.color,
    super.key,
    this.strokeWidth = 1.5,
    this.radius = 16,
    this.circle = false,
  });

  final Widget child;
  final Color color;
  final double strokeWidth;
  final double radius;
  final bool circle;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      foregroundPainter: _DashedPainter(color: color, strokeWidth: strokeWidth, radius: radius, circle: circle),
      child: child,
    );
  }
}

class _DashedPainter extends CustomPainter {
  _DashedPainter({required this.color, required this.strokeWidth, required this.radius, required this.circle});

  final Color color;
  final double strokeWidth;
  final double radius;
  final bool circle;

  static const double _dash = 5;
  static const double _gap = 4;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = (Offset.zero & size).deflate(strokeWidth / 2);
    final path = circle
        ? (Path()..addOval(rect))
        : (Path()..addRRect(RRect.fromRectAndRadius(rect, Radius.circular(radius))));
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth;
    for (final metric in path.computeMetrics()) {
      var distance = 0.0;
      while (distance < metric.length) {
        canvas.drawPath(metric.extractPath(distance, math.min(distance + _dash, metric.length)), paint);
        distance += _dash + _gap;
      }
    }
  }

  @override
  bool shouldRepaint(_DashedPainter oldDelegate) =>
      oldDelegate.color != color || oldDelegate.strokeWidth != strokeWidth || oldDelegate.circle != circle;
}
