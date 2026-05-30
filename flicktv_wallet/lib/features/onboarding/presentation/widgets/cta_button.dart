import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';

/// Green gradient CTA button with haptic feedback.
class CtaButton extends StatelessWidget {
  final Animation<double> opacity;
  final Animation<Offset> slide;
  final VoidCallback?     onTap;

  const CtaButton({
    super.key,
    required this.opacity,
    required this.slide,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: opacity,
      child: SlideTransition(
        position: slide,
        child: GestureDetector(
          onTap: () {
            HapticFeedback.mediumImpact();
            onTap?.call();
          },
          child: Container(
            width:  double.infinity,
            height: AppConstants.buttonHeight.h,
            decoration: BoxDecoration(
              gradient:     AppColors.buttonGradient,
              borderRadius: BorderRadius.circular(
                  AppConstants.buttonBorderRadius.r),
              boxShadow: [
                BoxShadow(
                  color:      AppColors.primary.withOpacity(0.40),
                  blurRadius: 20,
                  offset:     const Offset(0, 8),
                ),
                BoxShadow(
                  color:      AppColors.primary.withOpacity(0.18),
                  blurRadius: 40,
                  offset:     const Offset(0, 16),
                ),
              ],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.add_rounded,
                  color: Colors.white,
                  size:  22.0.w,
                ),
                SizedBox(width: 8.0.w),
                Text(
                  AppStrings.ctaButton,
                  style: AppTypography.ctaLabel,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
