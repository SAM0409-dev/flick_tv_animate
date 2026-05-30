import 'dart:math';
import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';

/// Draws 3 dashed concentric glow rings around the wallet icon.
/// [pulseValue] is a looping 0 → 1 value that breathes the opacity.
class WalletGlowPainter extends CustomPainter {
  final double pulseValue;

  const WalletGlowPainter({required this.pulseValue});

  // ── Ring configuration ───────────────────────────────────────────────────
  static const _rings = [
    _Ring(radius: 68.0, baseOpacity: 0.40, dashCount: 12, strokeWidth: 1.8),
    _Ring(radius: 86.0, baseOpacity: 0.22, dashCount: 16, strokeWidth: 1.2),
    _Ring(radius: 106.0, baseOpacity: 0.10, dashCount: 20, strokeWidth: 0.9),
  ];

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2.0, size.height / 2.0);

    for (int i = 0; i < _rings.length; i++) {
      final ring = _rings[i];
      // Stagger the pulse phase per ring for a ripple feel
      final phase   = (pulseValue + i * 0.22) % 1.0;
      final opacity = ring.baseOpacity * (0.45 + 0.55 * sin(phase * 2 * pi));

      _drawDashedRing(
        canvas: canvas,
        center: center,
        radius: ring.radius,
        dashCount: ring.dashCount,
        strokeWidth: ring.strokeWidth,
        color: AppColors.primary.withOpacity(opacity),
      );
    }
  }

  void _drawDashedRing({
    required Canvas canvas,
    required Offset center,
    required double radius,
    required int dashCount,
    required double strokeWidth,
    required Color color,
  }) {
    final paint = Paint()
      ..color      = color
      ..strokeWidth = strokeWidth
      ..style      = PaintingStyle.stroke
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 4.0);

    final angleStep = (2.0 * pi) / dashCount;
    final dashSweep = angleStep * 0.55;

    for (int i = 0; i < dashCount; i++) {
      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius),
        i * angleStep,
        dashSweep,
        false,
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(WalletGlowPainter old) => old.pulseValue != pulseValue;
}

class _Ring {
  final double radius;
  final double baseOpacity;
  final int    dashCount;
  final double strokeWidth;
  const _Ring({
    required this.radius,
    required this.baseOpacity,
    required this.dashCount,
    required this.strokeWidth,
  });
}
