// lib/screens/profile_screen.dart
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../data/app_data.dart';
import '../models/models.dart';
import '../providers/cart_provider.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  // Simulated user dietary preferences (togglable)
  final Map<DietaryLabel, bool> _myPrefs = {
    DietaryLabel.satvik: true,
    DietaryLabel.nonog: true,
    DietaryLabel.vrat: false,
    DietaryLabel.jain: false,
    DietaryLabel.prasad: true,
  };

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartProvider>();
    final favIds = cart.favorites.toList();
    final favItems = AppData.foods.where((f) => favIds.contains(f.id)).toList();

    return Scaffold(
      backgroundColor: AppColors.cream,
      body: CustomScrollView(
        slivers: [
          // ── Profile Hero AppBar ──────────────────────────────────────────
          SliverAppBar(
            pinned: true,
            expandedHeight: 240,
            backgroundColor: AppColors.brownDark,
            automaticallyImplyLeading: false,
            actions: [
              IconButton(
                icon: const Icon(Icons.edit_outlined, color: AppColors.goldBright),
                tooltip: 'Edit Profile',
                onPressed: () => _showEditProfileSheet(context),
              ),
            ],
            flexibleSpace: FlexibleSpaceBar(
              background: _ProfileHero(favCount: favItems.length),
            ),
            title: Text(
              'My Profile',
              style: GoogleFonts.notoSerif(
                  fontSize: 20, fontWeight: FontWeight.w700, color: AppColors.goldBright),
            ),
          ),

          // ── Dietary Preferences ──────────────────────────────────────────
          SliverToBoxAdapter(
            child: _Section(
              title: 'My Dietary Practice',
              icon: Icons.spa_rounded,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Personalise your feed — we show you only what matches your practice.',
                    style: GoogleFonts.crimsonPro(
                        fontSize: 14, color: AppColors.brownMid, height: 1.5),
                  ),
                  const SizedBox(height: 14),
                  Wrap(
                    spacing: 10,
                    runSpacing: 10,
                    children: _myPrefs.entries.map((e) {
                      final active = e.value;
                      return GestureDetector(
                        onTap: () => setState(() => _myPrefs[e.key] = !active),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
                          decoration: BoxDecoration(
                            color: active ? e.key._badgeColor : AppColors.white,
                            borderRadius: BorderRadius.circular(30),
                            border: Border.all(
                              color: active ? e.key._badgeColor : AppColors.creamDark,
                              width: 1.5,
                            ),
                            boxShadow: active
                                ? [BoxShadow(
                              color: e.key._badgeColor.withOpacity(0.25),
                              blurRadius: 8,
                            )]
                                : [],
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                active ? Icons.check_circle_rounded : Icons.radio_button_unchecked_rounded,
                                size: 15,
                                color: active ? Colors.white : AppColors.brownMid,
                              ),
                              const SizedBox(width: 6),
                              Text(
                                '${e.key.emoji}  ${e.key.displayName}',
                                style: GoogleFonts.crimsonPro(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w600,
                                  color: active ? Colors.white : AppColors.brownMid,
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ],
              ),
            ),
          ),

          // ── My Orders ────────────────────────────────────────────────────
          SliverToBoxAdapter(
            child: _Section(
              title: 'My Orders',
              icon: Icons.receipt_long_rounded,
              child: Column(
                children: [
                  _OrderTile(
                    orderNo: '#ANN-00142',
                    items: 'Panchamrit Thali, Modak Prasad Box',
                    date: '20 Feb 2026',
                    status: 'Delivered',
                    statusColor: AppColors.satvikGreen,
                    amount: '₹448',
                  ),
                  const SizedBox(height: 10),
                  _OrderTile(
                    orderNo: '#ANN-00138',
                    items: 'Vrat Sabudana Khichdi × 2',
                    date: '14 Feb 2026',
                    status: 'Delivered',
                    statusColor: AppColors.satvikGreen,
                    amount: '₹298',
                  ),
                  const SizedBox(height: 10),
                  _OrderTile(
                    orderNo: '#ANN-00129',
                    items: '36-Item Bhog Platter',
                    date: '1 Feb 2026',
                    status: 'Delivered',
                    statusColor: AppColors.satvikGreen,
                    amount: '₹1,499',
                  ),
                  const SizedBox(height: 14),
                  OutlinedButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.history_rounded, size: 18),
                    label: Text('View All Orders',
                        style: GoogleFonts.crimsonPro(fontSize: 14, fontWeight: FontWeight.w600)),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: AppColors.saffron,
                      side: const BorderSide(color: AppColors.saffron),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(50)),
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // ── Favourites ───────────────────────────────────────────────────
          SliverToBoxAdapter(
            child: _Section(
              title: 'Saved Favourites',
              icon: Icons.favorite_rounded,
              iconColor: AppColors.lotusPink,
              child: favItems.isEmpty
                  ? _EmptyState(
                icon: Icons.favorite_border_rounded,
                message: 'No favourites yet.',
                sub: 'Tap the heart on any item in the menu to save it here.',
              )
                  : SizedBox(
                height: 210,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: favItems.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 12),
                  itemBuilder: (_, i) => SizedBox(
                    width: 160,
                    child: _FavCard(food: favItems[i]),
                  ),
                ),
              ),
            ),
          ),

          // ── Address Book ─────────────────────────────────────────────────
          SliverToBoxAdapter(
            child: _Section(
              title: 'Delivery Addresses',
              icon: Icons.location_on_rounded,
              trailing: TextButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.add_rounded, size: 16, color: AppColors.saffron),
                label: Text('Add',
                    style: GoogleFonts.crimsonPro(
                        fontSize: 14, color: AppColors.saffron, fontWeight: FontWeight.w600)),
              ),
              child: Column(
                children: [
                  _AddressTile(
                    label: 'Home',
                    icon: Icons.home_rounded,
                    address: '12, Shantinagar Society, Near Ambaji Temple, Ahmedabad – 380013',
                    isDefault: true,
                  ),
                  const SizedBox(height: 10),
                  _AddressTile(
                    label: 'Work',
                    icon: Icons.business_rounded,
                    address: 'C-202 Ganesh Tower, CG Road, Navrangpura, Ahmedabad – 380009',
                    isDefault: false,
                  ),
                ],
              ),
            ),
          ),

          // ── Settings & Preferences ───────────────────────────────────────
          SliverToBoxAdapter(
            child: _Section(
              title: 'Settings',
              icon: Icons.settings_rounded,
              child: Column(
                children: [
                  _SettingRow(
                    icon: Icons.notifications_active_rounded,
                    label: 'Festival Reminders',
                    subtitle: 'Get notified before each festival',
                    trailing: _ToggleSwitch(value: true, onChanged: (_) {}),
                  ),
                  _SettingRow(
                    icon: Icons.campaign_rounded,
                    label: 'Prasad Pre-Order Alerts',
                    subtitle: 'Alert when special prasad is available',
                    trailing: _ToggleSwitch(value: true, onChanged: (_) {}),
                  ),
                  _SettingRow(
                    icon: Icons.chat_rounded,
                    label: 'WhatsApp Updates',
                    subtitle: 'Order tracking via WhatsApp',
                    trailing: _ToggleSwitch(value: true, onChanged: (_) {}),
                  ),
                  _SettingRow(
                    icon: Icons.language_rounded,
                    label: 'Language',
                    subtitle: 'English',
                    trailing: const Icon(Icons.chevron_right, color: AppColors.brownMid),
                    onTap: () {},
                  ),
                ],
              ),
            ),
          ),

          // ── Support & Help ───────────────────────────────────────────────
          SliverToBoxAdapter(
            child: _Section(
              title: 'Support & Help',
              icon: Icons.support_agent_rounded,
              child: Column(
                children: [
                  _SettingRow(
                    icon: Icons.chat_bubble_outline_rounded,
                    label: 'Chat with Us on WhatsApp',
                    subtitle: '+91 98765 43210  •  7 AM – 10 PM',
                    trailing: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: const Color(0xFF25D366),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Icon(Icons.chat_rounded, color: Colors.white, size: 16),
                    ),
                    onTap: () {},
                  ),
                  _SettingRow(
                    icon: Icons.mail_outline_rounded,
                    label: 'Email Support',
                    subtitle: 'namaste@annapurna.app',
                    trailing: const Icon(Icons.chevron_right, color: AppColors.brownMid),
                    onTap: () {},
                  ),
                  _SettingRow(
                    icon: Icons.star_outline_rounded,
                    label: 'Rate the App',
                    subtitle: 'Tell us how we are doing',
                    trailing: const Icon(Icons.chevron_right, color: AppColors.brownMid),
                    onTap: () {},
                  ),
                  _SettingRow(
                    icon: Icons.bug_report_outlined,
                    label: 'Report an Issue',
                    subtitle: 'Wrong item, purity concern, delivery',
                    trailing: const Icon(Icons.chevron_right, color: AppColors.brownMid),
                    onTap: () {},
                  ),
                ],
              ),
            ),
          ),

          // ── About Annapurna ──────────────────────────────────────────────
          SliverToBoxAdapter(
            child: _Section(
              title: 'About Annapurna',
              icon: Icons.info_outline_rounded,
              child: Column(
                children: [
                  _SettingRow(
                    icon: Icons.shield_outlined,
                    label: 'Our Purity Promise',
                    subtitle: 'What ATC certification means for you',
                    trailing: const Icon(Icons.chevron_right, color: AppColors.brownMid),
                    onTap: () {},
                  ),
                  _SettingRow(
                    icon: Icons.gavel_rounded,
                    label: 'Terms & Conditions',
                    subtitle: 'Platform agreement & usage policy',
                    trailing: const Icon(Icons.chevron_right, color: AppColors.brownMid),
                    onTap: () {},
                  ),
                  _SettingRow(
                    icon: Icons.lock_outline_rounded,
                    label: 'Privacy Policy',
                    subtitle: 'How we protect your data',
                    trailing: const Icon(Icons.chevron_right, color: AppColors.brownMid),
                    onTap: () {},
                  ),
                  const SizedBox(height: 8),
                  Center(
                    child: Text(
                      'Annapurna v1.0.0  •  Made with 🙏 in India',
                      style: GoogleFonts.crimsonPro(
                          fontSize: 12, color: AppColors.brownMid.withOpacity(0.6)),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // ── Log Out ──────────────────────────────────────────────────────
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 0),
              child: OutlinedButton.icon(
                onPressed: () => _confirmLogout(context),
                icon: const Icon(Icons.logout_rounded, size: 18, color: AppColors.maroon),
                label: Text('Log Out',
                    style: GoogleFonts.crimsonPro(
                        fontSize: 16, fontWeight: FontWeight.w600, color: AppColors.maroon)),
                style: OutlinedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 52),
                  side: const BorderSide(color: AppColors.maroon),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(50)),
                ),
              ),
            ),
          ),

          const SliverToBoxAdapter(child: SizedBox(height: 120)),
        ],
      ),
    );
  }

  void _showEditProfileSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => const _EditProfileSheet(),
    );
  }

  void _confirmLogout(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: AppColors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text('Log Out?',
            style: GoogleFonts.notoSerif(
                fontSize: 20, fontWeight: FontWeight.w700, color: AppColors.brownDark)),
        content: Text('You will need to log in again to place orders.',
            style: GoogleFonts.crimsonPro(fontSize: 15, color: AppColors.brownMid)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Cancel',
                style: GoogleFonts.crimsonPro(
                    fontSize: 15, color: AppColors.brownMid, fontWeight: FontWeight.w600)),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pushReplacementNamed(context, '/');
            },
            style: ElevatedButton.styleFrom(backgroundColor: AppColors.maroon),
            child: Text('Log Out',
                style: GoogleFonts.crimsonPro(
                    fontSize: 15, fontWeight: FontWeight.w700, color: Colors.white)),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// PROFILE HERO
