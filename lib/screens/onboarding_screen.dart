// lib/screens/onboarding_screen.dart
import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';
import '../theme/app_constants.dart';
import '../widgets/common_widgets.dart';

// ─────────────────────────────────────────────────────────────────────────────
// Data for the two onboarding pages
// ─────────────────────────────────────────────────────────────────────────────
class _OnboardingPage {
  final String emoji;
  final String title;
  final String titleSanskrit;
  final String subtitle;
  final List<String> highlights;
  final LinearGradient gradient;

  const _OnboardingPage({
    required this.emoji,
    required this.title,
    required this.titleSanskrit,
    required this.subtitle,
    required this.highlights,
    required this.gradient,
  });
}

const _pages = [
  _OnboardingPage(
    emoji: '🌿',
    title: 'Pure. Satvik. Trusted.',
    titleSanskrit: 'शुद्ध • सात्विक • विश्वसनीय',
    subtitle:
    'India\'s first platform built exclusively for devotion-driven vegetarians. '
        'Every kitchen is ATC-certified — zero cross-contamination, ever.',
    highlights: [
      '🌿  100% Pure Vegetarian — no exceptions',
      '🛕  ATC-Certified temple kitchens',
      '🕉️  Satvik · Jain · Vrat · Prasad options',
    ],
    gradient: AppColors.darkTemple,
  ),
  _OnboardingPage(
    emoji: '🛕',
    title: 'Prasad. Bhog. Delivered.',
    titleSanskrit: 'प्रसाद • भोग • डिलीवरी',
    subtitle:
    'Order ritual-pure prasad for your deity, advance-book festival menus, '
        'and arrange bhog for your puja — all in one sacred space.',
    highlights: [
      '🪔  36-item bhog platters',
      '🎋  Festival calendar & advance booking',
      '🙏  Deity-specific prasad preparations',
    ],
    gradient: AppColors.maroonTemple,
  ),
];

// ─────────────────────────────────────────────────────────────────────────────
// Widget
// ─────────────────────────────────────────────────────────────────────────────
class OnboardingScreen extends StatefulWidget {
  /// pageIndex 0 → first page, 1 → second page.
  /// The screen manages internal page state; pageIndex is just the start page.
  final int pageIndex;

  const OnboardingScreen({super.key, required this.pageIndex});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen>
    with TickerProviderStateMixin {
  late PageController _pageCtrl;
  late AnimationController _mandalaCtrl;
  late AnimationController _contentCtrl;
  late Animation<double> _contentFade;
  late Animation<Offset> _contentSlide;

  int _currentPage = 0;

  @override
  void initState() {
    super.initState();
    _currentPage = widget.pageIndex;
    _pageCtrl = PageController(initialPage: widget.pageIndex);

    _mandalaCtrl = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 40),
    )..repeat();

    _contentCtrl = AnimationController(
      vsync: this,
      duration: AppDuration.slow,
    )..forward();

