import 'package:flutter/animation.dart';

/// Helper methods for building common animation patterns.
class AnimationUtils {
  AnimationUtils._();

  /// Elastic scale using TweenSequence: 0 → 1.15 → 0.95 → 1.0
  static Animation<double> elasticScale({
    required AnimationController controller,
    Curve curve = Curves.easeOut,
  }) {
    return TweenSequence<double>([
      TweenSequenceItem(tween: Tween(begin: 0.0, end: 1.15), weight: 60),
      TweenSequenceItem(tween: Tween(begin: 1.15, end: 0.95), weight: 20),
      TweenSequenceItem(tween: Tween(begin: 0.95, end: 1.0),  weight: 20),
    ]).animate(CurvedAnimation(parent: controller, curve: curve));
  }

  /// Simple fade 0 → 1.
  static Animation<double> fade({
    required AnimationController controller,
    Curve curve = Curves.easeIn,
    double begin = 0.0,
    double end = 1.0,
  }) {
    return Tween<double>(begin: begin, end: end).animate(
      CurvedAnimation(parent: controller, curve: curve),
    );
  }

  /// Slide from [beginOffset] to zero.
  static Animation<Offset> slide({
    required AnimationController controller,
    Offset beginOffset = const Offset(0.0, 0.35),
    Curve curve = Curves.easeOutCubic,
  }) {
    return Tween<Offset>(begin: beginOffset, end: Offset.zero).animate(
      CurvedAnimation(parent: controller, curve: curve),
    );
  }

  /// Slide from bottom (full screen height offset).
  static Animation<Offset> slideFromBottom({
    required AnimationController controller,
    Curve curve = Curves.easeOutBack,
  }) {
    return Tween<Offset>(
      begin: const Offset(0.0, 1.2),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: controller, curve: curve));
  }

  /// Interval-windowed animation — lets one controller drive many animations
  /// that start and end at different percentages of the controller's timeline.
  static CurvedAnimation interval({
    required AnimationController controller,
    required double begin,
    required double end,
    Curve curve = Curves.easeOutCubic,
  }) {
    return CurvedAnimation(
      parent: controller,
      curve: Interval(begin.clamp(0.0, 1.0), end.clamp(0.0, 1.0), curve: curve),
    );
  }
}
