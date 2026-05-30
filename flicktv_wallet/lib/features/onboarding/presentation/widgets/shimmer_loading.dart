import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/constants/animation_durations.dart';

/// Shimmer loading screen — shown for the first 1.2 s.
class ShimmerLoading extends StatefulWidget {
  const ShimmerLoading({super.key});

  @override
  State<ShimmerLoading> createState() => _ShimmerLoadingState();
}

class _ShimmerLoadingState extends State<ShimmerLoading>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;
  late final Animation<double>   _shimmer;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: AnimationDurations.shimmerCycle,
    )..repeat();
    _shimmer = Tween<double>(begin: -1.5, end: 2.5).animate(
      CurvedAnimation(parent: _ctrl, curve: AnimationDurations.shimmerCurve),
    );
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _shimmer,
      builder: (context, _) {
        return Padding(
          padding: EdgeInsets.symmetric(horizontal: 24.0.w),
          child: Column(
            children: [
              // Wallet circle placeholder
              _ShimmerBox(
                width:  110.0.w,
                height: 110.0.w,
                radius: 55.0.w,
                shimmerValue: _shimmer.value,
              ),

              SizedBox(height: 28.0.h),

              // Title placeholder
              _ShimmerBox(
                width:  200.0.w,
                height: AppConstants.shimmerTitleHeight.h,
                radius: 8.0.r,
                shimmerValue: _shimmer.value,
              ),

              SizedBox(height: 10.0.h),

              // Subtitle placeholder
              _ShimmerBox(
                width:  160.0.w,
                height: AppConstants.shimmerSubtitleHeight.h,
                radius: 8.0.r,
                shimmerValue: _shimmer.value,
              ),

              SizedBox(height: 32.0.h),

              // Three card placeholders
              for (int i = 0; i < 3; i++) ...[
                _ShimmerBox(
                  width:  double.infinity,
                  height: AppConstants.shimmerCardHeight.h,
                  radius: 16.0.r,
                  shimmerValue: _shimmer.value,
                ),
                if (i < 2) SizedBox(height: 10.0.h),
              ],

              SizedBox(height: 28.0.h),

              // Button placeholder
              _ShimmerBox(
                width:  double.infinity,
                height: AppConstants.buttonHeight.h,
                radius: 16.0.r,
                shimmerValue: _shimmer.value,
              ),
            ],
          ),
        );
      },
    );
  }
}

// ---------------------------------------------------------------------------
// Single shimmer box
// ---------------------------------------------------------------------------
class _ShimmerBox extends StatelessWidget {
  final double width;
  final double height;
  final double radius;
  final double shimmerValue;

  const _ShimmerBox({
    required this.width,
    required this.height,
    required this.radius,
    required this.shimmerValue,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width:  width,
      height: height,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(radius),
        gradient: LinearGradient(
          begin: Alignment(shimmerValue - 1, 0),
          end:   Alignment(shimmerValue, 0),
          colors: const [
            Color(0xFF1A1A1A),
            Color(0xFF2A2A2A),
            Color(0xFF222222),
            Color(0xFF1A1A1A),
          ],
          stops: const [0.0, 0.4, 0.6, 1.0],
        ),
      ),
    );
  }
}
