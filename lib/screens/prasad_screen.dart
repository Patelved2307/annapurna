// lib/screens/prasad_screen.dart
import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../data/app_data.dart';
import '../models/models.dart';
import '../providers/cart_provider.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';

class PrasadScreen extends StatefulWidget {
  const PrasadScreen({super.key});
  @override
  State<PrasadScreen> createState() => _PrasadScreenState();
}

class _PrasadScreenState extends State<PrasadScreen> with TickerProviderStateMixin {
  late AnimationController _ringCtrl;
  late AnimationController _glowCtrl;
  late Animation<double> _glowAnim;

  static const _deities = [
    ['🐘', 'Ganesha'], ['🦚', 'Krishna'], ['🔱', 'Shiva'],
    ['🌺', 'Durga'],   ['🪷', 'Lakshmi'], ['🕉️', 'Vishnu'],
    ['🌿', 'Hanuman'], ['🔥', 'Ram'],
  ];

  @override
  void initState() {
    super.initState();
    _ringCtrl = AnimationController(vsync: this, duration: const Duration(seconds: 20))..repeat();
    _glowCtrl = AnimationController(vsync: this, duration: const Duration(seconds: 2))..repeat(reverse: true);
    _glowAnim = Tween<double>(begin: 0.5, end: 1.0).animate(
        CurvedAnimation(parent: _glowCtrl, curve: Curves.easeInOut));
  }

