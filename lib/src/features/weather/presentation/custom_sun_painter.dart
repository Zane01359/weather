import 'package:flutter/material.dart';
import 'dart:math' as math;

/// Custom painter to draw a realistic sun with rays
class SunPainter extends CustomPainter {
  final double sunSize;
  
  SunPainter({this.sunSize = 100});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    
    // Draw sun rays
    _drawSunRays(canvas, center);
    
    // Draw main sun body with gradient
    _drawSunBody(canvas, center);
    
    // Draw sun shine effect
    _drawSunShine(canvas, center);
  }

  void _drawSunRays(Canvas canvas, Offset center) {
    final rayPaint = Paint()
      ..color = Colors.yellow.shade700
      ..strokeWidth = sunSize * 0.08
      ..strokeCap = StrokeCap.round;

    const rayCount = 8;
    final rayLength = sunSize * 0.35;
    final rayStart = sunSize * 0.25;

    for (int i = 0; i < rayCount; i++) {
      final angle = (i * 360 / rayCount) * math.pi / 180;
      final startX = center.dx + rayStart * math.cos(angle);
      final startY = center.dy + rayStart * math.sin(angle);
      final endX = center.dx + (rayStart + rayLength) * math.cos(angle);
      final endY = center.dy + (rayStart + rayLength) * math.sin(angle);

      canvas.drawLine(
        Offset(startX, startY),
        Offset(endX, endY),
        rayPaint,
      );
    }
  }

  void _drawSunBody(Canvas canvas, Offset center) {
    // Create gradient for realistic sun
    final gradient = RadialGradient(
      colors: [
        Colors.yellow.shade200,
        Colors.yellow.shade400,
        Colors.yellow.shade700,
      ],
      stops: const [0.3, 0.6, 1.0],
    );

    final sunPaint = Paint()
      ..shader = gradient.createShader(
        Rect.fromCircle(center: center, radius: sunSize * 0.2),
      );

    canvas.drawCircle(center, sunSize * 0.2, sunPaint);
  }

  void _drawSunShine(Canvas canvas, Offset center) {
    final shinePaint = Paint()
      ..color = Colors.yellow.shade300.withOpacity(0.6)
      ..maskFilter = const MaskFilter.blur(BlurStyle.outer, 8);

    canvas.drawCircle(center, sunSize * 0.22, shinePaint);
  }

  @override
  bool shouldRepaint(SunPainter oldDelegate) {
    return oldDelegate.sunSize != sunSize;
  }
}
