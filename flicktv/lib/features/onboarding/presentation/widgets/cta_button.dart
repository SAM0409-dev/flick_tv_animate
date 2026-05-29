import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';

/// CTA button with slide animation
class CTAButtonWidget extends StatelessWidget {
  final String label;
  final Animation<double> slideAnimation;
  final VoidCallback? onPressed;

  const CTAButtonWidget({
    super.key,
    required this.label,
    required this.slideAnimation,
    this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: slideAnimation,
      builder: (context, child) {
        return FractionalTranslation(
          translation: Offset(0, slideAnimation.value),
          child: child,
        );
      },
      child: SizedBox(
        width: double.infinity,
        child: ElevatedButton(
          onPressed: onPressed,
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primary,
            foregroundColor: Colors.white,
            elevation: 8,
            shadowColor: AppColors.primary.withOpacity(0.4),
            padding: EdgeInsets.symmetric(vertical: 18.h),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16.r),
            ),
          ),
          child: Text(
            label,
            style: AppTypography.ctaButton,
          ),
        ),
      ),
    );
  }
}