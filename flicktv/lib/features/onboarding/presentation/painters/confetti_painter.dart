import 'dart:math';
import 'package:flutter/material.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/theme/app_colors.dart';

/// Custom painter for confetti particle effect
class ConfettiPainter extends CustomPainter {
  final double progress;
  final Offset center;
  final Random random;
  final List<ConfettiParticle> particles;

  ConfettiPainter({
    required this.progress,
    required this.center,
    Random? random,
  })  : random = random ?? Random(42),
        particles = [] {
    _generateParticles();
  }

  void _generateParticles() {
    if (particles.isNotEmpty) return;

    for (int i = 0; i < AppConstants.confettiParticles; i++) {
      final angle = (2 * pi * i) / AppConstants.confettiParticles;
      final distance = AppConstants.confettiMinDistance +
          random.nextDouble() *
              (AppConstants.confettiMaxDistance - AppConstants.confettiMinDistance);

      particles.add(ConfettiParticle(
        angle: angle,
        distance: distance,
        size: AppConstants.confettiMinSize +
            random.nextDouble() *
                (AppConstants.confettiMaxSize - AppConstants.confettiMinSize),
        color: AppColors.confettiColors[i % AppColors.confettiColors.length],
        shape: ConfettiShape.values[random.nextInt(ConfettiShape.values.length)],
        rotation: random.nextDouble() * 2 * pi,
        rotationSpeed: (random.nextDouble() - 0.5) * 4,
      ));
    }
  }

  @override
  void paint(Canvas canvas, Size size) {
    for (final particle in particles) {
      _drawParticle(canvas, particle);
    }
  }

  void _drawParticle(Canvas canvas, ConfettiParticle particle) {
    final currentDistance = particle.distance * progress;
    final x = center.dx + cos(particle.angle) * currentDistance;
    final y = center.dy + sin(particle.angle) * currentDistance;

    final opacity = (1.0 - progress * 0.3).clamp(0.3, 1.0);
    final currentRotation = particle.rotation + particle.rotationSpeed * progress;

    canvas.save();
    canvas.translate(x, y);
    canvas.rotate(currentRotation);

    final paint = Paint()
      ..color = particle.color.withOpacity(opacity)
      ..style = PaintingStyle.fill;

    switch (particle.shape) {
      case ConfettiShape.circle:
        canvas.drawCircle(Offset.zero, particle.size / 2, paint);
        break;
      case ConfettiShape.rectangle:
        canvas.drawRect(
          Rect.fromCenter(
            center: Offset.zero,
            width: particle.size,
            height: particle.size * 0.6,
          ),
          paint,
        );
        break;
      case ConfettiShape.triangle:
        final path = Path()
          ..moveTo(0, -particle.size / 2)
          ..lineTo(particle.size / 2, particle.size / 2)
          ..lineTo(-particle.size / 2, particle.size / 2)
          ..close();
        canvas.drawPath(path, paint);
        break;
      case ConfettiShape.star:
        _drawStar(canvas, particle.size, paint);
        break;
    }

    canvas.restore();
  }

  void _drawStar(Canvas canvas, double size, Paint paint) {
    final path = Path();
    final outerRadius = size / 2;
    final innerRadius = size / 4;
    const points = 5;

    for (int i = 0; i < points * 2; i++) {
      final radius = i.isEven ? outerRadius : innerRadius;
      final angle = (i * pi) / points - pi / 2;

      if (i == 0) {
        path.moveTo(cos(angle) * radius, sin(angle) * radius);
      } else {
        path.lineTo(cos(angle) * radius, sin(angle) * radius);
      }
    }
    path.close();
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(ConfettiPainter oldDelegate) {
    return oldDelegate.progress != progress || oldDelegate.center != center;
  }
}

class ConfettiParticle {
  final double angle;
  final double distance;
  final double size;
  final Color color;
  final ConfettiShape shape;
  final double rotation;
  final double rotationSpeed;

  ConfettiParticle({
    required this.angle,
    required this.distance,
    required this.size,
    required this.color,
    required this.shape,
    required this.rotation,
    required this.rotationSpeed,
  });
}

enum ConfettiShape {
  circle,
  rectangle,
  triangle,
  star,
}