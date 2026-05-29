import 'dart:math';
import 'package:flutter/material.dart';

/// Paints glowing rings around the wallet icon
class WalletGlowPainter extends CustomPainter {
  final double progress;
  final Color color;
  final double radius;

  WalletGlowPainter({
    required this.progress,
    required this.color,
    required this.radius,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);

    // Draw multiple glow rings
    for (int i = 0; i < 3; i++) {
      final ringPaint = Paint()
        ..color = color.withOpacity(0.5 - (i * 0.15))
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.0 + (i * 1.5)
        ..maskFilter = MaskFilter.blur(BlurStyle.normal, 4 + (i * 2));

      final ringRadius = radius * (0.8 + (i * 0.15)) * progress;

      // Draw dashed ring effect
      _drawDashedCircle(canvas, center, ringRadius, ringPaint, 12 + (i * 4));
    }
  }

  void _drawDashedCircle(
      Canvas canvas,
      Offset center,
      double radius,
      Paint paint,
      int dashCount,
      ) {
    final dashAngle = (2 * pi) / dashCount;
    final dashLength = dashAngle * 0.6;

    for (int i = 0; i < dashCount; i++) {
      final startAngle = i * dashAngle;
      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius),
        startAngle,
        dashLength,
        false,
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(WalletGlowPainter oldDelegate) {
    return oldDelegate.progress != progress ||
        oldDelegate.color != color ||
        oldDelegate.radius != radius;
  }
}