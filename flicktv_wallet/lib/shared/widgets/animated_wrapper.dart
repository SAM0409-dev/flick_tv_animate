import 'package:flutter/material.dart';

/// Generic reusable wrapper — combines opacity + slide.
class AnimatedWrapper extends StatelessWidget {
  final Animation<double>  opacity;
  final Animation<Offset>? slide;
  final Widget child;

  const AnimatedWrapper({
    super.key,
    required this.opacity,
    this.slide,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    Widget result = FadeTransition(opacity: opacity, child: child);
    if (slide != null) {
      result = SlideTransition(position: slide!, child: result);
    }
    return result;
  }
}
