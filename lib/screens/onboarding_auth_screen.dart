// lib/screens/onboarding_auth_screen.dart
import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';
import '../theme/app_constants.dart';
import '../widgets/common_widgets.dart';

/// The "auth gateway" screen shown after onboarding.
/// Lets users choose: Sign Up, Log In, or continue as Guest.
class OnboardingAuthScreen extends StatefulWidget {
  const OnboardingAuthScreen({super.key});

  @override
  State<OnboardingAuthScreen> createState() => _OnboardingAuthScreenState();
}

class _OnboardingAuthScreenState extends State<OnboardingAuthScreen>
    with TickerProviderStateMixin {
  late AnimationController _mandalaCtrl;
  late AnimationController _fadeCtrl;
  late Animation<double> _fade;
  late Animation<Offset> _slide;

  @override
  void initState() {
    super.initState();

    _mandalaCtrl = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 50),
    )..repeat();

    _fadeCtrl = AnimationController(
      vsync: this,
      duration: AppDuration.slow,
    )..forward();

    _fade = CurvedAnimation(parent: _fadeCtrl, curve: Curves.easeOut);
    _slide = Tween<Offset>(
      begin: const Offset(0, 0.2),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _fadeCtrl, curve: Curves.easeOutCubic));
  }

  @override
  void dispose() {
    _mandalaCtrl.dispose();
    _fadeCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(gradient: AppColors.darkTemple),
        child: Stack(
          fit: StackFit.expand,
          children: [
            // Rotating mandala
            AnimatedBuilder(
              animation: _mandalaCtrl,
              builder: (_, __) => CustomPaint(
                painter: MandalaPainter(
                  rotation: _mandalaCtrl.value * 2 * math.pi,
                ),
              ),
            ),

            SafeArea(
              child: FadeTransition(
                opacity: _fade,
                child: SlideTransition(
                  position: _slide,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 28),
                    child: Column(
                      children: [
                        const Spacer(flex: 2),

                        // Diya
                        Container(
                          width: 100,
                          height: 100,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: AppColors.gold.withOpacity(0.1),
                            boxShadow: [
                              BoxShadow(
                                color: AppColors.gold.withOpacity(0.35),
                                blurRadius: 50,
                                spreadRadius: 10,
                              ),
                            ],
                          ),
                          child: const Center(
                            child: Text('🪔',
                                style: TextStyle(fontSize: 52)),
                          ),
                        ),
                        const SizedBox(height: 28),

                        // Title
                        Text(
                          'अन्नपूर्णा',
                          style: GoogleFonts.notoSerif(
                            fontSize: 46,
                            fontWeight: FontWeight.w800,
                            color: AppColors.goldBright,
                            height: 1,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          'Where Devotion Meets Delivery',
                          textAlign: TextAlign.center,
                          style: GoogleFonts.notoSerif(
                            fontSize: 16,
                            color: AppColors.cream.withOpacity(0.7),
                            fontStyle: FontStyle.italic,
                          ),
                        ),

                        const Spacer(flex: 3),

                        // Buttons
                        GradientButton(
                          label: '🙏  Create Account',
                          width: double.infinity,
                          onTap: () => Navigator.pushNamed(
                              context, AppRoutes.signup),
                        ),
                        const SizedBox(height: 14),

                        _OutlineButton(
                          label: 'Log In',
                          onTap: () => Navigator.pushNamed(
                              context, AppRoutes.login),
                        ),
                        const SizedBox(height: 20),

                        // Divider
                        Row(children: [
                          Expanded(
                            child: Divider(
                              color: AppColors.gold.withOpacity(0.25),
                            ),
                          ),
                          Padding(
                            padding:
                            const EdgeInsets.symmetric(horizontal: 14),
                            child: Text(
                              'or',
                              style: GoogleFonts.crimsonPro(
                                fontSize: 14,
                                color: AppColors.cream.withOpacity(0.4),
                              ),
                            ),
                          ),
                          Expanded(
                            child: Divider(
                              color: AppColors.gold.withOpacity(0.25),
                            ),
                          ),
                        ]),
                        const SizedBox(height: 20),

                        // Social buttons
                        Row(
                          children: [
                            Expanded(
                              child: _SocialButton(
                                emoji: '🔵',
                                label: 'Google',
                                onTap: () => Navigator.pushReplacementNamed(
                                    context, AppRoutes.home),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: _SocialButton(
                                emoji: '📱',
                                label: 'Phone',
                                onTap: () => Navigator.pushNamed(
                                    context, AppRoutes.login),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 20),

                        // Guest
                        TextButton(
                          onPressed: () => Navigator.pushReplacementNamed(
                              context, AppRoutes.home),
                          child: Text(
                            'Continue as Guest  →',
                            style: GoogleFonts.crimsonPro(
                              fontSize: 15,
                              color: AppColors.cream.withOpacity(0.45),
                              decoration: TextDecoration.underline,
                              decorationColor:
                              AppColors.cream.withOpacity(0.25),
                            ),
                          ),
                        ),

                        const Spacer(flex: 1),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─── helpers ─────────────────────────────────────────────────────────────────

class _OutlineButton extends StatelessWidget {
  final String label;
  final VoidCallback onTap;
  const _OutlineButton({required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        height: 52,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(AppRadius.pill),
          border: Border.all(color: AppColors.gold, width: 1.5),
        ),
        alignment: Alignment.center,
        child: Text(
          label,
          style: GoogleFonts.crimsonPro(
            fontSize: 17,
            fontWeight: FontWeight.w600,
            color: AppColors.goldBright,
            letterSpacing: 0.5,
          ),
        ),
      ),
    );
  }
}

class _SocialButton extends StatelessWidget {
  final String emoji;
  final String label;
  final VoidCallback onTap;
  const _SocialButton({
    required this.emoji,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 48,
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.07),
          borderRadius: BorderRadius.circular(AppRadius.lg),
          border: Border.all(color: AppColors.gold.withOpacity(0.2)),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(emoji, style: const TextStyle(fontSize: 18)),
            const SizedBox(width: 8),
            Text(
              label,
              style: GoogleFonts.crimsonPro(
                fontSize: 15,
                fontWeight: FontWeight.w600,
                color: AppColors.cream.withOpacity(0.85),
              ),
            ),
          ],
        ),
      ),
    );
  }
}