import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';

/// Brand title + subtitle with fade + slide entry animation.
class BrandSection extends StatelessWidget {
  final Animation<double> opacity;
  final Animation<Offset> slide;

  const BrandSection({
    super.key,
    required this.opacity,
    required this.slide,
  });

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: opacity,
      child: SlideTransition(
        position: slide,
        child: Column(
          children: [
            // App name
            ShaderMask(
              shaderCallback: (bounds) =>
                  AppColors.buttonGradient.createShader(bounds),
              blendMode: BlendMode.srcIn,
              child: Text(
                AppStrings.appName,
                style: AppTypography.displayLarge,
                textAlign: TextAlign.center,
              ),
            ),

            SizedBox(height: 8.0.h),

            // Subtitle
            Text(
              AppStrings.appSubtitle,
              style: AppTypography.subtitle,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