  @override
  void dispose() { _ringCtrl.dispose(); _glowCtrl.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.creamDark,
      floatingActionButton: const CartFab(),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      body: CustomScrollView(
        slivers: [
          // ── Hero ────────────────────────────────────────────────────────
          SliverAppBar(
            pinned: true,
            expandedHeight: 280,
            backgroundColor: AppColors.brownDark,
            automaticallyImplyLeading: false,
            title: Text('Prasad & Bhog',
                style: GoogleFonts.notoSerif(
                    fontSize: 20, fontWeight: FontWeight.w700, color: AppColors.goldBright)),
            flexibleSpace: FlexibleSpaceBar(background: _buildHero()),
          ),

          // ── Purity Promise ───────────────────────────────────────────────
          SliverToBoxAdapter(
            child: Container(
              margin: const EdgeInsets.fromLTRB(16, 20, 16, 0),
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                gradient: AppColors.darkTemple,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: AppColors.gold.withOpacity(0.3)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(children: [
                    const Icon(Icons.verified_rounded, color: AppColors.gold, size: 22),
                    const SizedBox(width: 8),
                    Text('Sacred Preparation Promise',
                        style: GoogleFonts.notoSerif(
                            fontSize: 15, fontWeight: FontWeight.w700, color: AppColors.goldBright)),
                  ]),
                  const SizedBox(height: 10),
                  Text('All prasad is prepared by ATC Tier 3 Temple-certified kitchens with complete ritual purity — no leather footwear, clean attire, traditional ingredients, and zero onion-garlic.',
                      style: GoogleFonts.crimsonPro(
                          fontSize: 13, color: AppColors.cream.withOpacity(0.8), height: 1.5)),
                  const SizedBox(height: 14),
                  Wrap(spacing: 8, runSpacing: 6, children: [
                    DietaryBadge(label: DietaryLabel.satvik),
                    DietaryBadge(label: DietaryLabel.prasad),
                    DietaryBadge(label: DietaryLabel.nonog),
                  ]),
                ],
              ),
            ),
          ),

          // ── Prasad Catalogue ─────────────────────────────────────────────
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 28, 0, 14),
              child: Text('Sacred Prasad Catalogue',
                  style: GoogleFonts.notoSerif(
                      fontSize: 19, fontWeight: FontWeight.w700, color: AppColors.brownDark)),
            ),
          ),
          SliverList(
            delegate: SliverChildBuilderDelegate(
                  (_, i) => _PrasadCard(item: AppData.prasadItems[i]),
              childCount: AppData.prasadItems.length,
            ),
          ),

          // ── Deity Selector ───────────────────────────────────────────────
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 28, 16, 14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const GoldDivider(),
                  const SizedBox(height: 24),
                  Text('Order Bhog by Deity',
                      style: GoogleFonts.notoSerif(
                          fontSize: 19, fontWeight: FontWeight.w700, color: AppColors.brownDark)),
                  const SizedBox(height: 6),
                  Text('We prepare bhog following authentic traditions for each deity.',
                      style: GoogleFonts.crimsonPro(fontSize: 14, color: AppColors.brownMid)),
                  const SizedBox(height: 18),
                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 4, crossAxisSpacing: 10, mainAxisSpacing: 10, childAspectRatio: 0.9),
                    itemCount: _deities.length,
                    itemBuilder: (_, i) => _DeityTile(
                        emoji: _deities[i][0], name: _deities[i][1]),
                  ),
                  const SizedBox(height: 28),
                  // Ceremony packages CTA
                  Container(
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: AppColors.saffron.withOpacity(0.2)),
                      boxShadow: [BoxShadow(color: AppColors.saffron.withOpacity(0.08), blurRadius: 16)],
                    ),
                    child: Row(children: [
                      Container(
                        width: 52, height: 52,
                        decoration: BoxDecoration(gradient: AppColors.saffronGold, borderRadius: BorderRadius.circular(14)),
                        child: const Icon(Icons.home_filled, color: Colors.white, size: 26),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                          Text('Ceremony & Pooja Packages',
                              style: GoogleFonts.notoSerif(
                                  fontSize: 15, fontWeight: FontWeight.w700, color: AppColors.brownDark)),
                          const SizedBox(height: 4),
                          Text('Satyanarayan Katha, Griha Pravesh, Annaprashan & more.',
                              style: GoogleFonts.crimsonPro(fontSize: 12, color: AppColors.brownMid, height: 1.4)),
                        ]),
                      ),
                      const Icon(Icons.chevron_right, color: AppColors.saffron),
                    ]),
                  ),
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
    return Stack(fit: StackFit.expand, children: [
      Container(
        decoration: BoxDecoration(
          gradient: RadialGradient(
            center: Alignment.center, radius: 1,
            colors: [const Color(0xFF5A1E0E), AppColors.brownDark],
          ),
        ),
      ),
      Center(
        child: AnimatedBuilder(
          animation: _ringCtrl,
          builder: (_, __) => Stack(alignment: Alignment.center, children: [
            ...List.generate(3, (i) => Transform.rotate(
              angle: _ringCtrl.value * 2 * math.pi * (i % 2 == 0 ? 1 : -1),
              child: Container(
                width: 120.0 + i * 60, height: 120.0 + i * 60,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.gold.withOpacity(0.18 - i * 0.04), width: 1),
                ),
              ),
            )),
            AnimatedBuilder(
              animation: _glowAnim,
              builder: (_, __) => Container(
                width: 90, height: 90,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  boxShadow: [BoxShadow(
                    color: AppColors.gold.withOpacity(0.3 * _glowAnim.value),
                    blurRadius: 40, spreadRadius: 8,
                  )],
                ),
                child: const Center(child: Text('🙏', style: TextStyle(fontSize: 52))),
              ),
            ),
          ]),
        ),
      ),
      Positioned(
        bottom: 18, left: 0, right: 0,
        child: Text('Prepared with Complete Ritual Purity',
            textAlign: TextAlign.center,
            style: GoogleFonts.notoSerif(
                fontSize: 15, fontWeight: FontWeight.w600,
                color: AppColors.goldBright, fontStyle: FontStyle.italic)),
      ),
    ]);
  }
}

