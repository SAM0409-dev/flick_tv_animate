import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/responsive_utils.dart';
import '../painters/wallet_glow_painter.dart';
import '../painters/particle_trail_painter.dart';

/// Enhanced wallet icon with glow effects and particle trails
class EnhancedWallet extends StatefulWidget {
  final Animation<double> scaleAnimation;
  final String rupeeSymbol;
  final VoidCallback? onAnimationComplete;

  const EnhancedWallet({
    super.key,
    required this.scaleAnimation,
    required this.rupeeSymbol,
    this.onAnimationComplete,
  });

  @override
  State<EnhancedWallet> createState() => _EnhancedWalletState();
}

class _EnhancedWalletState extends State<EnhancedWallet>
    with TickerProviderStateMixin {  // Changed from SingleTickerProviderStateMixin
  late AnimationController _pulseController;
  late AnimationController _trailController;
  late Animation<double> _pulseAnimation;
  late Animation<double> _glowAnimation;

  @override
  void initState() {
    super.initState();

    // Pulse animation for ongoing glow effect
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2000),
    )..repeat(reverse: true);

    // Particle trail controller
    _trailController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    );

    _pulseAnimation = Tween<double>(begin: 0.8, end: 1.2).animate(
      CurvedAnimation(
        parent: _pulseController,
        curve: Curves.easeInOut,
      ),
    );

    _glowAnimation = Tween<double>(begin: 0.3, end: 0.8).animate(
      CurvedAnimation(
        parent: _pulseController,
        curve: Curves.easeInOut,
      ),
    );

    // Start particle trail after main animation
    widget.scaleAnimation.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        _trailController.forward();
        widget.onAnimationComplete?.call();
      }
    });
  }

  @override
  void dispose() {
    _pulseController.dispose();
    _trailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final walletSize = ResponsiveUtils.walletSize(context);

    return AnimatedBuilder(
      animation: Listenable.merge([
        widget.scaleAnimation,
        _pulseAnimation,
        _trailController,
      ]),
      builder: (context, child) {
        final scale = widget.scaleAnimation.value;
        final pulse = _pulseAnimation.value;
        final glow = _glowAnimation.value;
        final trailProgress = _trailController.value;

        return Transform.scale(
          scale: scale,
          child: SizedBox(
            width: walletSize,
            height: walletSize,
            child: Stack(
              alignment: Alignment.center,
              children: [
                // Outer glow ring 1
                CustomPaint(
                  painter: WalletGlowPainter(
                    progress: pulse,
                    color: AppColors.primary.withOpacity(0.1),
                    radius: walletSize * 0.7,
                  ),
                  size: Size(walletSize, walletSize),
                ),

                // Outer glow ring 2
                CustomPaint(
                  painter: WalletGlowPainter(
                    progress: glow,
                    color: AppColors.primary.withOpacity(0.05),
                    radius: walletSize * 0.85,
                  ),
                  size: Size(walletSize, walletSize),
                ),

                // Particle trail effect
                if (trailProgress > 0)
                  CustomPaint(
                    painter: ParticleTrailPainter(
                      progress: trailProgress,
                      color: AppColors.primary,
                      center: Offset(walletSize / 2, walletSize / 2),
                    ),
                    size: Size(walletSize, walletSize),
                  ),

                // Main wallet container
                Container(
                  width: walletSize * 0.7,
                  height: walletSize * 0.7,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: RadialGradient(
                      colors: [
                        AppColors.primary.withOpacity(0.2 * pulse),
                        AppColors.primary.withOpacity(0.1 * pulse),
                        Colors.transparent,
                      ],
                      stops: const [0.0, 0.5, 1.0],
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.primary.withOpacity(0.3 * glow),
                        blurRadius: 40,
                        spreadRadius: 10,
                      ),
                      BoxShadow(
                        color: AppColors.primary.withOpacity(0.2 * glow),
                        blurRadius: 80,
                        spreadRadius: 20,
                      ),
                    ],
                  ),
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      // Wallet icon with gradient
                      ShaderMask(
                        shaderCallback: (bounds) {
                          return LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: [
                              Colors.white,
                              Colors.white.withOpacity(0.8),
                              AppColors.primary,
                            ],
                          ).createShader(bounds);
                        },
                        child: Icon(
                          Icons.account_balance_wallet_rounded,
                          size: walletSize * 0.35,
                          color: Colors.white,
                        ),
                      ),

                      // Rupee badge with enhanced styling
                      Positioned(
                        top: walletSize * 0.18,
                        right: walletSize * 0.12,
                        child: Container(
                          width: walletSize * 0.18,
                          height: walletSize * 0.18,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            gradient: LinearGradient(
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                              colors: [
                                AppColors.primary,
                                AppColors.primaryDark,
                              ],
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: AppColors.primary.withOpacity(0.6),
                                blurRadius: 8,
                                spreadRadius: 2,
                              ),
                            ],
                            border: Border.all(
                              color: Colors.white.withOpacity(0.3),
                              width: 1.5,
                            ),
                          ),
                          child: Center(
                            child: Text(
                              widget.rupeeSymbol,
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: walletSize * 0.1,
                                fontWeight: FontWeight.bold,
                                shadows: [
                                  Shadow(
                                    color: Colors.black.withOpacity(0.3),
                                    blurRadius: 4,
                                    offset: const Offset(1, 1),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}