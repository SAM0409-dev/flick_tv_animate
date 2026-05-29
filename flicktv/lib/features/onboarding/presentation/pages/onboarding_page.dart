import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/responsive_utils.dart';
import '../../models/feature_model.dart';
import '../widgets/wallet_section.dart';
import '../widgets/brand_section.dart';
import '../widgets/feature_list.dart';
import '../widgets/cta_button.dart';
import '../widgets/secondary_action.dart';
import '../animations/onboarding_animations.dart';

/// Main onboarding page that orchestrates all animations and widgets
class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage>
    with TickerProviderStateMixin {
  late final OnboardingAnimations _animations;

  final List<FeatureModel> _features = const [
    FeatureModel(
      icon: Icons.touch_app_rounded,
      title: AppStrings.feature1Title,
      subtitle: AppStrings.feature1Subtitle,
    ),
    FeatureModel(
      icon: Icons.verified_user_rounded,
      title: AppStrings.feature2Title,
      subtitle: AppStrings.feature2Subtitle,
    ),
    FeatureModel(
      icon: Icons.refresh_rounded,
      title: AppStrings.feature3Title,
      subtitle: AppStrings.feature3Subtitle,
    ),
  ];

  @override
  void initState() {
    super.initState();
    _animations = OnboardingAnimations(
      vsync: this,
      featureCount: _features.length,
    );

    // Start the animation sequence
    _animations.startSequence();
  }

  @override
  void dispose() {
    _animations.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final padding = ResponsiveUtils.screenPadding(context);

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF0A0A0A),
              Color(0xFF0F0F0F),
              Color(0xFF0A0A0A),
            ],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: padding,
            child: Column(
              children: [
                // Header section with wallet, confetti, and brand
                Expanded(
                  flex: 5,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Spacer(flex: 2),

                      // Wallet with confetti
                      WalletSection(
                        walletAnimation: _animations.walletAnimation,
                        confettiProgress: _animations.confettiProgress,
                        rupeeSymbol: AppStrings.rupeeSymbol,
                      ),

                      SizedBox(height: 24.h),

                      // Brand section
                      BrandSection(
                        fadeAnimation: _animations.logoFadeAnimation,
                        slideAnimation: _animations.logoSlideAnimation,
                      ),

                      const Spacer(flex: 1),
                    ],
                  ),
                ),

                // Features section
                Expanded(
                  flex: 4,
                  child: FeatureList(
                    features: _features,
                    animationController: _animations.featureController,
                  ),
                ),

                // CTA section
                Padding(
                  padding: EdgeInsets.only(bottom: 16.h),
                  child: Column(
                    children: [
                      // CTA Button
                      CTAButtonWidget(
                        label: AppStrings.ctaAddMoney,
                        slideAnimation: _animations.ctaSlideAnimation,
                        onPressed: () {
                          // Handle CTA action
                        },
                      ),

                      SizedBox(height: 16.h),

                      // Secondary action
                      SecondaryActionWidget(
                        label: AppStrings.secondaryAction,
                        fadeAnimation: _animations.secondaryFadeAnimation,
                        onPressed: () {
                          // Handle secondary action
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}