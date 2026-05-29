import 'dart:math';
import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';

/// Creates elegant particle trails around the wallet
class ParticleTrailPainter extends CustomPainter {
  final double progress;
  final Color color;
  final Offset center;
  final Random random = Random(42);
  late final List<TrailParticle> particles;

  ParticleTrailPainter({
    required this.progress,
    required this.color,
    required this.center,
  }) {
    _generateParticles();
  }

  void _generateParticles() {
    particles = List.generate(20, (index) {
      final angle = (2 * pi * index) / 20;
      return TrailParticle(
        angle: angle,
        startDistance: 30 + random.nextDouble() * 20,
        endDistance: 80 + random.nextDouble() * 40,
        size: 1.5 + random.nextDouble() * 2.5,
        delay: random.nextDouble() * 0.3,
      );
    });
  }

  @override
  void paint(Canvas canvas, Size size) {
    for (final particle in particles) {
      final particleProgress = ((progress - particle.delay) / (1 - particle.delay))
          .clamp(0.0, 1.0);

      if (particleProgress <= 0) continue;

      final distance = particle.startDistance +
          (particle.endDistance - particle.startDistance) * particleProgress;

      final x = center.dx + cos(particle.angle) * distance;
      final y = center.dy + sin(particle.angle) * distance;

      final opacity = (1.0 - particleProgress) * 0.8;
      final currentSize = particle.size * (1.0 - particleProgress * 0.5);

      final paint = Paint()
        ..color = color.withOpacity(opacity)
        ..style = PaintingStyle.fill
        ..maskFilter = MaskFilter.blur(BlurStyle.normal, currentSize);

      canvas.drawCircle(Offset(x, y), currentSize, paint);
    }
  }

  @override
  bool shouldRepaint(ParticleTrailPainter oldDelegate) {
    return oldDelegate.progress != progress;
  }
}

class TrailParticle {
  final double angle;
  final double startDistance;
  final double endDistance;
  final double size;
  final double delay;

  TrailParticle({
    required this.angle,
    required this.startDistance,
    required this.endDistance,
    required this.size,
    required this.delay,
  });
}