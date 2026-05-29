import 'package:flutter/material.dart';

/// Pulse animation utility for creating smooth breathing effects
class PulseAnimation extends StatefulWidget {
  final Widget child;
  final Duration duration;
  final double minScale;
  final double maxScale;
  final Curve curve;

  const PulseAnimation({
    super.key,
    required this.child,
    this.duration = const Duration(milliseconds: 2000),
    this.minScale = 0.8,
    this.maxScale = 1.2,
    this.curve = Curves.easeInOut,
  });

  @override
  State<PulseAnimation> createState() => _PulseAnimationState();
}

class _PulseAnimationState extends State<PulseAnimation>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: widget.duration,
    )..repeat(reverse: true);

    _animation = Tween<double>(
      begin: widget.minScale,
      end: widget.maxScale,
    ).animate(
      CurvedAnimation(
        parent: _controller,
        curve: widget.curve,
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        return Transform.scale(
          scale: _animation.value,
          child: child,
        );
      },
      child: widget.child,
    );
  }
}

/// Pre-built pulse animation presets
class PulsePresets {
  // Subtle breathing effect for icons
  static PulseAnimation subtle(Widget child) {
    return PulseAnimation(
      child: child,
      minScale: 0.95,
      maxScale: 1.05,
      duration: const Duration(milliseconds: 2000),
    );
  }

  // Strong pulse for attention
  static PulseAnimation attention(Widget child) {
    return PulseAnimation(
      child: child,
      minScale: 0.9,
      maxScale: 1.1,
      duration: const Duration(milliseconds: 1500),
    );
  }

  // Glow pulse effect
  static PulseAnimation glow(Widget child) {
    return PulseAnimation(
      child: child,
      minScale: 0.8,
      maxScale: 1.2,
      duration: const Duration(milliseconds: 2000),
      curve: Curves.easeInOut,
    );
  }
}