// ─────────────────────────────────────────────────────────────────────────────
class _ProfileHero extends StatelessWidget {
  final int favCount;
  const _ProfileHero({required this.favCount});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(gradient: AppColors.darkTemple),
      padding: const EdgeInsets.fromLTRB(20, 90, 20, 20),
      child: Row(
        children: [
          // Avatar
          Container(
            width: 80, height: 80,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: AppColors.saffronGold,
              boxShadow: [BoxShadow(
                color: AppColors.gold.withOpacity(0.4),
                blurRadius: 20, spreadRadius: 4,
              )],
            ),
            child: Center(
              child: Text('🙏', style: const TextStyle(fontSize: 38)),
            ),
          ),
          const SizedBox(width: 18),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('Namaste, Devotee!',
                    style: GoogleFonts.notoSerif(
                        fontSize: 20, fontWeight: FontWeight.w700, color: AppColors.goldBright)),
                const SizedBox(height: 3),
                Text('+91 98765 43210',
                    style: GoogleFonts.crimsonPro(fontSize: 14, color: AppColors.saffronLight)),
                const SizedBox(height: 10),
                // Mini stats row
                Row(
                  children: [
                    _MiniStat(value: '12', label: 'Orders'),
                    Container(width: 1, height: 24,
                        color: AppColors.gold.withOpacity(0.3),
                        margin: const EdgeInsets.symmetric(horizontal: 12)),
                    _MiniStat(value: favCount.toString(), label: 'Favourites'),
                    Container(width: 1, height: 24,
                        color: AppColors.gold.withOpacity(0.3),
                        margin: const EdgeInsets.symmetric(horizontal: 12)),
                    _MiniStat(value: 'ATC', label: 'Verified'),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _MiniStat extends StatelessWidget {
  final String value, label;
  const _MiniStat({required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(value,
            style: GoogleFonts.notoSerif(
                fontSize: 16, fontWeight: FontWeight.w800, color: AppColors.goldBright)),
        Text(label,
            style: GoogleFonts.crimsonPro(
                fontSize: 10, color: AppColors.saffronLight, letterSpacing: 0.8)),
      ],
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// REUSABLE SECTION CONTAINER
// ─────────────────────────────────────────────────────────────────────────────
class _Section extends StatelessWidget {
  final String title;
  final IconData icon;
  final Color? iconColor;
  final Widget child;
  final Widget? trailing;

  const _Section({
    required this.title,
    required this.icon,
    required this.child,
    this.iconColor,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 20, 16, 0),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(
          color: AppColors.saffron.withOpacity(0.07),
          blurRadius: 20, offset: const Offset(0, 4),
        )],
        border: Border.all(color: AppColors.saffron.withOpacity(0.08)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Padding(
            padding: const EdgeInsets.fromLTRB(18, 16, 14, 12),
            child: Row(
              children: [
                Container(
                  width: 36, height: 36,
                  decoration: BoxDecoration(
                    gradient: AppColors.saffronGold,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(icon, color: Colors.white, size: 18),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(title,
                      style: GoogleFonts.notoSerif(
                          fontSize: 16, fontWeight: FontWeight.w700, color: AppColors.brownDark)),
                ),
                if (trailing != null) trailing!,
              ],
            ),
          ),
          Divider(height: 1, color: AppColors.creamDark),
          Padding(
            padding: const EdgeInsets.all(16),
            child: child,
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// ORDER TILE
// ─────────────────────────────────────────────────────────────────────────────
class _OrderTile extends StatelessWidget {
  final String orderNo, items, date, status, amount;
  final Color statusColor;

  const _OrderTile({
    required this.orderNo,
    required this.items,
    required this.date,
    required this.status,
    required this.statusColor,
    required this.amount,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.cream,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.creamDark),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 40, height: 40,
            decoration: BoxDecoration(
              color: statusColor.withOpacity(0.12),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(Icons.receipt_rounded, color: statusColor, size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(orderNo,
                        style: GoogleFonts.crimsonPro(
                            fontSize: 13, fontWeight: FontWeight.w700, color: AppColors.brownDark)),
                    const Spacer(),
                    Text(amount,
                        style: GoogleFonts.notoSerif(
                            fontSize: 15, fontWeight: FontWeight.w700, color: AppColors.brownDark)),
                  ],
                ),
                const SizedBox(height: 3),
                Text(items,
                    style: GoogleFonts.crimsonPro(fontSize: 13, color: AppColors.brownMid),
                    maxLines: 1, overflow: TextOverflow.ellipsis),
                const SizedBox(height: 6),
                Row(
                  children: [
                    const Icon(Icons.calendar_today_rounded, size: 11, color: AppColors.brownMid),
                    const SizedBox(width: 4),
                    Text(date,
                        style: GoogleFonts.crimsonPro(fontSize: 12, color: AppColors.brownMid)),
                    const Spacer(),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(
                        color: statusColor.withOpacity(0.12),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(status,
                          style: GoogleFonts.crimsonPro(
                              fontSize: 11, fontWeight: FontWeight.w700, color: statusColor)),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// FAVOURITE CARD (horizontal list)
// ─────────────────────────────────────────────────────────────────────────────
class _FavCard extends StatelessWidget {
  final FoodItem food;
  const _FavCard({required this.food});

  @override
  Widget build(BuildContext context) {
    final cart = context.read<CartProvider>();
    return Container(
      decoration: BoxDecoration(
        color: AppColors.cream,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.saffron.withOpacity(0.12)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Emoji image box
          Stack(children: [
            Container(
              height: 110,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                    colors: [AppColors.creamDark, AppColors.cream],
                    begin: Alignment.topLeft, end: Alignment.bottomRight),
                borderRadius: const BorderRadius.vertical(top: Radius.circular(18)),
              ),
              child: Center(child: Text(food.emoji, style: const TextStyle(fontSize: 44))),
            ),
            // Remove fav
            Positioned(
              top: 6, right: 6,
              child: GestureDetector(
                onTap: () => cart.toggleFavorite(food.id),
                child: Container(
                  width: 28, height: 28,
                  decoration: const BoxDecoration(
                      color: Colors.white, shape: BoxShape.circle),
                  child: const Icon(Icons.favorite_rounded,
                      color: AppColors.lotusPink, size: 16),
                ),
              ),
            ),
          ]),
          Padding(
            padding: const EdgeInsets.fromLTRB(10, 8, 10, 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(food.name,
                    style: GoogleFonts.notoSerif(
                        fontSize: 12, fontWeight: FontWeight.w700, color: AppColors.brownDark),
                    maxLines: 2, overflow: TextOverflow.ellipsis),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Text('₹${food.price.toInt()}',
                        style: GoogleFonts.notoSerif(
                            fontSize: 14, fontWeight: FontWeight.w700, color: AppColors.brownDark)),
                    const Spacer(),
                    GestureDetector(
                      onTap: () => cart.addItem(food),
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
                        decoration: BoxDecoration(
                          gradient: AppColors.saffronGold,
                          borderRadius: BorderRadius.circular(30),
                        ),
                        child: Text('+ Add',
                            style: GoogleFonts.crimsonPro(
                                fontSize: 11, fontWeight: FontWeight.w700, color: Colors.white)),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// ADDRESS TILE
// ─────────────────────────────────────────────────────────────────────────────
class _AddressTile extends StatelessWidget {
  final String label, address;
  final IconData icon;
  final bool isDefault;

  const _AddressTile({
    required this.label, required this.address,
    required this.icon, required this.isDefault,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: isDefault ? AppColors.saffron.withOpacity(0.05) : AppColors.cream,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: isDefault ? AppColors.saffron.withOpacity(0.3) : AppColors.creamDark,
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: isDefault ? AppColors.saffron : AppColors.brownMid, size: 22),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(children: [
                  Text(label,
                      style: GoogleFonts.notoSerif(
                          fontSize: 14, fontWeight: FontWeight.w700, color: AppColors.brownDark)),
                  if (isDefault) ...[
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                      decoration: BoxDecoration(
                        color: AppColors.saffron,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text('Default',
                          style: GoogleFonts.crimsonPro(
                              fontSize: 10, color: Colors.white, fontWeight: FontWeight.w700)),
                    ),
                  ],
                ]),
                const SizedBox(height: 4),
                Text(address,
                    style: GoogleFonts.crimsonPro(
                        fontSize: 13, color: AppColors.brownMid, height: 1.4)),
              ],
            ),
          ),
          IconButton(
            icon: const Icon(Icons.edit_outlined, size: 18, color: AppColors.brownMid),
            onPressed: () {},
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// SETTING ROW
// ─────────────────────────────────────────────────────────────────────────────
class _SettingRow extends StatelessWidget {
  final IconData icon;
  final String label, subtitle;
  final Widget trailing;
  final VoidCallback? onTap;

  const _SettingRow({
    required this.icon,
    required this.label,
    required this.subtitle,
    required this.trailing,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Row(
          children: [
            Container(
              width: 38, height: 38,
              decoration: BoxDecoration(
                color: AppColors.cream,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, color: AppColors.brownMid, size: 18),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(label,
                      style: GoogleFonts.notoSerif(
                          fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.brownDark)),
                  Text(subtitle,
                      style: GoogleFonts.crimsonPro(fontSize: 12, color: AppColors.brownMid)),
                ],
              ),
            ),
            trailing,
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// TOGGLE SWITCH (saffron-coloured)
// ─────────────────────────────────────────────────────────────────────────────
class _ToggleSwitch extends StatefulWidget {
  final bool value;
  final ValueChanged<bool> onChanged;
  const _ToggleSwitch({required this.value, required this.onChanged});

  @override
  State<_ToggleSwitch> createState() => _ToggleSwitchState();
}

class _ToggleSwitchState extends State<_ToggleSwitch> {
  late bool _val;

  @override
  void initState() { super.initState(); _val = widget.value; }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () { setState(() => _val = !_val); widget.onChanged(_val); },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: 44, height: 26,
        decoration: BoxDecoration(
          color: _val ? AppColors.saffron : AppColors.creamDark,
          borderRadius: BorderRadius.circular(13),
        ),
        padding: const EdgeInsets.all(3),
        alignment: _val ? Alignment.centerRight : Alignment.centerLeft,
        child: Container(
          width: 20, height: 20,
          decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// EMPTY STATE
// ─────────────────────────────────────────────────────────────────────────────
class _EmptyState extends StatelessWidget {
  final IconData icon;
  final String message, sub;
  const _EmptyState({required this.icon, required this.message, required this.sub});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        children: [
          Icon(icon, size: 36, color: AppColors.creamDark),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(message,
                    style: GoogleFonts.notoSerif(
                        fontSize: 15, fontWeight: FontWeight.w600, color: AppColors.brownMid)),
                const SizedBox(height: 3),
                Text(sub,
                    style: GoogleFonts.crimsonPro(fontSize: 13, color: AppColors.brownMid, height: 1.4)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// EDIT PROFILE BOTTOM SHEET
// ─────────────────────────────────────────────────────────────────────────────
class _EditProfileSheet extends StatelessWidget {
  const _EditProfileSheet();

  @override
  Widget build(BuildContext context) {
    final nameCtrl = TextEditingController(text: 'Devotee');
    final phoneCtrl = TextEditingController(text: '+91 98765 43210');
    final cityCtrl = TextEditingController(text: 'Ahmedabad');

    return Container(
      decoration: const BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      padding: EdgeInsets.only(
        left: 20, right: 20, top: 16,
        bottom: MediaQuery.of(context).viewInsets.bottom + 24,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Handle
          Center(
            child: Container(
              width: 40, height: 4,
              decoration: BoxDecoration(
                  color: AppColors.creamDark, borderRadius: BorderRadius.circular(2)),
            ),
          ),
          const SizedBox(height: 20),
          Text('Edit Profile',
              style: GoogleFonts.notoSerif(
                  fontSize: 22, fontWeight: FontWeight.w700, color: AppColors.brownDark)),
          const SizedBox(height: 20),
          _EditField(label: 'Full Name', controller: nameCtrl, icon: Icons.person_outline_rounded),
          const SizedBox(height: 14),
          _EditField(label: 'Mobile Number', controller: phoneCtrl, icon: Icons.phone_outlined,
              keyboardType: TextInputType.phone, readOnly: true),
          const SizedBox(height: 14),
          _EditField(label: 'City', controller: cityCtrl, icon: Icons.location_city_rounded),
          const SizedBox(height: 24),
          GradientButton(
            label: 'Save Changes',
            width: double.infinity,
            onTap: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                content: Text('✅ Profile updated successfully!',
                    style: GoogleFonts.crimsonPro(color: AppColors.goldBright, fontSize: 15)),
                backgroundColor: AppColors.brownDark,
                behavior: SnackBarBehavior.floating,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ));
            },
          ),
        ],
      ),
    );
  }
}

class _EditField extends StatelessWidget {
  final String label;
  final TextEditingController controller;
  final IconData icon;
  final TextInputType? keyboardType;
  final bool readOnly;

  const _EditField({
    required this.label, required this.controller, required this.icon,
    this.keyboardType, this.readOnly = false,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      keyboardType: keyboardType,
      readOnly: readOnly,
      style: GoogleFonts.notoSerif(fontSize: 15, color: AppColors.brownDark),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: GoogleFonts.crimsonPro(fontSize: 13, color: AppColors.brownMid),
        prefixIcon: Icon(icon, color: AppColors.saffron, size: 20),
        filled: true,
        fillColor: readOnly ? AppColors.creamDark.withOpacity(0.5) : AppColors.cream,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: AppColors.creamDark),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: AppColors.creamDark),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: AppColors.saffron, width: 2),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// EXTENSION: badge color shortcut on DietaryLabel
// ─────────────────────────────────────────────────────────────────────────────
extension _DietaryBadgeColor on DietaryLabel {
  Color get _badgeColor {
    switch (this) {
      case DietaryLabel.satvik:  return AppColors.badgeSatvik;
      case DietaryLabel.jain:    return AppColors.badgeJain;
      case DietaryLabel.vrat:    return AppColors.badgeVrat;
      case DietaryLabel.prasad:  return AppColors.badgePrasad;
      case DietaryLabel.nonog:   return AppColors.badgeNonog;
    }
  }
}