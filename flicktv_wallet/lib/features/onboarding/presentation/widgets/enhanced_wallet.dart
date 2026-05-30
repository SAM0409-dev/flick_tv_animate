import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lottie/lottie.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/constants/animation_durations.dart';
import '../../../../core/utils/responsive_utils.dart';
import '../painters/wallet_glow_painter.dart';
import '../painters/particle_trail_painter.dart';

class EnhancedWallet extends StatefulWidget {
  const EnhancedWallet({super.key});

  @override
  State<EnhancedWallet> createState() => _EnhancedWalletState();
}

class _EnhancedWalletState extends State<EnhancedWallet>
    with TickerProviderStateMixin {
  late final AnimationController _pulseCtrl;
  late final AnimationController _trailCtrl;
  late final AnimationController _lottieCtrl;
  late final Animation<double>   _pulse;

  @override
  void initState() {
    super.initState();

    _pulseCtrl = AnimationController(
      vsync: this,
      duration: AnimationDurations.pulseDuration,
    )..repeat(reverse: true);

    _trailCtrl = AnimationController(
      vsync: this,
      duration: AnimationDurations.trailDuration,
    )..repeat();

    _lottieCtrl = AnimationController(vsync: this);

    _pulse = Tween<double>(begin: 0.0, end: 1.0).animate(_pulseCtrl);
  }

  @override
  void dispose() {
    _pulseCtrl.dispose();
    _trailCtrl.dispose();
    _lottieCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final containerSize = ResponsiveUtils.walletContainerSize(context);
    final boxSize       = ResponsiveUtils.walletBoxSize(context);

    return SizedBox(
      width:  containerSize,
      height: containerSize,
      child: AnimatedBuilder(
        animation: Listenable.merge([_pulseCtrl, _trailCtrl]),
        builder: (context, child) {
          return Stack(
            alignment: Alignment.center,
            children: [
              // Ambient glow behind everything
              Container(
                width:  boxSize * 1.15,
                height: boxSize * 1.15,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.primary
                          .withOpacity(0.12 + 0.12 * _pulse.value),
                      blurRadius: 55.0 + 25.0 * _pulse.value,
                      spreadRadius: 8.0 + 6.0 * _pulse.value,
                    ),
                  ],
                ),
              ),

              // Dashed glow rings
              CustomPaint(
                size: Size(containerSize, containerSize),
                painter: WalletGlowPainter(pulseValue: _pulse.value),
              ),

              // Particle trail
              CustomPaint(
                size: Size(containerSize, containerSize),
                painter: ParticleTrailPainter(
                    trailProgress: _trailCtrl.value),
              ),

              // Lottie wallet inside a styled container
              child!,
            ],
          );
        },
        child: _LottieWalletBox(
          boxSize:    boxSize,
          lottieCtrl: _lottieCtrl,
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Lottie wallet box
// ---------------------------------------------------------------------------
class _LottieWalletBox extends StatelessWidget {
  final double              boxSize;
  final AnimationController lottieCtrl;

  const _LottieWalletBox({
    required this.boxSize,
    required this.lottieCtrl,
  });

  @override
  Widget build(BuildContext context) {
    final radius = boxSize * 0.28;

    return Container(
      width:  boxSize,
      height: boxSize,
      decoration: BoxDecoration(
        gradient: AppColors.walletGradient,
        borderRadius: BorderRadius.circular(radius),
        boxShadow: [
          BoxShadow(
            color:      AppColors.primary.withOpacity(0.45),
            blurRadius: 24,
            offset:     const Offset(0, 8),
          ),
          BoxShadow(
            color:      AppColors.primary.withOpacity(0.20),
            blurRadius: 50,
            offset:     const Offset(0, 18),
          ),
        ],
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Inner highlight gloss
          Positioned(
            top: 0, left: 0, right: 0,
            height: boxSize * 0.45,
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.only(
                  topLeft:  Radius.circular(radius),
                  topRight: Radius.circular(radius),
                ),
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end:   Alignment.bottomCenter,
                  colors: [
                    Colors.white.withOpacity(0.13),
                    Colors.white.withOpacity(0.00),
                  ],
                ),
              ),
            ),
          ),

          // Lottie animation — fills the box with padding
          Padding(
            padding: EdgeInsets.all(boxSize * 0.10),
            child: Lottie.asset(
              'assets/animations/wallet_animation.json',
              controller: lottieCtrl,
              fit:        BoxFit.contain,
              onLoaded: (composition) {
                // Play once then loop from 10% onwards to skip intro
                lottieCtrl
                  ..duration = composition.duration
                  ..repeat(
                    min: 0.0,
                    max: 1.0,
                  );
              },
            ),
          ),

          // Rupee badge (keep it)
          Positioned(
            bottom: boxSize * 0.07,
            right:  boxSize * 0.07,
            child: _RupeeBadge(boxSize: boxSize),
          ),
        ],
      ),
    );
  }
}

class _RupeeBadge extends StatelessWidget {
  final double boxSize;
  const _RupeeBadge({required this.boxSize});

  @override
  Widget build(BuildContext context) {
    final badgeSize = boxSize * 0.28;
    return Container(
      width:  badgeSize,
      height: badgeSize,
      decoration: BoxDecoration(
        gradient: AppColors.rupeeBadgeGradient,
        shape:    BoxShape.circle,
        border: Border.all(
          color: Colors.white.withOpacity(0.55),
          width: 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color:      const Color(0xFFFFD700).withOpacity(0.45),
            blurRadius: 10,
            offset:     const Offset(0, 3),
          ),
        ],
      ),
      alignment: Alignment.center,
      child: Text(
        '₹',
        style: TextStyle(
          fontSize:   (boxSize * 0.13),
          fontWeight: FontWeight.w800,
          color:      Colors.white,
          height:     1.0,
        ),
      ),
    );
  }
}