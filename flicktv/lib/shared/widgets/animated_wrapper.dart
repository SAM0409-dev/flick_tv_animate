import 'package:flutter/material.dart';

/// Reusable widget for wrapping children with common animation patterns
class AnimatedWrapper extends StatelessWidget {
  final Widget child;
  final Animation<double> animation;
  final AnimationType type;

  const AnimatedWrapper({
    super.key,
    required this.child,
    required this.animation,
    this.type = AnimationType.fade,
  });

  @override
  Widget build(BuildContext context) {
    switch (type) {
      case AnimationType.fade:
        return FadeTransition(opacity: animation, child: child);
      case AnimationType.scale:
        return ScaleTransition(scale: animation, child: child);
      case AnimationType.slideUp:
        return SlideTransition(
          position: Tween<Offset>(
            begin: const Offset(0, 0.3),
            end: Offset.zero,
          ).animate(animation),
          child: child,
        );
      case AnimationType.slideRight:
        return SlideTransition(
          position: Tween<Offset>(
            begin: const Offset(-0.3, 0),
            end: Offset.zero,
          ).animate(animation),
          child: child,
        );
    }
  }
}

enum AnimationType {
  fade,
  scale,
  slideUp,
  slideRight,
}