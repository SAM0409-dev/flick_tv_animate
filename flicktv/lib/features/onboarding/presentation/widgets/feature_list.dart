import 'package:flutter/material.dart';
import '../../../../core/constants/animation_durations.dart';
import '../../models/feature_model.dart';
import '../animations/staggered_animation.dart';
import 'feature_card.dart';

/// List of feature cards with staggered animations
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
        return Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(features.length, (index) {
            final slideAnimation = staggeredAnimation.getSlideAnimation(index);
            final fadeAnimation = staggeredAnimation.getFadeAnimation(index);

            return Opacity(
              opacity: fadeAnimation.value,
              child: Transform.translate(
                offset: Offset(0, slideAnimation.value),
                child: Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: FeatureCard(feature: features[index]),
                ),
              ),
            );
          }),
        );
      },
    );
  }
}