// ── Prasad Card ──────────────────────────────────────────────────────────────
class _PrasadCard extends StatelessWidget {
  final PrasadItem item;
  const _PrasadCard({required this.item});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 0, 16, 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(color: AppColors.saffron.withOpacity(0.08), blurRadius: 16)],
        border: Border.all(color: AppColors.saffron.withOpacity(0.1)),
      ),
      child: Row(children: [
        Container(
          width: 64, height: 64,
          decoration: BoxDecoration(
            gradient: LinearGradient(colors: [AppColors.creamDark, AppColors.cream]),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppColors.gold.withOpacity(0.3)),
          ),
          child: Center(child: Text(item.emoji, style: const TextStyle(fontSize: 32))),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(item.name,
                style: GoogleFonts.notoSerif(
                    fontSize: 15, fontWeight: FontWeight.w700, color: AppColors.brownDark)),
            const SizedBox(height: 3),
            Text(item.description,
                style: GoogleFonts.crimsonPro(fontSize: 12, color: AppColors.brownMid, height: 1.4)),
            const SizedBox(height: 6),
            Row(children: [
              const Icon(Icons.volunteer_activism, size: 12, color: AppColors.saffron),
              const SizedBox(width: 4),
              Text(item.deity,
                  style: GoogleFonts.crimsonPro(
                      fontSize: 12, color: AppColors.saffron, fontWeight: FontWeight.w600)),
            ]),
          ]),
        ),
        const SizedBox(width: 10),
        Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
          Text('₹${item.price.toInt()}',
              style: GoogleFonts.notoSerif(
                  fontSize: 20, fontWeight: FontWeight.w800, color: AppColors.brownDark)),
          const SizedBox(height: 8),
          GestureDetector(
            onTap: () => _addToCart(context),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              decoration: BoxDecoration(
                gradient: AppColors.saffronGold,
                borderRadius: BorderRadius.circular(50),
                boxShadow: [BoxShadow(color: AppColors.saffron.withOpacity(0.35), blurRadius: 10)],
              ),
              child: Text('+ Add',
                  style: GoogleFonts.crimsonPro(
                      fontSize: 13, fontWeight: FontWeight.w700, color: Colors.white)),
            ),
          ),
        ]),
      ]),
    );
  }

  void _addToCart(BuildContext context) {
    final food = FoodItem(
      id: 'prasad_${item.name.replaceAll(' ', '_')}',
      name: item.name,
      kitchen: 'Annapurna Prasad Kitchen',
      price: item.price,
      emoji: item.emoji,
      labels: [DietaryLabel.satvik, DietaryLabel.prasad, DietaryLabel.nonog],
      rating: 5.0,
      totalOrders: 0,
      kitchenTier: ATCTier.tier3,
    );
    context.read<CartProvider>().addItem(food);
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text('🙏 ${item.name} added to your order',
          style: GoogleFonts.crimsonPro(color: AppColors.goldBright, fontSize: 15)),
      backgroundColor: AppColors.brownDark,
      behavior: SnackBarBehavior.floating,
      duration: const Duration(seconds: 2),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    ));
  }
}

// ── Deity Tile ───────────────────────────────────────────────────────────────
class _DeityTile extends StatelessWidget {
  final String emoji, name;
  const _DeityTile({required this.emoji, required this.name});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text('$emoji $name bhog catalogue coming soon!',
            style: GoogleFonts.crimsonPro(color: AppColors.goldBright, fontSize: 14)),
        backgroundColor: AppColors.brownDark,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      )),
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [BoxShadow(color: AppColors.saffron.withOpacity(0.08), blurRadius: 10)],
          border: Border.all(color: AppColors.saffron.withOpacity(0.12)),
        ),
        child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          Text(emoji, style: const TextStyle(fontSize: 24)),
          const SizedBox(height: 5),
          Text(name,
              textAlign: TextAlign.center,
              style: GoogleFonts.notoSerif(fontSize: 10, fontWeight: FontWeight.w600, color: AppColors.brownDark)),
        ]),
      ),
    );
  }
}