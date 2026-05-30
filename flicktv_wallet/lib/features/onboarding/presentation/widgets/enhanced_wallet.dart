import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/constants/animation_durations.dart';
import '../../../../core/utils/responsive_utils.dart';
import '../painters/wallet_glow_painter.dart';
import '../painters/particle_trail_painter.dart';

/// Full wallet widget: glow rings + particle trail + pulse + gradient icon.
/// Manages its own two AnimationControllers (pulse + trail).
class EnhancedWallet extends StatefulWidget {
  const EnhancedWallet({super.key});

  @override
  State<EnhancedWallet> createState() => _EnhancedWalletState();
}

class _EnhancedWalletState extends State<EnhancedWallet>
    with TickerProviderStateMixin {
  late final AnimationController _pulseCtrl;
  late final AnimationController _trailCtrl;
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

    _pulse = Tween<double>(begin: 0.0, end: 1.0).animate(_pulseCtrl);
  }

  @override
  void dispose() {
    _pulseCtrl.dispose();
    _trailCtrl.dispose();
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
              // ── Ambient radial glow ──────────────────────────────────
              Container(
                width:  boxSize * 1.1,
                height: boxSize * 1.1,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.primary
                          .withOpacity(0.12 + 0.12 * _pulse.value),
                      blurRadius: 50.0 + 25.0 * _pulse.value,
                      spreadRadius: 8.0 + 6.0 * _pulse.value,
                    ),
                  ],
                ),
              ),

              // ── Glow rings ───────────────────────────────────────────
              CustomPaint(
                size: Size(containerSize, containerSize),
                painter: WalletGlowPainter(pulseValue: _pulse.value),
              ),

              // ── Particle trail ───────────────────────────────────────
              CustomPaint(
                size: Size(containerSize, containerSize),
                painter: ParticleTrailPainter(
                    trailProgress: _trailCtrl.value),
              ),

              // ── Wallet icon box ──────────────────────────────────────
              child!,
            ],
          );
        },
        child: _WalletIconBox(boxSize: boxSize),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Wallet icon box — const-friendly inner widget
// ---------------------------------------------------------------------------
class _WalletIconBox extends StatelessWidget {
  final double boxSize;
  const _WalletIconBox({required this.boxSize});

  @override
  Widget build(BuildContext context) {
    final badgeSize  = boxSize * 0.28;
    final iconSize   = boxSize * 0.50;
    final badgeFont  = (boxSize * 0.13).sp;
    final radius     = boxSize * 0.28;

    return Container(
      width:  boxSize,
      height: boxSize,
      decoration: BoxDecoration(
        gradient: AppColors.walletGradient,
        borderRadius: BorderRadius.circular(radius),
        boxShadow: [
          BoxShadow(
            color:       AppColors.primary.withOpacity(0.45),
            blurRadius:  24,
            offset:      const Offset(0, 8),
          ),
          BoxShadow(
            color:       AppColors.primary.withOpacity(0.20),
            blurRadius:  50,
            offset:      const Offset(0, 18),
          ),
        ],
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Subtle inner highlight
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
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.white.withOpacity(0.12),
                    Colors.white.withOpacity(0.00),
                  ],
                ),
              ),
            ),
          ),

          // Wallet icon
          Icon(
            Icons.account_balance_wallet_rounded,
            size:  iconSize,
            color: Colors.white.withOpacity(0.95),
          ),

          // Rupee badge
          Positioned(
            bottom: boxSize * 0.08,
            right:  boxSize * 0.08,
            child: Container(
              width:  badgeSize,
              height: badgeSize,
              decoration: BoxDecoration(
                gradient: AppColors.rupeeBadgeGradient,
                shape: BoxShape.circle,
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
                  fontSize:   badgeFont,
                  fontWeight: FontWeight.w800,
                  color:      Colors.white,
                  height:     1.0,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
