import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../models/feature_model.dart';
import '../animations/staggered_animation.dart';
import 'enhanced_feature_card.dart';

class FeatureList extends StatelessWidget {
  final List<FeatureModel> features;
  final AnimationController animationController;

  const FeatureList({
    super.key,
    required this.features,
    required this.animationController,
  });

  @override
  Widget build(BuildContext context) {
    final staggeredAnimation = StaggeredAnimation(
      controller: animationController,
      itemCount: features.length,
    );

    return AnimatedBuilder(
      animation: animationController,
      builder: (context, child) {
        return Padding(
          padding: EdgeInsets.zero,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(features.length, (index) {
              return Padding(
                padding: EdgeInsets.only(
                  bottom: index < features.length - 1 ? 10.h : 0,
                ),
                child: EnhancedFeatureCard(
                  feature: features[index],
                  slideAnimation: staggeredAnimation.getSlideAnimation(index),
                  fadeAnimation: staggeredAnimation.getFadeAnimation(index),
                ),
              );
            }),
          ),
        );
      },
    );
  }
}