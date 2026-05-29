import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';

/// Secondary action with fade animation
class SecondaryActionWidget extends StatelessWidget {
  final String label;
  final Animation<double> fadeAnimation;
  final VoidCallback? onPressed;

  const SecondaryActionWidget({
    super.key,
    required this.label,
    required this.fadeAnimation,
    this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: fadeAnimation,
      child: TextButton(
        onPressed: onPressed,
        style: TextButton.styleFrom(
          foregroundColor: AppColors.primary,
          padding: EdgeInsets.symmetric(
            horizontal: 24.w,
            vertical: 12.h,
          ),
        ),
        child: Text(
          label,
          style: AppTypography.secondaryAction,
        ),
      ),
    );
  }
}