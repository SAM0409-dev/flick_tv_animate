import 'package:flutter/material.dart';


/// Utility functions for common animation patterns
class AnimationUtils {
  AnimationUtils._();

  /// Create a curved animation with default settings
  static Animation<double> createCurvedAnimation({
    required AnimationController controller,
    Curve curve = Curves.easeOutCubic,
    double begin = 0.0,
    double end = 1.0,
  }) {
    return Tween<double>(begin: begin, end: end).animate(
      CurvedAnimation(parent: controller, curve: curve),
    );
  }

  /// Create a staggered animation for lists
  static List<Animation<double>> createStaggeredAnimations({
    required AnimationController controller,
    required int itemCount,
    Curve curve = Curves.easeOutCubic,
    double staggerInterval = 0.2,
  }) {
    final animations = <Animation<double>>[];

    for (int i = 0; i < itemCount; i++) {
      final startInterval = i * staggerInterval;
      final endInterval = (startInterval + 0.33).clamp(0.0, 1.0);

      animations.add(
        Tween<double>(begin: 50.0, end: 0.0).animate(
          CurvedAnimation(
            parent: controller,
            curve: Interval(startInterval, endInterval, curve: curve),
          ),
        ),
      );
    }

    return animations;
  }

  /// Create a delayed animation controller forward call
  static void delayedAnimation({
    required AnimationController controller,
    required Duration delay,
    VoidCallback? onComplete,
  }) {
    Future.delayed(delay, () async {
      try {
        await controller.forward();
        onComplete?.call();
      } catch (_) {
        // Controller was disposed before animation started
      }
    });
  }

  /// Create a TweenSequence for multi-stage animations
  static TweenSequence<double> elasticScaleSequence() {
    return TweenSequence<double>([
      TweenSequenceItem(
        tween: Tween<double>(begin: 0.0, end: 1.15)
            .chain(CurveTween(curve: Curves.easeOut)),
        weight: 70,
      ),
      TweenSequenceItem(
        tween: Tween<double>(begin: 1.15, end: 0.95)
            .chain(CurveTween(curve: Curves.easeInOut)),
        weight: 15,
      ),
      TweenSequenceItem(
        tween: Tween<double>(begin: 0.95, end: 1.0)
            .chain(CurveTween(curve: Curves.easeInOut)),
        weight: 15,
      ),
    ]);
  }
}