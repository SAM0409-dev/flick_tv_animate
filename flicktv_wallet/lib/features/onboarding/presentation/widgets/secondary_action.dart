import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';

/// "Claim Gift Card" text action that fades in.
class SecondaryAction extends StatelessWidget {
  final Animation<double> opacity;
  final VoidCallback?     onTap;

  const SecondaryAction({
    super.key,
    required this.opacity,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: opacity,
      child: GestureDetector(
        onTap: () {
          HapticFeedback.selectionClick();
          onTap?.call();
        },
        child: Container(
          padding: EdgeInsets.symmetric(vertical: 10.0.h),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.card_giftcard_rounded,
                size:  16.0.w,
                color: AppColors.primary,
              ),
              SizedBox(width: 6.0.w),
              Text(
                AppStrings.secondaryAction,
                style: AppTypography.secondaryLabel,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
