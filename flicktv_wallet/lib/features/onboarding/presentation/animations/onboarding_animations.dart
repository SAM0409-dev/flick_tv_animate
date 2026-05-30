import 'package:flutter/animation.dart';
import '../../../../core/constants/animation_durations.dart';
import '../../../../core/utils/animation_utils.dart';

/// Central animation hub — owns and sequences all onboarding controllers.
///
/// Call [initialize] once in initState, [playSequence] after the shimmer
/// delay, and [dispose] in the widget's dispose method.
class OnboardingAnimations {
  // ── Controllers ───────────────────────────────────────────────────────
  late final AnimationController walletController;
  late final AnimationController logoController;
  late final AnimationController confettiController;
  late final AnimationController featuresController;
  late final AnimationController ctaController;
  late final AnimationController secondaryController;

  // ── Wallet ────────────────────────────────────────────────────────────
  late final Animation<double> walletScale;
  late final Animation<double> walletOpacity;

  // ── Brand / logo ──────────────────────────────────────────────────────
  late final Animation<double> logoOpacity;
  late final Animation<Offset> logoSlide;

  // ── Confetti ──────────────────────────────────────────────────────────
  late final Animation<double> confettiProgress;

  // ── Feature cards (3 staggered) ───────────────────────────────────────
  late final List<Animation<double>> featureOpacities;
  late final List<Animation<Offset>> featureSlides;

  // ── CTA ───────────────────────────────────────────────────────────────
  late final Animation<double> ctaOpacity;
  late final Animation<Offset> ctaSlide;

  // ── Secondary action ──────────────────────────────────────────────────
  late final Animation<double> secondaryOpacity;
  late final Animation<double> logoScale;

  // ── initialize ────────────────────────────────────────────────────────
  void initialize(TickerProvider vsync) {
    // WALLET — elastic scale entry
    walletController = AnimationController(
      vsync: vsync,
      duration: AnimationDurations.walletEntry,
    );
    walletScale   = AnimationUtils.elasticScale(controller: walletController);
    walletOpacity = AnimationUtils.fade(
      controller: walletController,
      curve: const Interval(0.0, 0.35, curve: Curves.easeIn),
    );

    // LOGO — fade + slide up
    logoController = AnimationController(
      vsync: vsync,
      duration: AnimationDurations.logoEntry,
    );
    logoOpacity = AnimationUtils.fade(
      controller: logoController,
      curve: AnimationDurations.fadeCurve,
    );
    logoSlide = AnimationUtils.slide(
      controller: logoController,
      beginOffset: const Offset(0.0, 0.40),
      curve: AnimationDurations.slideCurve,
    );
    logoScale = Tween<double>(begin: 0.82, end: 1.0).animate(
      CurvedAnimation(parent: logoController, curve: Curves.easeOutBack),
    );

    // CONFETTI
    confettiController = AnimationController(
      vsync: vsync,
      duration: AnimationDurations.confettiDuration,
    );
    confettiProgress = AnimationUtils.fade(
      controller: confettiController,
      curve: Curves.easeOut,
    );

    // FEATURES — 3 staggered cards over a 1000 ms window
    featuresController = AnimationController(
      vsync: vsync,
      duration: const Duration(milliseconds: 1000),
    );
    featureOpacities = [];
    featureSlides    = [];
    for (int i = 0; i < 3; i++) {
      final startMs  = i * AnimationDurations.featureStaggerMs;
      final endMs    = startMs + AnimationDurations.featuresEntry.inMilliseconds;
      final interval = AnimationUtils.interval(
        controller: featuresController,
        begin: startMs / 1000.0,
        end:   endMs   / 1000.0,
        curve: AnimationDurations.slideCurve,
      );
      featureOpacities.add(
        Tween<double>(begin: 0.0, end: 1.0).animate(interval),
      );
      featureSlides.add(
        Tween<Offset>(
          begin: const Offset(0.35, 0.0),
          end:   Offset.zero,
        ).animate(interval),
      );
    }

    // CTA — slide from bottom
    ctaController = AnimationController(
      vsync: vsync,
      duration: AnimationDurations.ctaEntry,
    );
    ctaOpacity = AnimationUtils.fade(
      controller: ctaController,
      curve: const Interval(0.0, 0.5, curve: Curves.easeIn),
    );
    ctaSlide = AnimationUtils.slideFromBottom(
      controller: ctaController,
      curve: AnimationDurations.ctaCurve,
    );

    // SECONDARY
    secondaryController = AnimationController(
      vsync: vsync,
      duration: AnimationDurations.secondaryEntry,
    );
    secondaryOpacity = AnimationUtils.fade(
      controller: secondaryController,
      curve: AnimationDurations.fadeCurve,
    );
  }

  // ── playSequence ──────────────────────────────────────────────────────
  Future<void> playSequence() async {
    walletController.forward();

    await Future.delayed(
        const Duration(milliseconds: AnimationDurations.logoDelayMs));
    logoController.forward();

    await Future.delayed(Duration(
        milliseconds: AnimationDurations.confettiDelayMs -
            AnimationDurations.logoDelayMs));
    confettiController.forward();

    await Future.delayed(Duration(
        milliseconds: AnimationDurations.featuresDelayMs -
            AnimationDurations.confettiDelayMs));
    featuresController.forward();

    await Future.delayed(Duration(
        milliseconds: AnimationDurations.ctaDelayMs -
            AnimationDurations.featuresDelayMs));
    ctaController.forward();

    await Future.delayed(Duration(
        milliseconds: AnimationDurations.secondaryDelayMs -
            AnimationDurations.ctaDelayMs));
    secondaryController.forward();
  }

  // ── dispose ───────────────────────────────────────────────────────────
  void dispose() {
    walletController.dispose();
    logoController.dispose();
    confettiController.dispose();
    featuresController.dispose();
    ctaController.dispose();
    secondaryController.dispose();
  }
}
