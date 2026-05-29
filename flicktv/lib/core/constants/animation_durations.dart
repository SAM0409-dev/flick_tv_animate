import 'package:flutter/animation.dart';


class AnimationDurations {
  AnimationDurations._();

  // Primary animations
  static const Duration walletScale = Duration(milliseconds: 800);
  static const Duration logoFade = Duration(milliseconds: 600);
  static const Duration confettiBurst = Duration(milliseconds: 1000);
  static const Duration featureCardSlide = Duration(milliseconds: 500);
  static const Duration ctaSlide = Duration(milliseconds: 600);
  static const Duration secondaryFade = Duration(milliseconds: 400);

  // Delays
  static const Duration logoDelay = Duration(milliseconds: 800);
  static const Duration confettiDelay = Duration(milliseconds: 1500);
  static const Duration featuresDelay = Duration(milliseconds: 2000);
  static const Duration ctaDelay = Duration(milliseconds: 3000);
  static const Duration secondaryDelay = Duration(milliseconds: 3200);

  // Stagger
  static const Duration featureStagger = Duration(milliseconds: 200);

  // Total animation sequence
  static const Duration totalSequence = Duration(milliseconds: 3600);
}

/// Animation curve presets for consistent animation feel
class AnimationCurves {
  AnimationCurves._();

  static const Curve walletScale = Curves.elasticOut;
  static const Curve logoFade = Curves.easeOutCubic;
  static const Curve confettiBurst = Curves.easeOutBack;
  static const Curve featureCard = Curves.easeOutCubic;
  static const Curve ctaSlide = Curves.easeOutBack;
  static const Curve secondaryFade = Curves.easeInOut;
  static const Curve staggerBase = Curves.easeOutCubic;
}