// lib/screens/home_screen.dart
import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../data/app_data.dart';
import '../models/models.dart';
import '../providers/cart_provider.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';

class HomeScreen extends StatefulWidget {
  final Function(int) onNavigate;
  const HomeScreen({super.key, required this.onNavigate});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with TickerProviderStateMixin {
  late AnimationController _mandalaCtrl;
  late AnimationController _heroCtrl;
  late Animation<double> _heroFade;
  late Animation<Offset> _heroSlide;

  @override
  void initState() {
    super.initState();
    _mandalaCtrl = AnimationController(vsync: this, duration: const Duration(seconds: 60))..repeat();
    _heroCtrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 1000))..forward();
    _heroFade = CurvedAnimation(parent: _heroCtrl, curve: Curves.easeOut);
    _heroSlide = Tween<Offset>(begin: const Offset(0, 0.25), end: Offset.zero)
        .animate(CurvedAnimation(parent: _heroCtrl, curve: Curves.easeOutCubic));
  }

  @override
  void dispose() {
    _mandalaCtrl.dispose();
    _heroCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.cream,
      floatingActionButton: const CartFab(),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      body: CustomScrollView(
        slivers: [
          // ── Hero ──────────────────────────────────────────────────────────
          SliverAppBar(
            expandedHeight: 460,
            pinned: true,
            backgroundColor: AppColors.brownDark,
            automaticallyImplyLeading: false,
            title: Row(children: [
              const Text('🪔', style: TextStyle(fontSize: 22)),
              const SizedBox(width: 10),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text('अन्नपूर्णा',
                      style: GoogleFonts.notoSerif(
                          fontSize: 20, fontWeight: FontWeight.w700, color: AppColors.goldBright)),
                  Text('100% Pure Vegetarian Platform',
                      style: GoogleFonts.crimsonPro(
                          fontSize: 10, color: AppColors.saffronLight, letterSpacing: 1.5)),
                ],
              ),
            ]),
            actions: [
              IconButton(
                onPressed: () {},
                icon: const Icon(Icons.notifications_outlined, color: AppColors.goldBright),
              ),
              IconButton(
                onPressed: () {},
                icon: const Icon(Icons.location_on_outlined, color: AppColors.goldBright),
              ),
            ],
            flexibleSpace: FlexibleSpaceBar(background: _buildHero()),
          ),

          // ── Search bar ────────────────────────────────────────────────────
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 20, 16, 0),
              child: _SearchBarTap(onTap: () => widget.onNavigate(1)),
            ),
          ),

          // ── Quick Order Categories ────────────────────────────────────────
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 28, 16, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _SectionTitle(title: 'What are you ordering today?'),
                  const SizedBox(height: 16),
                  SizedBox(
                    height: 110,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: AppData.categories.length,
                      separatorBuilder: (_, __) => const SizedBox(width: 12),
                      itemBuilder: (_, i) {
                        final cat = AppData.categories[i];
                        return _CategoryChip(
                          emoji: cat['emoji']!,
                          name: cat['name']!,
                          count: cat['count']!,
                          onTap: () => widget.onNavigate(1),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),

          // ── ATC Trust Strip ───────────────────────────────────────────────
          SliverToBoxAdapter(
            child: Container(
              margin: const EdgeInsets.fromLTRB(16, 28, 16, 0),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                gradient: AppColors.darkTemple,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                children: [
                  Container(
                    width: 52, height: 52,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColors.gold.withOpacity(0.15),
                      border: Border.all(color: AppColors.gold.withOpacity(0.4)),
                    ),
                    child: const Center(child: Text('🛡️', style: TextStyle(fontSize: 24))),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Annapurna Trust Certified',
                            style: GoogleFonts.notoSerif(
                                fontSize: 15, fontWeight: FontWeight.w700, color: AppColors.goldBright)),
                        const SizedBox(height: 4),
                        Text('Every kitchen is physically inspected. Zero cross-contamination. Always.',
                            style: GoogleFonts.crimsonPro(
                                fontSize: 13, color: AppColors.cream.withOpacity(0.75), height: 1.4)),
                      ],
                    ),
                  ),
                  const Icon(Icons.chevron_right, color: AppColors.gold),
                ],
              ),
            ),
          ),

          // ── Today's Special ───────────────────────────────────────────────
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 32, 16, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _SectionTitle(title: "Today's Pure Picks"),
                      GestureDetector(
                        onTap: () => widget.onNavigate(1),
                        child: Text('See all',
                            style: GoogleFonts.crimsonPro(
                                fontSize: 14, color: AppColors.saffron, fontWeight: FontWeight.w600)),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                ],
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            sliver: SliverGrid(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 14,
                mainAxisSpacing: 14,
                childAspectRatio: 0.58,
              ),
              delegate: SliverChildBuilderDelegate(
                    (_, i) => FoodCard(food: AppData.foods[i]),
                childCount: 4,
              ),
            ),
          ),

          // ── Prasad Banner ─────────────────────────────────────────────────
          SliverToBoxAdapter(
            child: GestureDetector(
              onTap: () => widget.onNavigate(3),
              child: Container(
                margin: const EdgeInsets.fromLTRB(16, 28, 16, 0),
                height: 140,
                decoration: BoxDecoration(
                  gradient: AppColors.maroonTemple,
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(color: AppColors.gold.withOpacity(0.3)),
                ),
                child: Stack(
                  children: [
                    Positioned(
                      right: -20, top: -20,
                      child: Text('🛕', style: TextStyle(fontSize: 100, color: Colors.white.withOpacity(0.06))),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Text('🪔  प्रसाद & भोग', style: TextStyle(fontSize: 13, color: AppColors.goldBright)),
                          const SizedBox(height: 8),
                          Text('Order Sacred Prasad',
                              style: GoogleFonts.notoSerif(
                                  fontSize: 22, fontWeight: FontWeight.w800, color: AppColors.goldBright)),
                          const SizedBox(height: 6),
                          Text('Prepared by ATC Tier 3 Temple Kitchens',
                              style: GoogleFonts.crimsonPro(fontSize: 13, color: AppColors.saffronLight)),
                          const SizedBox(height: 12),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 7),
                            decoration: BoxDecoration(
                              gradient: AppColors.saffronGold,
                              borderRadius: BorderRadius.circular(30),
                            ),
                            child: Text('Explore Prasad →',
                                style: GoogleFonts.crimsonPro(
                                    fontSize: 13, fontWeight: FontWeight.w700, color: Colors.white)),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // ── Festival Reminder ─────────────────────────────────────────────
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 28, 16, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _SectionTitle(title: 'Upcoming Festivals'),
                      GestureDetector(
                        onTap: () => widget.onNavigate(2),
                        child: Text('View all',
                            style: GoogleFonts.crimsonPro(
                                fontSize: 14, color: AppColors.saffron, fontWeight: FontWeight.w600)),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  SizedBox(
                    height: 120,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: AppData.festivals.take(4).length,
                      separatorBuilder: (_, __) => const SizedBox(width: 12),
                      itemBuilder: (_, i) {
                        final f = AppData.festivals[i];
                        return GestureDetector(
                          onTap: () => widget.onNavigate(2),
                          child: Container(
                            width: 160,
                            padding: const EdgeInsets.all(14),
                            decoration: BoxDecoration(
                              color: AppColors.white,
                              borderRadius: BorderRadius.circular(18),
                              border: Border.all(color: AppColors.gold.withOpacity(0.2)),
                              boxShadow: [
                                BoxShadow(
                                  color: AppColors.saffron.withOpacity(0.08),
                                  blurRadius: 12,
                                ),
                              ],
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(f.emoji, style: const TextStyle(fontSize: 28)),
                                const SizedBox(height: 6),
                                Text(f.name,
                                    style: GoogleFonts.notoSerif(
                                        fontSize: 14, fontWeight: FontWeight.w700, color: AppColors.brownDark)),
                                const SizedBox(height: 3),
                                Text(f.dateStr,
                                    style: GoogleFonts.crimsonPro(
                                        fontSize: 11, color: AppColors.saffron),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),

          // ── Why Annapurna ─────────────────────────────────────────────────
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 32, 16, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _SectionTitle(title: 'Why Annapurna?'),
                  const SizedBox(height: 16),
                  ..._whyPoints.map((p) => _WhyCard(icon: p[0] as IconData, title: p[1] as String, desc: p[2] as String)),
                ],
              ),
            ),
          ),

          const SliverToBoxAdapter(child: SizedBox(height: 120)),
        ],
      ),
    );
  }

  Widget _buildHero() {
    return Stack(
      fit: StackFit.expand,
      children: [
        Container(decoration: const BoxDecoration(gradient: AppColors.darkTemple)),
        AnimatedBuilder(
          animation: _mandalaCtrl,
          builder: (_, __) => CustomPaint(
            painter: MandalaPainter(rotation: _mandalaCtrl.value * 2 * math.pi),
          ),
        ),
        // Floating diyas
        const Positioned(top: 90, left: 24, child: _FloatingDiya(delayMs: 0)),
        const Positioned(top: 140, right: 32, child: _FloatingDiya(delayMs: 700)),
        Positioned(
          bottom: 0, left: 0, right: 0,
          child: FadeTransition(
            opacity: _heroFade,
            child: SlideTransition(
              position: _heroSlide,
              child: Container(
                padding: const EdgeInsets.fromLTRB(24, 48, 24, 28),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter, end: Alignment.bottomCenter,
                    colors: [Colors.transparent, AppColors.brownDark.withOpacity(0.96)],
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 5),
                      decoration: BoxDecoration(
                        color: AppColors.gold.withOpacity(0.15),
                        border: Border.all(color: AppColors.gold.withOpacity(0.5)),
                        borderRadius: BorderRadius.circular(30),
                      ),
                      child: Text('🌿  India\'s First Devotional Food Platform',
                          style: GoogleFonts.crimsonPro(
                              fontSize: 12, color: AppColors.goldBright, letterSpacing: 0.8)),
                    ),
                    const SizedBox(height: 14),
                    Text('अन्नपूर्णा',
                        style: GoogleFonts.notoSerif(
                            fontSize: 54, fontWeight: FontWeight.w800,
                            color: AppColors.goldBright, height: 1)),
                    Text('Pure. Satvik. Delivered with Devotion.',
                        style: GoogleFonts.notoSerif(
                            fontSize: 15, color: AppColors.saffronLight,
                            fontStyle: FontStyle.italic)),
                    const SizedBox(height: 20),
                    // Stats row
                    Row(
                      children: AppData.stats.map((s) => Padding(
                        padding: const EdgeInsets.only(right: 24),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(s['num']!,
                                style: GoogleFonts.notoSerif(
                                    fontSize: 22, fontWeight: FontWeight.w800,
                                    color: AppColors.goldBright)),
                            Text(s['label']!,
                                style: GoogleFonts.crimsonPro(
                                    fontSize: 10, color: AppColors.saffronLight, letterSpacing: 0.8)),
                          ],
                        ),
                      )).toList(),
                    ),
                    const SizedBox(height: 20),
                    Row(
                      children: [
                        GradientButton(
                            label: '  Order Now', onTap: () => widget.onNavigate(1), height: 44, fontSize: 15),
                        const SizedBox(width: 12),
                        OutlinedButton(
                          onPressed: () => widget.onNavigate(3),
                          style: OutlinedButton.styleFrom(
                            foregroundColor: AppColors.goldBright,
                            side: const BorderSide(color: AppColors.gold),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(50)),
                            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 11),
                          ),
                          child: Text('🙏  Prasad',
                              style: GoogleFonts.crimsonPro(fontSize: 15, fontWeight: FontWeight.w600)),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  static const List<List<dynamic>> _whyPoints = [
    [Icons.verified_rounded,      'ATC Certified Kitchens',        'Every partner kitchen is physically inspected & certified before listing. No shortcuts, ever.'],
    [Icons.no_meals_rounded,      'Zero Cross-Contamination',      'Dedicated veg-only kitchens with separate utensils, storage & prep areas. Guaranteed.'],
    [Icons.calendar_today_rounded,'Festival-Aware Platform',       'We understand Navratri, Shravan, Paryushan & every fasting day. Your dietary needs are our priority.'],
    [Icons.local_shipping_rounded,'WhatsApp Order Tracking',       'Confirmations, updates & support directly on WhatsApp — the way you prefer to communicate.'],
  ];
}

class _SectionTitle extends StatelessWidget {
  final String title;
  const _SectionTitle({required this.title});

  @override
  Widget build(BuildContext context) => Text(title,
      style: GoogleFonts.notoSerif(
          fontSize: 19, fontWeight: FontWeight.w700, color: AppColors.brownDark));
}

class _CategoryChip extends StatelessWidget {
  final String emoji, name, count;
  final VoidCallback onTap;
  const _CategoryChip({required this.emoji, required this.name, required this.count, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 90,
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(18),
          boxShadow: [BoxShadow(color: AppColors.saffron.withOpacity(0.1), blurRadius: 12)],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(emoji, style: const TextStyle(fontSize: 32)),
            const SizedBox(height: 6),
            Text(name,
                textAlign: TextAlign.center,
                style: GoogleFonts.notoSerif(fontSize: 11, fontWeight: FontWeight.w600, color: AppColors.brownDark),
                maxLines: 2),
            const SizedBox(height: 2),
            Text(count, style: GoogleFonts.crimsonPro(fontSize: 10, color: AppColors.saffron)),
          ],
        ),
      ),
    );
  }
}

class _WhyCard extends StatelessWidget {
  final IconData icon;
  final String title, desc;
  const _WhyCard({required this.icon, required this.title, required this.desc});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.saffron.withOpacity(0.1)),
        boxShadow: [BoxShadow(color: AppColors.saffron.withOpacity(0.07), blurRadius: 14)],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 44, height: 44,
            decoration: BoxDecoration(
              gradient: AppColors.saffronGold,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: Colors.white, size: 22),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: GoogleFonts.notoSerif(
                        fontSize: 15, fontWeight: FontWeight.w700, color: AppColors.brownDark)),
                const SizedBox(height: 4),
                Text(desc,
                    style: GoogleFonts.crimsonPro(fontSize: 13, color: AppColors.brownMid, height: 1.5)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SearchBarTap extends StatelessWidget {
  final VoidCallback onTap;
  const _SearchBarTap({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(50),
          boxShadow: [BoxShadow(color: AppColors.saffron.withOpacity(0.12), blurRadius: 20)],
          border: Border.all(color: AppColors.creamDark),
        ),
        child: Row(
          children: [
            const Icon(Icons.search_rounded, color: AppColors.saffron, size: 20),
            const SizedBox(width: 10),
            Text('Search satvik meals, prasad, festival specials…',
                style: GoogleFonts.crimsonPro(fontSize: 14, color: AppColors.brownMid.withOpacity(0.6))),
          ],
        ),
      ),
    );
  }
}

class _FloatingDiya extends StatefulWidget {
  final int delayMs;
  const _FloatingDiya({required this.delayMs});
  @override
  State<_FloatingDiya> createState() => _FloatingDiyaState();
}

class _FloatingDiyaState extends State<_FloatingDiya> with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _anim;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 2000));
    _anim = Tween<double>(begin: 0, end: 1).animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeInOut));
    Future.delayed(Duration(milliseconds: widget.delayMs), () {
      if (mounted) _ctrl.repeat(reverse: true);
    });
  }

  @override
  void dispose() { _ctrl.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _anim,
      builder: (_, __) => Transform.translate(
        offset: Offset(0, -8 * _anim.value),
        child: Opacity(opacity: 0.6 + 0.4 * _anim.value,
            child: const Text('🪔', style: TextStyle(fontSize: 22))),
      ),
    );
  }
}