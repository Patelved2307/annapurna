// lib/screens/main_shell.dart
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../theme/app_theme.dart';
import '../providers/cart_provider.dart';
import 'home_screen.dart';
import 'menu_screen.dart';
import 'festivals_screen.dart';
import 'prasad_screen.dart';
import 'profile_screen.dart';

class MainShell extends StatefulWidget {
  const MainShell({super.key});
  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _currentIndex = 0;
  void _navigate(int i) => setState(() => _currentIndex = i);

  static const _tabs = [
    _Tab(icon: Icons.home_outlined,        activeIcon: Icons.home_rounded,          label: 'Home'),
    _Tab(icon: Icons.restaurant_menu_outlined, activeIcon: Icons.restaurant_menu,   label: 'Menu'),
    _Tab(icon: Icons.celebration_outlined, activeIcon: Icons.celebration_rounded,   label: 'Festivals'),
    _Tab(icon: Icons.volunteer_activism_outlined, activeIcon: Icons.volunteer_activism, label: 'Prasad'),
    _Tab(icon: Icons.person_outline_rounded, activeIcon: Icons.person_rounded,      label: 'Profile'),
  ];

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartProvider>();
    final pages = [
      HomeScreen(onNavigate: _navigate),
      const MenuScreen(),
      const FestivalsScreen(),
      const PrasadScreen(),
      const ProfileScreen(),
    ];

    return Scaffold(
      body: IndexedStack(index: _currentIndex, children: pages),
      bottomNavigationBar: _BottomNav(
        tabs: _tabs,
        currentIndex: _currentIndex,
        onTap: _navigate,
        cartCount: cart.totalItems,
      ),
    );
  }
}

class _BottomNav extends StatelessWidget {
  final List<_Tab> tabs;
  final int currentIndex;
  final Function(int) onTap;
  final int cartCount;

  const _BottomNav({
    required this.tabs,
    required this.currentIndex,
    required this.onTap,
    required this.cartCount,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: AppColors.brownDark,
        border: Border(top: BorderSide(color: AppColors.gold, width: 1.5)),
        boxShadow: [BoxShadow(color: Color(0x55000000), blurRadius: 20, offset: Offset(0, -4))],
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: 64,
          child: Row(
            children: List.generate(tabs.length, (i) {
              final isActive = i == currentIndex;
              // Cart badge lives on the Menu tab (index 1)
              final badge = (i == 1 && cartCount > 0) ? cartCount : 0;
              return _NavItem(
                tab: tabs[i],
                isActive: isActive,
                badge: badge,
                onTap: () => onTap(i),
              );
            }),
          ),
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final _Tab tab;
  final bool isActive;
  final int badge;
  final VoidCallback onTap;

  const _NavItem({
    required this.tab,
    required this.isActive,
    required this.badge,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        behavior: HitTestBehavior.opaque,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Active indicator line at top
            AnimatedContainer(
              duration: const Duration(milliseconds: 250),
              height: 2.5,
              width: isActive ? 32 : 0,
              margin: const EdgeInsets.only(bottom: 6),
              decoration: BoxDecoration(
                color: AppColors.saffron,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            Stack(
              clipBehavior: Clip.none,
              children: [
                AnimatedSwitcher(
                  duration: const Duration(milliseconds: 200),
                  child: Icon(
                    isActive ? tab.activeIcon : tab.icon,
                    key: ValueKey(isActive),
                    size: isActive ? 26 : 23,
                    color: isActive
                        ? AppColors.goldBright
                        : AppColors.goldBright.withOpacity(0.4),
                  ),
                ),
                if (badge > 0)
                  Positioned(
                    top: -5,
                    right: -9,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 1),
                      decoration: BoxDecoration(
                        color: AppColors.saffron,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        badge.toString(),
                        style: const TextStyle(
                          fontSize: 9,
                          color: Colors.white,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 4),
            Text(
              tab.label,
              style: GoogleFonts.crimsonPro(
                fontSize: 10,
                fontWeight: isActive ? FontWeight.w700 : FontWeight.w400,
                color: isActive
                    ? AppColors.goldBright
                    : AppColors.goldBright.withOpacity(0.4),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Tab {
  final IconData icon;
  final IconData activeIcon;
  final String label;
  const _Tab({required this.icon, required this.activeIcon, required this.label});
}