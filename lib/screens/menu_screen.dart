// lib/screens/menu_screen.dart
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../data/app_data.dart';
import '../models/models.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';

class MenuScreen extends StatefulWidget {
  const MenuScreen({super.key});
  @override
  State<MenuScreen> createState() => _MenuScreenState();
}

class _MenuScreenState extends State<MenuScreen> {
  DietaryLabel? _filter;
  String _search = '';
  final _ctrl = TextEditingController();

  List<FoodItem> get _filtered => AppData.foods.where((f) {
    final okFilter = _filter == null || f.labels.contains(_filter);
    final okSearch = _search.isEmpty ||
        f.name.toLowerCase().contains(_search.toLowerCase()) ||
        f.kitchen.toLowerCase().contains(_search.toLowerCase());
    return okFilter && okSearch;
  }).toList();

  @override
  void dispose() { _ctrl.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    final filtered = _filtered;

    return Scaffold(
      backgroundColor: AppColors.cream,
      floatingActionButton: const CartFab(),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      body: NestedScrollView(
        headerSliverBuilder: (_, __) => [
          SliverAppBar(
            pinned: true,
            floating: true,
            backgroundColor: AppColors.brownDark,
            automaticallyImplyLeading: false,
            title: Text('Pure Veg Menu',
                style: GoogleFonts.notoSerif(
                    fontSize: 20, fontWeight: FontWeight.w700, color: AppColors.goldBright)),
            bottom: PreferredSize(
              preferredSize: const Size.fromHeight(56),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
                child: _SearchField(
                  controller: _ctrl,
                  onChanged: (v) => setState(() => _search = v),
                ),
              ),
            ),
          ),
          // Filter row
          SliverPersistentHeader(
            pinned: true,
            delegate: _FilterHeaderDelegate(
              child: Container(
                color: AppColors.white,
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                  child: Row(
                    children: [
                      _FilterChip(label: 'All', icon: Icons.fastfood_rounded,
                          active: _filter == null, onTap: () => setState(() => _filter = null)),
                      _FilterChip(label: 'Satvik', icon: Icons.spa_rounded,
                          active: _filter == DietaryLabel.satvik,
                          onTap: () => setState(() => _filter = _filter == DietaryLabel.satvik ? null : DietaryLabel.satvik)),
                      _FilterChip(label: 'Jain', icon: Icons.self_improvement_rounded,
                          active: _filter == DietaryLabel.jain,
                          onTap: () => setState(() => _filter = _filter == DietaryLabel.jain ? null : DietaryLabel.jain)),
                      _FilterChip(label: 'Vrat', icon: Icons.nightlight_round,
                          active: _filter == DietaryLabel.vrat,
                          onTap: () => setState(() => _filter = _filter == DietaryLabel.vrat ? null : DietaryLabel.vrat)),
                      _FilterChip(label: 'Prasad', icon: Icons.volunteer_activism,
                          active: _filter == DietaryLabel.prasad,
                          onTap: () => setState(() => _filter = _filter == DietaryLabel.prasad ? null : DietaryLabel.prasad)),
                      _FilterChip(label: 'No Onion-Garlic', icon: Icons.block_rounded,
                          active: _filter == DietaryLabel.nonog,
                          onTap: () => setState(() => _filter = _filter == DietaryLabel.nonog ? null : DietaryLabel.nonog)),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
        body: filtered.isEmpty
            ? Center(
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            const Icon(Icons.search_off_rounded, size: 64, color: AppColors.creamDark),
            const SizedBox(height: 16),
            Text('No items found',
                style: GoogleFonts.notoSerif(fontSize: 20, color: AppColors.brownMid)),
            const SizedBox(height: 6),
            Text('Try a different filter or search term.',
                style: GoogleFonts.crimsonPro(fontSize: 15, color: AppColors.brownMid)),
          ]),
        )
            : GridView.builder(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 120),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2, crossAxisSpacing: 14, mainAxisSpacing: 14, childAspectRatio: 0.58),
          itemCount: filtered.length,
          itemBuilder: (_, i) => FoodCard(food: filtered[i]),
        ),
      ),
    );
  }
}

class _SearchField extends StatelessWidget {
  final TextEditingController controller;
  final ValueChanged<String> onChanged;
  const _SearchField({required this.controller, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      onChanged: onChanged,
      style: GoogleFonts.crimsonPro(fontSize: 15, color: AppColors.cream),
      decoration: InputDecoration(
        hintText: 'Search satvik meals, prasad…',
        hintStyle: GoogleFonts.crimsonPro(fontSize: 14, color: AppColors.cream.withOpacity(0.4)),
        prefixIcon: const Icon(Icons.search_rounded, color: AppColors.saffronLight, size: 20),
        suffixIcon: controller.text.isNotEmpty
            ? IconButton(
            icon: const Icon(Icons.clear_rounded, color: AppColors.saffronLight, size: 18),
            onPressed: () { controller.clear(); onChanged(''); })
            : null,
        filled: true,
        fillColor: Colors.white.withOpacity(0.1),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(50),
          borderSide: BorderSide(color: AppColors.gold.withOpacity(0.3)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(50),
          borderSide: BorderSide(color: AppColors.gold.withOpacity(0.3)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(50),
          borderSide: const BorderSide(color: AppColors.gold, width: 1.5),
        ),
        contentPadding: const EdgeInsets.symmetric(vertical: 12),
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  final String label;
  final IconData icon;
  final bool active;
  final VoidCallback onTap;
  const _FilterChip({required this.label, required this.icon, required this.active, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        margin: const EdgeInsets.only(right: 8),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: active ? AppColors.saffron : AppColors.white,
          borderRadius: BorderRadius.circular(30),
          border: Border.all(color: active ? AppColors.saffron : AppColors.creamDark),
          boxShadow: active ? [BoxShadow(color: AppColors.saffron.withOpacity(0.3), blurRadius: 8)] : [],
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 14, color: active ? Colors.white : AppColors.brownMid),
            const SizedBox(width: 5),
            Text(label,
                style: GoogleFonts.crimsonPro(
                    fontSize: 13, fontWeight: FontWeight.w600,
                    color: active ? Colors.white : AppColors.brownMid)),
          ],
        ),
      ),
    );
  }
}

class _FilterHeaderDelegate extends SliverPersistentHeaderDelegate {
  final Widget child;
  const _FilterHeaderDelegate({required this.child});

  @override
  Widget build(_, __, ___) => child;
  @override
  double get minExtent => 52;
  @override
  double get maxExtent => 52;
  @override
  bool shouldRebuild(_) => true;
}