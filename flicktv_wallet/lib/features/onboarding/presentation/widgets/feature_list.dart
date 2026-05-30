import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/theme/app_colors.dart';
import '../../models/feature_model.dart';
import '../animations/staggered_animation.dart';
import 'enhanced_feature_card.dart';

/// Renders the three staggered feature cards.
class FeatureList extends StatelessWidget {
  final List<Animation<double>> opacities;
  final List<Animation<Offset>> slides;

  const FeatureList({
    super.key,
    required this.opacities,
    required this.slides,
  });

  static const List<FeatureModel> _features = [
    FeatureModel(
      icon:     Icons.touch_app_rounded,
      title:    AppStrings.feature1Title,
      subtitle: AppStrings.feature1Subtitle,
      iconColor: AppColors.primary,
    ),
    FeatureModel(
      icon:      Icons.verified_rounded,
      title:    AppStrings.feature2Title,
      subtitle: AppStrings.feature2Subtitle,
      iconColor: Color(0xFF00B0FF),
    ),
    FeatureModel(
      icon:      Icons.currency_rupee_rounded,
      title:    AppStrings.feature3Title,
      subtitle: AppStrings.feature3Subtitle,
      iconColor: Color(0xFFFFD700),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        for (int i = 0; i < _features.length; i++) ...[
          StaggeredAnimation(
            opacity: opacities[i],
            slide:   slides[i],
            child:   EnhancedFeatureCard(feature: _features[i]),
          ),
          if (i < _features.length - 1) SizedBox(height: 10.0.h),
        ],
      ],
    );
  }
}
