import 'package:flutter/material.dart';
import '../../../../core/constants/animation_durations.dart';
import '../../../../core/utils/animation_utils.dart';
import 'staggered_animation.dart';

/// Centralized animation controller management for the onboarding screen
class OnboardingAnimations {
  final TickerProvider vsync;
  final int featureCount;

  // Controllers
  late final AnimationController _walletController;
  late final AnimationController _logoController;
  late final AnimationController _confettiController;
  late final AnimationController _featureController;
  late final AnimationController _ctaController;
  late final AnimationController _secondaryController;

  // Wallet animations
  late final Animation<double> walletAnimation;

  // Logo animations
  late final Animation<double> logoFadeAnimation;
  late final Animation<Offset> logoSlideAnimation;

  // Feature animations
  late final StaggeredAnimation featureAnimations;
  late final AnimationController featureController;

  // CTA animations
  late final Animation<double> ctaSlideAnimation;

  // Secondary action animations
  late final Animation<double> secondaryFadeAnimation;

  // Confetti progress
  late final Animation<double> confettiProgress;

  OnboardingAnimations({
    required this.vsync,
    required this.featureCount,
  }) {
    _initializeControllers();
    _setupAnimations();
  }

  void _initializeControllers() {
    _walletController = AnimationController(
      vsync: vsync,
      duration: AnimationDurations.walletScale,
    );

    _logoController = AnimationController(
      vsync: vsync,
      duration: AnimationDurations.logoFade,
    );

    _confettiController = AnimationController(
      vsync: vsync,
      duration: AnimationDurations.confettiBurst,
    );

    _featureController = AnimationController(
      vsync: vsync,
      duration: AnimationDurations.featureCardSlide * featureCount +
          AnimationDurations.featureStagger * (featureCount - 1),
    );

    _ctaController = AnimationController(
      vsync: vsync,
      duration: AnimationDurations.ctaSlide,
    );

    _secondaryController = AnimationController(
      vsync: vsync,
      duration: AnimationDurations.secondaryFade,
    );

    featureController = _featureController;
  }

  void _setupAnimations() {
    // Wallet scale with TweenSequence for elastic effect
    walletAnimation = AnimationUtils.elasticScaleSequence().animate(
      CurvedAnimation(
        parent: _walletController,
        curve: AnimationCurves.walletScale,
      ),
    );

    // Logo fade
    logoFadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(
      CurvedAnimation(
        parent: _logoController,
        curve: AnimationCurves.logoFade,
      ),
    );

    // Logo slide
    logoSlideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.3),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _logoController,
        curve: AnimationCurves.logoFade,
      ),
    );;

    // Confetti progress
    confettiProgress = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(
      CurvedAnimation(
        parent: _confettiController,
        curve: AnimationCurves.confettiBurst,
      ),
    );

    // Feature cards staggered animation
    featureAnimations = StaggeredAnimation(
      controller: _featureController,
      itemCount: featureCount,
    );

    // CTA slide from bottom
    ctaSlideAnimation = Tween<double>(
      begin: 1.0,
      end: 0.0,
    ).animate(
      CurvedAnimation(
        parent: _ctaController,
        curve: AnimationCurves.ctaSlide,
      ),
    );

    // Secondary action fade
    secondaryFadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(
      CurvedAnimation(
        parent: _secondaryController,
        curve: AnimationCurves.secondaryFade,
      ),
    );
  }

  void startSequence() {
    // Start wallet immediately
    _walletController.forward();

    // Logo after delay
    AnimationUtils.delayedAnimation(
      controller: _logoController,
      delay: AnimationDurations.logoDelay,
    );

    // Confetti burst
    AnimationUtils.delayedAnimation(
      controller: _confettiController,
      delay: AnimationDurations.confettiDelay,
    );

    // Feature cards
    AnimationUtils.delayedAnimation(
      controller: _featureController,
      delay: AnimationDurations.featuresDelay,
    );

    // CTA button
    AnimationUtils.delayedAnimation(
      controller: _ctaController,
      delay: AnimationDurations.ctaDelay,
    );

    // Secondary action
    AnimationUtils.delayedAnimation(
      controller: _secondaryController,
      delay: AnimationDurations.secondaryDelay,
    );
  }

  void dispose() {
    _walletController.dispose();
    _logoController.dispose();
    _confettiController.dispose();
    _featureController.dispose();
    _ctaController.dispose();
    _secondaryController.dispose();
  }
}