    _contentFade = CurvedAnimation(
      parent: _contentCtrl,
      curve: Curves.easeOut,
    );
    _contentSlide = Tween<Offset>(
      begin: const Offset(0, 0.25),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _contentCtrl, curve: Curves.easeOutCubic));
  }

  @override
  void dispose() {
    _pageCtrl.dispose();
    _mandalaCtrl.dispose();
    _contentCtrl.dispose();
    super.dispose();
  }

  void _next() {
    if (_currentPage < _pages.length - 1) {
      _pageCtrl.nextPage(
        duration: AppDuration.normal,
        curve: Curves.easeInOut,
      );
    } else {
      Navigator.pushReplacementNamed(context, AppRoutes.onboardingAuth);
    }
  }

  void _skip() =>
      Navigator.pushReplacementNamed(context, AppRoutes.onboardingAuth);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Full-screen pager
          PageView.builder(
            controller: _pageCtrl,
            itemCount: _pages.length,
            onPageChanged: (i) {
              setState(() => _currentPage = i);
              _contentCtrl
                ..reset()
                ..forward();
            },
            itemBuilder: (_, i) => _PageView(
              page: _pages[i],
              mandalaCtrl: _mandalaCtrl,
              contentFade: _contentFade,
              contentSlide: _contentSlide,
            ),
          ),

          // Top skip
          SafeArea(
            child: Align(
              alignment: Alignment.topRight,
              child: TextButton(
                onPressed: _skip,
                child: Text(
                  'Skip',
                  style: GoogleFonts.crimsonPro(
                    fontSize: 16,
                    color: AppColors.saffronLight,
                    letterSpacing: 0.5,
                  ),
                ),
              ),
            ),
          ),

          // Bottom controls
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: SafeArea(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(28, 0, 28, 24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Dots
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(
                        _pages.length,
                            (i) => AnimatedContainer(
                          duration: AppDuration.fast,
                          margin: const EdgeInsets.symmetric(horizontal: 4),
                          width: i == _currentPage ? 24 : 8,
                          height: 8,
                          decoration: BoxDecoration(
                            color: i == _currentPage
                                ? AppColors.gold
                                : AppColors.gold.withOpacity(0.3),
                            borderRadius: BorderRadius.circular(4),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),
                    // Next / Get Started
                    GradientButton(
                      label: _currentPage < _pages.length - 1
                          ? 'Next  →'
                          : '🙏  Get Started',
                      width: double.infinity,
                      onTap: _next,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Single page content
// ─────────────────────────────────────────────────────────────────────────────
class _PageView extends StatelessWidget {
  final _OnboardingPage page;
  final AnimationController mandalaCtrl;
  final Animation<double> contentFade;
  final Animation<Offset> contentSlide;

  const _PageView({
    required this.page,
    required this.mandalaCtrl,
    required this.contentFade,
    required this.contentSlide,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(gradient: page.gradient),
      child: Stack(
        fit: StackFit.expand,
        children: [
          // Mandala background
          Positioned.fill(
            child: AnimatedBuilder(
              animation: mandalaCtrl,
              builder: (_, __) => CustomPaint(
                painter: MandalaPainter(
                  rotation: mandalaCtrl.value * 2 * math.pi,
                ),
              ),
            ),
          ),

          // Content
          SafeArea(
            child: FadeTransition(
              opacity: contentFade,
              child: SlideTransition(
                position: contentSlide,
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(28, 60, 28, 140),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Big emoji
                      Center(
                        child: Container(
                          width: 120,
                          height: 120,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: AppColors.gold.withOpacity(0.12),
                            border: Border.all(
                              color: AppColors.gold.withOpacity(0.3),
                              width: 1.5,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: AppColors.gold.withOpacity(0.25),
                                blurRadius: 40,
                                spreadRadius: 8,
                              ),
                            ],
                          ),
                          child: Center(
                            child: Text(
                              page.emoji,
                              style: const TextStyle(fontSize: 56),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 40),

                      // Sanskrit subtitle
                      Text(
                        page.titleSanskrit,
                        style: GoogleFonts.notoSerif(
                          fontSize: 14,
                          color: AppColors.gold,
                          fontStyle: FontStyle.italic,
                          letterSpacing: 1,
                        ),
                      ),
                      const SizedBox(height: 10),

                      // Main title
                      Text(
                        page.title,
                        style: GoogleFonts.notoSerif(
                          fontSize: 34,
                          fontWeight: FontWeight.w800,
                          color: AppColors.goldBright,
                          height: 1.15,
                        ),
                      ),
                      const SizedBox(height: 20),

                      // Body
                      Text(
                        page.subtitle,
                        style: GoogleFonts.crimsonPro(
                          fontSize: 17,
                          color: AppColors.cream.withOpacity(0.82),
                          height: 1.75,
                        ),
                      ),
                      const SizedBox(height: 32),

                      // Highlight chips
                      ...page.highlights.map(
                            (h) => Container(
                          margin: const EdgeInsets.only(bottom: 10),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 12,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.06),
                            borderRadius: BorderRadius.circular(AppRadius.lg),
                            border: Border.all(
                              color: AppColors.gold.withOpacity(0.22),
                            ),
                          ),
                          child: Text(
                            h,
                            style: GoogleFonts.crimsonPro(
                              fontSize: 15,
                              color: AppColors.cream.withOpacity(0.9),
                              height: 1.4,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}