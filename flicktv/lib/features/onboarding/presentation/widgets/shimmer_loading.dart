import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';

/// Shimmer loading effect wrapper
class ShimmerLoading extends StatefulWidget {
  final Widget child;
  final AnimationController shimmerController;

  const ShimmerLoading({
    super.key,
    required this.child,
    required this.shimmerController,
  });

  @override
  State<ShimmerLoading> createState() => _ShimmerLoadingState();
}

class _ShimmerLoadingState extends State<ShimmerLoading> {
  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: widget.shimmerController,
      builder: (context, child) {
        return ShaderMask(
          blendMode: BlendMode.srcATop,
          shaderCallback: (bounds) {
            return LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Colors.white.withOpacity(0.1),
                Colors.white.withOpacity(0.3),
                Colors.white.withOpacity(0.1),
              ],
              stops: [
                (widget.shimmerController.value - 0.3).clamp(0.0, 1.0),
                widget.shimmerController.value.clamp(0.0, 1.0),
                (widget.shimmerController.value + 0.3).clamp(0.0, 1.0),
              ],
            ).createShader(bounds);
          },
          child: child,
        );
      },
      child: widget.child,
    );
  }
}