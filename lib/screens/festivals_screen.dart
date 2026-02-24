// lib/screens/festivals_screen.dart
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../data/app_data.dart';
import '../models/models.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';

class FestivalsScreen extends StatelessWidget {
  const FestivalsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.brownDark,
      floatingActionButton: const CartFab(),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      body: CustomScrollView(
        slivers: [
          // ── AppBar ───────────────────────────────────────────────────────
          SliverAppBar(
            pinned: true,
            expandedHeight: 200,
            backgroundColor: AppColors.brownDark,
            automaticallyImplyLeading: false,
            flexibleSpace: FlexibleSpaceBar(
              background: _FestivalHeroHeader(),
            ),
            title: Text('Festival Calendar',
                style: GoogleFonts.notoSerif(
                    fontSize: 20, fontWeight: FontWeight.w700, color: AppColors.goldBright)),
          ),

          // ── Advance Booking Notice ────────────────────────────────────────
          SliverToBoxAdapter(
            child: Container(
              margin: const EdgeInsets.fromLTRB(16, 20, 16, 0),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.gold.withOpacity(0.1),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: AppColors.gold.withOpacity(0.3)),
              ),
              child: Row(
                children: [
                  const Icon(Icons.calendar_month_rounded, color: AppColors.gold, size: 28),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Advance Booking Available',
                            style: GoogleFonts.notoSerif(
                                fontSize: 14, fontWeight: FontWeight.w700, color: AppColors.goldBright)),
                        const SizedBox(height: 3),
                        Text('Book your festival menus 2–4 weeks ahead. Bhog & ceremony catering requires prior scheduling.',
                            style: GoogleFonts.crimsonPro(
                                fontSize: 12, color: AppColors.cream.withOpacity(0.7), height: 1.4)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          // ── Festival List ────────────────────────────────────────────────
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(16, 20, 16, 0),
            sliver: SliverList(
              delegate: SliverChildBuilderDelegate(
                    (_, i) => _FestivalCard(festival: AppData.festivals[i]),
                childCount: AppData.festivals.length,
              ),
            ),
          ),

          // ── Vrat-Friendly Featured ────────────────────────────────────────
          SliverToBoxAdapter(
            child: Container(
              color: AppColors.cream,
              padding: const EdgeInsets.fromLTRB(16, 28, 16, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Navratri & Vrat Special Items',
                      style: GoogleFonts.notoSerif(
                          fontSize: 19, fontWeight: FontWeight.w700, color: AppColors.brownDark)),
                  const SizedBox(height: 4),
                  Text('Vrat-friendly, grain-free preparations from certified kitchens.',
                      style: GoogleFonts.crimsonPro(fontSize: 14, color: AppColors.brownMid)),
                  const SizedBox(height: 16),
                ],
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 0),
            sliver: SliverGrid(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2, crossAxisSpacing: 14, mainAxisSpacing: 14, childAspectRatio: 0.58),
              delegate: SliverChildBuilderDelegate(
                    (_, i) {
                  final items = AppData.foods.where((f) =>
                  f.labels.contains(DietaryLabel.vrat) ||
                      f.labels.contains(DietaryLabel.satvik)).toList();
                  return FoodCard(food: items[i % items.length]);
                },
                childCount: AppData.foods.where((f) =>
                f.labels.contains(DietaryLabel.vrat) || f.labels.contains(DietaryLabel.satvik)).length,
              ),
            ),
          ),

          const SliverToBoxAdapter(child: SizedBox(height: 120)),
        ],
      ),
    );
  }
}

class _FestivalHeroHeader extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(gradient: AppColors.maroonTemple),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const SizedBox(height: 50),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: ['🪔', '🌺', '🙏', '🌺', '🪔'].map((e) =>
                  Padding(padding: const EdgeInsets.symmetric(horizontal: 6),
                      child: Text(e, style: const TextStyle(fontSize: 26)))).toList(),
            ),
            const SizedBox(height: 12),
            Text('Celebrate with Authentic Purity',
                style: GoogleFonts.notoSerif(
                    fontSize: 18, fontWeight: FontWeight.w700, color: AppColors.goldBright)),
            const SizedBox(height: 6),
            Text('Ritual-pure menus for every sacred occasion',
                style: GoogleFonts.crimsonPro(
                    fontSize: 13, color: AppColors.saffronLight, fontStyle: FontStyle.italic)),
          ],
        ),
      ),
    );
  }
}

class _FestivalCard extends StatefulWidget {
  final Festival festival;
  const _FestivalCard({required this.festival});

  @override
  State<_FestivalCard> createState() => _FestivalCardState();
}

class _FestivalCardState extends State<_FestivalCard> {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    final f = widget.festival;
    return GestureDetector(
      onTap: () => setState(() => _expanded = !_expanded),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: _expanded ? AppColors.gold.withOpacity(0.08) : Colors.white.withOpacity(0.04),
          border: Border.all(
              color: _expanded ? AppColors.gold : AppColors.gold.withOpacity(0.18)),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 58, height: 58,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.gold.withOpacity(0.1),
                    border: Border.all(color: AppColors.gold.withOpacity(0.3)),
                  ),
                  child: Center(child: Text(f.emoji, style: const TextStyle(fontSize: 28))),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(f.name,
                          style: GoogleFonts.notoSerif(
                              fontSize: 18, fontWeight: FontWeight.w700, color: AppColors.goldBright)),
                      const SizedBox(height: 3),
                      Row(children: [
                        const Icon(Icons.calendar_today_rounded, size: 12, color: AppColors.saffronLight),
                        const SizedBox(width: 4),
                        Text(f.dateStr,
                            style: GoogleFonts.crimsonPro(fontSize: 13, color: AppColors.saffronLight)),
                      ]),
                      const SizedBox(height: 3),
                      Row(children: [
                        const Icon(Icons.restaurant_rounded, size: 12, color: AppColors.saffronLight),
                        const SizedBox(width: 4),
                        Text(f.specialItems,
                            style: GoogleFonts.crimsonPro(
                                fontSize: 12, color: AppColors.saffronLight.withOpacity(0.7))),
                      ]),
                    ],
                  ),
                ),
                Column(
                  children: [
                    Wrap(
                      spacing: 4, runSpacing: 4,
                      children: f.labels.take(1).map((l) => DietaryBadge(label: l, compact: true)).toList(),
                    ),
                    const SizedBox(height: 8),
                    Icon(_expanded ? Icons.keyboard_arrow_up_rounded : Icons.keyboard_arrow_down_rounded,
                        color: AppColors.gold),
                  ],
                ),
              ],
            ),
            if (_expanded) ...[
              const SizedBox(height: 14),
              Divider(color: AppColors.gold.withOpacity(0.2)),
              const SizedBox(height: 14),
              Text(f.description,
                  style: GoogleFonts.crimsonPro(
                      fontSize: 15, color: AppColors.cream.withOpacity(0.8), height: 1.6)),
              const SizedBox(height: 16),
              GradientButton(
                label: 'Pre-Order Now  →',
                width: double.infinity,
                height: 44,
                fontSize: 14,
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                    content: Text('🙏 ${f.name} pre-order request sent!',
                        style: GoogleFonts.crimsonPro(color: AppColors.goldBright, fontSize: 15)),
                    backgroundColor: AppColors.brownDark,
                    behavior: SnackBarBehavior.floating,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ));
                },
              ),
            ],
          ],
        ),
      ),
    );
  }
}