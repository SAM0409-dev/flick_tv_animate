import 'package:flutter/material.dart';

/// Composes a FadeTransition + SlideTransition for a single staggered item.
class StaggeredAnimation extends StatelessWidget {
  final Animation<double> opacity;
  final Animation<Offset> slide;
  final Widget child;

  const StaggeredAnimation({
    super.key,
    required this.opacity,
    required this.slide,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: opacity,
      child: SlideTransition(
        position: slide,
        child: child,
      ),
    );
  }
}
