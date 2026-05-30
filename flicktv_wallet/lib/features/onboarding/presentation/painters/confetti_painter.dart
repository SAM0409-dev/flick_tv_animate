import 'dart:math';
import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/constants/app_constants.dart';

// ---------------------------------------------------------------------------
// Particle shape enum
// ---------------------------------------------------------------------------
enum _Shape { circle, rectangle, triangle, star }

// ---------------------------------------------------------------------------
// Immutable particle data — built once from a fixed seed
// ---------------------------------------------------------------------------
class _Particle {
  final double angle;
  final double distance;
  final double size;
  final double rotation;
  final double rotationSpeed;
  final Color color;
  final _Shape shape;

  const _Particle({
    required this.angle,
    required this.distance,
    required this.size,
    required this.rotation,
    required this.rotationSpeed,
    required this.color,
    required this.shape,
  });
}

// ---------------------------------------------------------------------------
// ConfettiPainter
// ---------------------------------------------------------------------------
class ConfettiPainter extends CustomPainter {
  final double progress; // 0.0 → 1.0

  // Particles are built from a fixed seed so they are identical every frame.
  static final List<_Particle> _particles = _buildParticles();

  const ConfettiPainter({required this.progress});

  // ── Particle generation ─────────────────────────────────────────────────
  static List<_Particle> _buildParticles() {
    final rng    = Random(AppConstants.confettiRandomSeed);
    final shapes = _Shape.values;
    final colors = AppColors.confettiColors;
    final count  = AppConstants.confettiParticleCount;

    return List.generate(count, (i) {
      return _Particle(
        angle: rng.nextDouble() * 2 * pi,
        distance: 55.0 + rng.nextDouble() * AppConstants.confettiSpreadRadius,
        size: AppConstants.confettiMinSize +
            rng.nextDouble() *
                (AppConstants.confettiMaxSize - AppConstants.confettiMinSize),
        rotation: rng.nextDouble() * 2 * pi,
        rotationSpeed: (rng.nextDouble() - 0.5) * 6 * pi,
        color: colors[i % colors.length],
        shape: shapes[i % shapes.length],
      );
    });
  }

  // ── paint ────────────────────────────────────────────────────────────────
  @override
  void paint(Canvas canvas, Size size) {
    if (progress <= 0.0) return;

    final center = Offset(size.width / 2.0, size.height / 2.0);

    for (final p in _particles) {
      // Ease out the travel distance
      final dist = p.distance * Curves.easeOut.transform(progress);
      final x = center.dx + cos(p.angle) * dist;
      final y = center.dy + sin(p.angle) * dist;

      // Opacity: ramp up for first 40%, hold, then fade out
      final opacity = progress < 0.4
          ? (progress / 0.4).clamp(0.0, 1.0)
          : progress < 0.75
              ? 1.0
              : (1.0 - (progress - 0.75) / 0.25).clamp(0.0, 1.0);

      final paint = Paint()
        ..color  = p.color.withOpacity(opacity * 0.9)
        ..style  = PaintingStyle.fill;

      final rot = p.rotation + p.rotationSpeed * progress;

      canvas.save();
      canvas.translate(x, y);
      canvas.rotate(rot);
      _drawShape(canvas, paint, p.shape, p.size);
      canvas.restore();
    }
  }

  // ── shape helpers ────────────────────────────────────────────────────────
  void _drawShape(Canvas canvas, Paint paint, _Shape shape, double sz) {
    switch (shape) {
      case _Shape.circle:
        canvas.drawCircle(Offset.zero, sz / 2.0, paint);

      case _Shape.rectangle:
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromCenter(
                center: Offset.zero, width: sz * 1.6, height: sz * 0.7),
            const Radius.circular(2),
          ),
          paint,
        );

      case _Shape.triangle:
        final path = Path()
          ..moveTo(0, -sz / 2.0)
          ..lineTo(sz / 2.0, sz / 2.0)
          ..lineTo(-sz / 2.0, sz / 2.0)
          ..close();
        canvas.drawPath(path, paint);

      case _Shape.star:
        canvas.drawPath(_starPath(sz / 2.0, sz / 4.0, 5), paint);
    }
  }

  Path _starPath(double outer, double inner, int points) {
    final path = Path();
    final step  = pi / points;
    for (int i = 0; i < points * 2; i++) {
      final r = i.isEven ? outer : inner;
      final a = i * step - pi / 2.0;
      final pt = Offset(cos(a) * r, sin(a) * r);
      i == 0 ? path.moveTo(pt.dx, pt.dy) : path.lineTo(pt.dx, pt.dy);
    }
    return path..close();
  }

  @override
  bool shouldRepaint(ConfettiPainter old) => old.progress != progress;
}
