// lib/widgets/common_widgets.dart
import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../models/models.dart';
import '../providers/cart_provider.dart';
import '../theme/app_theme.dart';

// ─────────────────────────────────────────────
// DIETARY BADGE
// ─────────────────────────────────────────────
class DietaryBadge extends StatelessWidget {
  final DietaryLabel label;
  final bool compact;

  const DietaryBadge({super.key, required this.label, this.compact = false});

  Color get badgeColor {
    switch (label) {
      case DietaryLabel.satvik: return AppColors.badgeSatvik;
      case DietaryLabel.jain: return AppColors.badgeJain;
      case DietaryLabel.vrat: return AppColors.badgeVrat;
      case DietaryLabel.prasad: return AppColors.badgePrasad;
      case DietaryLabel.nonog: return AppColors.badgeNonog;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: compact ? 6 : 9,
        vertical: compact ? 2 : 4,
      ),
      decoration: BoxDecoration(
        color: badgeColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        '${label.emoji} ${label.displayName}',
        style: GoogleFonts.crimsonPro(
          fontSize: compact ? 10 : 11,
          fontWeight: FontWeight.w700,
          color: Colors.white,
          letterSpacing: 0.3,
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────
// SECTION HEADER
// ─────────────────────────────────────────────
class SectionHeader extends StatelessWidget {
  final String tag;
  final String title;
  final String? subtitle;
  final bool dark;

  const SectionHeader({
    super.key,
    required this.tag,
    required this.title,
    this.subtitle,
    this.dark = false,
  });

  @override
  Widget build(BuildContext context) {
    final textColor = dark ? AppColors.cream : AppColors.brownDark;
    final tagColor = dark ? AppColors.gold : AppColors.saffron;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(children: [
          Container(width: 24, height: 1, color: tagColor),
          const SizedBox(width: 8),
          Text(
            tag.toUpperCase(),
            style: GoogleFonts.crimsonPro(
              fontSize: 12,
              color: tagColor,
              letterSpacing: 3,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(width: 8),
          Container(width: 24, height: 1, color: tagColor),
        ]),
        const SizedBox(height: 10),
        Text(
          title,
          style: GoogleFonts.notoSerif(
            fontSize: 28,
            fontWeight: FontWeight.w700,
            color: textColor,
            height: 1.1,
          ),
        ),
        if (subtitle != null) ...[
          const SizedBox(height: 10),
          Text(
            subtitle!,
            style: GoogleFonts.crimsonPro(
              fontSize: 17,
              color: dark
                  ? AppColors.cream.withOpacity(0.7)
                  : AppColors.brownMid,
              height: 1.7,
            ),
          ),
        ],
      ],
    );
  }
}

// ─────────────────────────────────────────────
// FOOD CARD
// ─────────────────────────────────────────────
class FoodCard extends StatelessWidget {
  final FoodItem food;
  final VoidCallback? onTap;

  const FoodCard({super.key, required this.food, this.onTap});

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartProvider>();
    final isFav = cart.isFavorite(food.id);
    final qty = cart.getQty(food.id);

    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: AppColors.saffron.withOpacity(0.12),
              blurRadius: 20,
              offset: const Offset(0, 6),
            ),
          ],
          border: Border.all(
            color: AppColors.saffron.withOpacity(0.1),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image area
            Stack(
              children: [
                Container(
                  height: 160,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        AppColors.creamDark,
                        AppColors.cream,
                      ],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(20),
                    ),
                  ),
                  child: Center(
                    child: Text(
                      food.emoji,
                      style: const TextStyle(fontSize: 64),
                    ),
                  ),
                ),
                // ATC Tier badge
                Positioned(
                  bottom: 10,
                  right: 10,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: AppColors.brownDark.withOpacity(0.85),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      food.kitchenTier.emoji + ' ' + food.kitchenTier.name,
                      style: GoogleFonts.crimsonPro(
                        fontSize: 10,
                        color: AppColors.goldBright,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
                // Dietary badges
                Positioned(
                  top: 10,
                  left: 10,
                  child: Wrap(
                    spacing: 4,
                    runSpacing: 4,
                    children: food.labels
                        .take(2)
                        .map((l) => DietaryBadge(label: l, compact: true))
                        .toList(),
                  ),
                ),
                // Favorite
                Positioned(
                  top: 8,
                  right: 8,
                  child: GestureDetector(
                    onTap: () =>
                        context.read<CartProvider>().toggleFavorite(food.id),
                    child: Container(
                      width: 34,
                      height: 34,
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.9),
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 8,
                          ),
                        ],
                      ),
                      child: Center(
                        child: Text(
                          isFav ? '❤️' : '🤍',
                          style: const TextStyle(fontSize: 16),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),

            // Info area
            Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    food.name,
                    style: GoogleFonts.notoSerif(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: AppColors.brownDark,
                      height: 1.2,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  if (food.nameSanskrit.isNotEmpty) ...[
                    const SizedBox(height: 2),
                    Text(
                      food.nameSanskrit,
                      style: GoogleFonts.notoSerif(
                        fontSize: 13,
                        color: AppColors.saffron,
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                  ],
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      const Text('🛕', style: TextStyle(fontSize: 12)),
                      const SizedBox(width: 4),
                      Expanded(
                        child: Text(
                          food.kitchen,
                          style: GoogleFonts.crimsonPro(
                            fontSize: 13,
                            color: AppColors.saffron,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      const Text('⭐', style: TextStyle(fontSize: 12)),
                      const SizedBox(width: 4),
                      Text(
                        food.rating.toString(),
                        style: GoogleFonts.crimsonPro(
                          fontSize: 13,
                          color: AppColors.brownMid,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(width: 6),
                      Text(
                        '• ${_formatNumber(food.totalOrders)} orders',
                        style: GoogleFonts.crimsonPro(
                          fontSize: 13,
                          color: AppColors.brownMid,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Divider(
                    color: AppColors.creamDark,
                    height: 1,
                  ),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '₹${food.price.toInt()}',
                            style: GoogleFonts.notoSerif(
                              fontSize: 22,
                              fontWeight: FontWeight.w700,
                              color: AppColors.brownDark,
                            ),
                          ),
                          Text(
                            'per serving',
                            style: GoogleFonts.crimsonPro(
                              fontSize: 11,
                              color: AppColors.brownMid,
                            ),
                          ),
                        ],
                      ),
                      qty > 0
                          ? _QtyControl(food: food, qty: qty)
                          : _AddButton(food: food),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _formatNumber(int n) {
    if (n >= 1000) return '${(n / 1000).toStringAsFixed(1)}k';
    return n.toString();
  }
}

class _AddButton extends StatelessWidget {
  final FoodItem food;
  const _AddButton({required this.food});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => context.read<CartProvider>().addItem(food),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
        decoration: BoxDecoration(
          gradient: AppColors.saffronGold,
          borderRadius: BorderRadius.circular(50),
          boxShadow: [
            BoxShadow(
              color: AppColors.saffron.withOpacity(0.35),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Text(
          '+ Add',
          style: GoogleFonts.crimsonPro(
            fontSize: 14,
            fontWeight: FontWeight.w700,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}

class _QtyControl extends StatelessWidget {
  final FoodItem food;
  final int qty;
  const _QtyControl({required this.food, required this.qty});

  @override
  Widget build(BuildContext context) {
    final cart = context.read<CartProvider>();
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.saffron),
        borderRadius: BorderRadius.circular(50),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _QtyBtn(
            icon: Icons.remove,
            onTap: () => cart.decrementQty(food.id),
          ),
          SizedBox(
            width: 30,
            child: Text(
              qty.toString(),
              textAlign: TextAlign.center,
              style: GoogleFonts.notoSerif(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: AppColors.brownDark,
              ),
            ),
          ),
          _QtyBtn(
            icon: Icons.add,
            onTap: () => cart.incrementQty(food.id),
          ),
        ],
      ),
    );
  }
}

class _QtyBtn extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  const _QtyBtn({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 34,
        height: 34,
        decoration: BoxDecoration(
          color: AppColors.saffron,
          shape: BoxShape.circle,
        ),
        child: Icon(icon, color: Colors.white, size: 18),
      ),
    );
  }
}

// ─────────────────────────────────────────────
// GRADIENT BUTTON
// ─────────────────────────────────────────────
class GradientButton extends StatelessWidget {
  final String label;
  final VoidCallback onTap;
  final double? width;
  final double height;
  final double fontSize;

  const GradientButton({
    super.key,
    required this.label,
    required this.onTap,
    this.width,
    this.height = 52,
    this.fontSize = 17,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          gradient: AppColors.saffronGold,
          borderRadius: BorderRadius.circular(50),
          boxShadow: [
            BoxShadow(
              color: AppColors.saffron.withOpacity(0.4),
              blurRadius: 20,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        alignment: Alignment.center,
        child: Text(
          label,
          style: GoogleFonts.crimsonPro(
            fontSize: fontSize,
            fontWeight: FontWeight.w700,
            color: Colors.white,
            letterSpacing: 0.5,
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────
// MANDALA PAINTER
// ─────────────────────────────────────────────
class MandalaPainter extends CustomPainter {
  final double rotation;
  MandalaPainter({this.rotation = 0});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final paint = Paint()
      ..color = AppColors.gold.withOpacity(0.15)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 0.8;

    canvas.save();
    canvas.translate(center.dx, center.dy);
    canvas.rotate(rotation);

    for (int r = 20; r <= 160; r += 20) {
      canvas.drawCircle(Offset.zero, r.toDouble(), paint);
    }

    for (int i = 0; i < 8; i++) {
      final angle = (i / 8) * math.pi * 2;
      final nextAngle = ((i + 0.5) / 8) * math.pi * 2;
      canvas.drawLine(
        Offset(60 * math.cos(angle), 60 * math.sin(angle)),
        Offset(160 * math.cos(nextAngle), 160 * math.sin(nextAngle)),
        paint,
      );
    }

    final dotPaint = Paint()
      ..color = AppColors.gold.withOpacity(0.3)
      ..style = PaintingStyle.fill;

    for (int i = 0; i < 16; i++) {
      final angle = (i / 16) * math.pi * 2;
      canvas.drawCircle(
        Offset(160 * math.cos(angle), 160 * math.sin(angle)),
        4,
        dotPaint,
      );
    }

    canvas.drawCircle(Offset.zero, 14, dotPaint);

    canvas.restore();
  }

  @override
  bool shouldRepaint(MandalaPainter old) => old.rotation != rotation;
}

// ─────────────────────────────────────────────
// GOLD DIVIDER
// ─────────────────────────────────────────────
class GoldDivider extends StatelessWidget {
  const GoldDivider({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Container(
            height: 1,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Colors.transparent,
                  AppColors.gold.withOpacity(0.4),
                ],
              ),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Text(
            '🌸',
            style: const TextStyle(fontSize: 16),
          ),
        ),
        Expanded(
          child: Container(
            height: 1,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  AppColors.gold.withOpacity(0.4),
                  Colors.transparent,
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

// ─────────────────────────────────────────────
// CART BOTTOM SHEET
// ─────────────────────────────────────────────
class CartBottomSheet extends StatelessWidget {
  const CartBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartProvider>();

    return Container(
      decoration: const BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Handle
          Container(
            margin: const EdgeInsets.only(top: 12),
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: AppColors.creamDark,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          // Header
          Container(
            margin: const EdgeInsets.fromLTRB(20, 16, 20, 0),
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              gradient: AppColors.darkTemple,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              children: [
                const Text('🪔', style: TextStyle(fontSize: 24)),
                const SizedBox(width: 12),
                Text(
                  'Your Sacred Order',
                  style: GoogleFonts.notoSerif(
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    color: AppColors.goldBright,
                  ),
                ),
                const Spacer(),
                Text(
                  '${cart.totalItems} items',
                  style: GoogleFonts.crimsonPro(
                    fontSize: 14,
                    color: AppColors.saffronLight,
                  ),
                ),
              ],
            ),
          ),
          // Items
          ConstrainedBox(
            constraints: BoxConstraints(
              maxHeight: MediaQuery.of(context).size.height * 0.4,
            ),
            child: cart.isEmpty
                ? Padding(
              padding: const EdgeInsets.all(40),
              child: Column(
                children: [
                  const Text('🙏', style: TextStyle(fontSize: 48)),
                  const SizedBox(height: 16),
                  Text(
                    'Your cart is empty.\nAdd some divine offerings!',
                    textAlign: TextAlign.center,
                    style: GoogleFonts.crimsonPro(
                      fontSize: 16,
                      color: AppColors.brownMid,
                    ),
                  ),
                ],
              ),
            )
                : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: cart.items.length,
              itemBuilder: (_, i) => _CartItemTile(item: cart.items[i]),
            ),
          ),
          // Footer
          if (!cart.isEmpty)
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: AppColors.white,
                border: Border(
                  top: BorderSide(color: AppColors.creamDark, width: 1.5),
                ),
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Total Amount',
                        style: GoogleFonts.crimsonPro(
                          fontSize: 16,
                          color: AppColors.brownMid,
                        ),
                      ),
                      Text(
                        '₹${cart.totalPrice.toInt()}',
                        style: GoogleFonts.notoSerif(
                          fontSize: 28,
                          fontWeight: FontWeight.w700,
                          color: AppColors.brownDark,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  GradientButton(
                    label: '🛕 Place Sacred Order',
                    width: double.infinity,
                    onTap: () {
                      Navigator.pop(context);
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            '🙏 Order placed! Jai Shri Ram!',
                            style: GoogleFonts.crimsonPro(
                              fontSize: 15,
                              color: AppColors.goldBright,
                            ),
                          ),
                          backgroundColor: AppColors.brownDark,
                          duration: const Duration(seconds: 3),
                          behavior: SnackBarBehavior.floating,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                            side: BorderSide(color: AppColors.gold),
                          ),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          SizedBox(height: MediaQuery.of(context).padding.bottom),
        ],
      ),
    );
  }
}

class _CartItemTile extends StatelessWidget {
  final CartItem item;
  const _CartItemTile({required this.item});

  @override
  Widget build(BuildContext context) {
    final cart = context.read<CartProvider>();
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.cream,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          Text(item.food.emoji, style: const TextStyle(fontSize: 28)),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.food.name,
                  style: GoogleFonts.notoSerif(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: AppColors.brownDark,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                Text(
                  '₹${item.total.toInt()}',
                  style: GoogleFonts.crimsonPro(
                    fontSize: 14,
                    color: AppColors.saffron,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          Row(
            children: [
              _SmallQtyBtn(icon: Icons.remove, onTap: () => cart.decrementQty(item.food.id)),
              SizedBox(
                width: 28,
                child: Text(
                  item.quantity.toString(),
                  textAlign: TextAlign.center,
                  style: GoogleFonts.notoSerif(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: AppColors.brownDark,
                  ),
                ),
              ),
              _SmallQtyBtn(icon: Icons.add, onTap: () => cart.incrementQty(item.food.id)),
            ],
          ),
        ],
      ),
    );
  }
}

class _SmallQtyBtn extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  const _SmallQtyBtn({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 28,
        height: 28,
        decoration: BoxDecoration(
          color: AppColors.saffron,
          shape: BoxShape.circle,
        ),
        child: Icon(icon, color: Colors.white, size: 14),
      ),
    );
  }
}

// ─────────────────────────────────────────────
// CART FAB
// ─────────────────────────────────────────────
class CartFab extends StatelessWidget {
  const CartFab({super.key});

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartProvider>();
    if (cart.isEmpty) return const SizedBox.shrink();

    return GestureDetector(
      onTap: () => showModalBottomSheet(
        context: context,
        isScrollControlled: true,
        backgroundColor: Colors.transparent,
        builder: (_) => const CartBottomSheet(),
      ),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 14),
        decoration: BoxDecoration(
          gradient: AppColors.saffronGold,
          borderRadius: BorderRadius.circular(50),
          boxShadow: [
            BoxShadow(
              color: AppColors.saffron.withOpacity(0.5),
              blurRadius: 20,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('🛒', style: TextStyle(fontSize: 18)),
            const SizedBox(width: 8),
            Text(
              'View Order',
              style: GoogleFonts.crimsonPro(
                fontSize: 15,
                fontWeight: FontWeight.w700,
                color: Colors.white,
              ),
            ),
            const SizedBox(width: 10),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
              decoration: BoxDecoration(
                color: AppColors.maroon,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                cart.totalItems.toString(),
                style: GoogleFonts.crimsonPro(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                ),
              ),
            ),
            const SizedBox(width: 8),
            Text(
              '₹${cart.totalPrice.toInt()}',
              style: GoogleFonts.notoSerif(
                fontSize: 15,
                fontWeight: FontWeight.w700,
                color: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }
}