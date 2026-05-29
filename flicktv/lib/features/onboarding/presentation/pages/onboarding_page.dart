import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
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
import '../widgets/shimmer_loading.dart';

class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage>
    with TickerProviderStateMixin {
  late final OnboardingAnimations _animations;
  late final AnimationController _shimmerController;
  late final AnimationController _pageTransitionController;
  late final Animation<double> _pageRevealAnimation;

  bool _isLoading = true;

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

    _shimmerController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    );

    _pageTransitionController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );

    _pageRevealAnimation = CurvedAnimation(
      parent: _pageTransitionController,
      curve: Curves.easeOut,
    );

    _startLoadingSequence();
  }

  void _startLoadingSequence() {
    _shimmerController.repeat();

    Future.delayed(const Duration(milliseconds: 1200), () {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });

        HapticFeedback.lightImpact();

        _pageTransitionController.forward();

        Future.delayed(const Duration(milliseconds: 200), () {
          _shimmerController.stop();
          _animations.startSequence();
        });
      }
    });
  }

  @override
  void dispose() {
    _animations.dispose();
    _shimmerController.dispose();
    _pageTransitionController.dispose();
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
          child: _isLoading
              ? _buildShimmerLoading(padding)
              : _buildMainContent(padding),
        ),
      ),
    );
  }

  Widget _buildShimmerLoading(EdgeInsets padding) {
    return SingleChildScrollView(
      child: ShimmerLoading(
        shimmerController: _shimmerController,
        child: Padding(
          padding: padding,
          child: Column(
            children: [
              SizedBox(height: 60.h),
              Center(
                child: Container(
                  width: 120.w,
                  height: 120.w,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white.withOpacity(0.1),
                  ),
                ),
              ),
              SizedBox(height: 24.h),
              Center(
                child: Column(
                  children: [
                    Container(
                      width: 200.w,
                      height: 24.h,
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(4.r),
                      ),
                    ),
                    SizedBox(height: 8.h),
                    Container(
                      width: 250.w,
                      height: 16.h,
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.05),
                        borderRadius: BorderRadius.circular(4.r),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 40.h),
              ...List.generate(3, (index) => Padding(
                padding: EdgeInsets.only(bottom: 12.h),
                child: Container(
                  height: 72.h,
                  decoration: BoxDecoration(
                    color: AppColors.surface,
                    borderRadius: BorderRadius.circular(16.r),
                  ),
                ),
              )),
              SizedBox(height: 40.h),
              Container(
                width: double.infinity,
                height: 56.h,
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(16.r),
                ),
              ),
              SizedBox(height: 16.h),
              Container(
                width: 120.w,
                height: 16.h,
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.05),
                  borderRadius: BorderRadius.circular(4.r),
                ),
              ),
              SizedBox(height: 20.h),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMainContent(EdgeInsets padding) {
    return FadeTransition(
      opacity: _pageRevealAnimation,
      child: LayoutBuilder(
        builder: (context, constraints) {
          return SingleChildScrollView(
            child: ConstrainedBox(
              constraints: BoxConstraints(
                minHeight: constraints.maxHeight,
              ),
              child: IntrinsicHeight(
                child: Padding(
                  padding: padding,
                  child: Column(
                    children: [
                      // Top spacing
                      SizedBox(height: 20.h),

                      // Wallet Section - flexible
                      Flexible(
                        flex: 3,
                        child: Center(
                          child: WalletSection(
                            walletAnimation: _animations.walletAnimation,
                            confettiProgress: _animations.confettiProgress,
                            rupeeSymbol: AppStrings.rupeeSymbol,
                          ),
                        ),
                      ),

                      // Brand Section
                      Padding(
                        padding: EdgeInsets.symmetric(vertical: 16.h),
                        child: BrandSection(
                          fadeAnimation: _animations.logoFadeAnimation,
                          slideAnimation: _animations.logoSlideAnimation,
                        ),
                      ),

                      // Features Section - fixed height but with flex
                      Flexible(
                        flex: 3,
                        child: Center(
                          child: SingleChildScrollView(
                            physics: const NeverScrollableScrollPhysics(),
                            child: FeatureList(
                              features: _features,
                              animationController: _animations.featureController,
                            ),
                          ),
                        ),
                      ),

                      // Bottom spacing
                      SizedBox(height: 16.h),

                      // CTA Button
                      CTAButtonWidget(
                        label: AppStrings.ctaAddMoney,
                        slideAnimation: _animations.ctaSlideAnimation,
                        onPressed: () {
                          HapticFeedback.mediumImpact();
                        },
                      ),

                      SizedBox(height: 12.h),

                      // Secondary action
                      SecondaryActionWidget(
                        label: AppStrings.secondaryAction,
                        fadeAnimation: _animations.secondaryFadeAnimation,
                        onPressed: () {
                          HapticFeedback.lightImpact();
                        },
                      ),

                      // Bottom spacing
                      SizedBox(height: 16.h),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}