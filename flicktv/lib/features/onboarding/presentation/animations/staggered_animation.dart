import 'package:flutter/material.dart';
import '../../../../core/constants/animation_durations.dart';

/// Handles staggered animation calculations for lists
class StaggeredAnimation {
  final AnimationController controller;
  final int itemCount;
  final List<Animation<double>> slideAnimations;
  final List<Animation<double>> fadeAnimations;

  StaggeredAnimation({
    required this.controller,
    required this.itemCount,
  })  : slideAnimations = [],
        fadeAnimations = [] {
    _setupAnimations();
  }

  void _setupAnimations() {
    for (int i = 0; i < itemCount; i++) {
      final startInterval = i * 0.2;
      final endInterval = (startInterval + 0.33).clamp(0.0, 1.0);

      // Slide animation
      slideAnimations.add(
        Tween<double>(
          begin: 50.0,
          end: 0.0,
        ).animate(
          CurvedAnimation(
            parent: controller,
            curve: Interval(
              startInterval,
              endInterval,
              curve: AnimationCurves.featureCard,
            ),
          ),
        ),
      );

      // Fade animation
      fadeAnimations.add(
        Tween<double>(
          begin: 0.0,
          end: 1.0,
        ).animate(
          CurvedAnimation(
            parent: controller,
            curve: Interval(
              startInterval,
              endInterval,
              curve: Curves.easeIn,
            ),
          ),
        ),
      );
    }
  }

  Animation<double> getSlideAnimation(int index) => slideAnimations[index];
  Animation<double> getFadeAnimation(int index) => fadeAnimations[index];
}