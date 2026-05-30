import 'dart:math';
import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';

/// Paints 20 particles that orbit the wallet icon, creating a trail effect.
/// [trailProgress] loops 0 → 1 continuously.
class ParticleTrailPainter extends CustomPainter {
  final double trailProgress;

  const ParticleTrailPainter({required this.trailProgress});

  static const int _count = 20;

  // Fixed per-particle data (index-based, no Random needed)
  static const List<double> _orbitRadii = [
    54, 58, 56, 60, 55, 59, 57, 62, 53, 61,
    58, 56, 54, 60, 57, 55, 63, 52, 59, 56,
  ];
  static const List<double> _particleSizes = [
    2.0, 1.5, 2.5, 1.8, 2.2, 1.6, 2.8, 1.4, 2.0, 1.9,
    2.3, 1.7, 2.1, 2.6, 1.5, 2.4, 1.8, 2.0, 2.2, 1.6,
  ];

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2.0, size.height / 2.0);

    for (int i = 0; i < _count; i++) {
      // Each particle is offset along the orbit so they form a trail
      final phase  = (trailProgress + i / _count) % 1.0;
      final angle  = (i / _count) * 2 * pi + trailProgress * 2 * pi;
      final orbit  = _orbitRadii[i];
      final pSize  = _particleSizes[i];

      final x = center.dx + cos(angle) * orbit;
      final y = center.dy + sin(angle) * orbit;

      // Tail fades toward the "back" of the orbit
      final opacity = ((1.0 - phase) * 0.75).clamp(0.0, 1.0);

      final paint = Paint()
        ..color      = AppColors.primary.withOpacity(opacity)
        ..style      = PaintingStyle.fill
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 2.5);

      canvas.drawCircle(Offset(x, y), pSize / 2.0, paint);
    }
  }

  @override
  bool shouldRepaint(ParticleTrailPainter old) =>
      old.trailProgress != trailProgress;
}
