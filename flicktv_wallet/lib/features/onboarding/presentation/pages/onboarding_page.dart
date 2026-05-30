import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/constants/animation_durations.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/responsive_utils.dart';
import '../animations/onboarding_animations.dart';
import '../widgets/brand_section.dart';
import '../widgets/cta_button.dart';
import '../widgets/feature_list.dart';
import '../widgets/secondary_action.dart';
import '../widgets/shimmer_loading.dart';
import '../widgets/wallet_section.dart';

/// Root onboarding screen.
///
/// Flow:
///   1. Show [ShimmerLoading] for 1.2 s.
///   2. Cross-fade to main content.
///   3. Fire [OnboardingAnimations.playSequence].
///
/// Uses [TickerProviderStateMixin] because [OnboardingAnimations] owns
/// 6 separate AnimationControllers that each need a ticker.
class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage>
    with TickerProviderStateMixin {
  final OnboardingAnimations _anim = OnboardingAnimations();

  late final AnimationController _pageCtrl;
  late final Animation<double>   _pageOpacity;

  bool _showContent = false;

  @override
  void initState() {
    super.initState();

    SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
      statusBarColor:          Colors.transparent,
      statusBarIconBrightness: Brightness.light,
    ));

    _pageCtrl = AnimationController(
      vsync:    this,
      duration: const Duration(milliseconds: 500),
    );
    _pageOpacity = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _pageCtrl, curve: Curves.easeIn),
    );

    _anim.initialize(this);

    Future.delayed(AnimationDurations.shimmerDisplay, () {
      if (!mounted) return;
      setState(() => _showContent = true);
      _pageCtrl.forward();
      _anim.playSequence();
    });
  }

  @override
  void dispose() {
    _pageCtrl.dispose();
    _anim.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 600),
        child: _showContent
            ? _buildContent(context)
            : _buildShimmer(context),
      ),
    );
  }

  Widget _buildShimmer(BuildContext context) {
    return SafeArea(
      key: const ValueKey('shimmer'),
      child: SingleChildScrollView(
        physics: const NeverScrollableScrollPhysics(),
        child: ConstrainedBox(
          constraints: BoxConstraints(
            minHeight: MediaQuery.of(context).size.height -
                MediaQuery.of(context).padding.top -
                MediaQuery.of(context).padding.bottom,
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(height: ResponsiveUtils.topPadding(context)),
              const ShimmerLoading(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildContent(BuildContext context) {
    final hPad = ResponsiveUtils.horizontalPadding(context);
    final sGap = ResponsiveUtils.sectionSpacing(context);

    return FadeTransition(
      key: const ValueKey('content'),
      opacity: _pageOpacity,
      child: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: ConstrainedBox(
            constraints: BoxConstraints(
              minHeight: MediaQuery.of(context).size.height -
                  MediaQuery.of(context).padding.top -
                  MediaQuery.of(context).padding.bottom,
            ),
            child: IntrinsicHeight(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: hPad),
                child: Column(
                  children: [
                    SizedBox(height: ResponsiveUtils.topPadding(context)),

                    WalletSection(
                      walletScale:      _anim.walletScale,
                      walletOpacity:    _anim.walletOpacity,
                      confettiProgress: _anim.confettiProgress,
                    ),

                    SizedBox(height: sGap),

                    BrandSection(
                      opacity: _anim.logoOpacity,
                      slide:   _anim.logoSlide,
                    ),

                    SizedBox(height: sGap * 1.2),

                    FeatureList(
                      opacities: _anim.featureOpacities,
                      slides:    _anim.featureSlides,
                    ),

                    const Flexible(child: SizedBox(height: 24)),

                    CtaButton(
                      opacity: _anim.ctaOpacity,
                      slide:   _anim.ctaSlide,
                    ),

                    SizedBox(height: 10.0.h),

                    SecondaryAction(
                      opacity: _anim.secondaryOpacity,
                    ),

                    SizedBox(height: 32.0.h),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
