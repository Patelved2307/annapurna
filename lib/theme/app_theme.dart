// lib/theme/app_theme.dart
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  // ── Primary Palette ───────────────────────────────────────────────────────
  static const Color saffron      = Color(0xFFE8722A);
  static const Color saffronDeep  = Color(0xFFC85D1A);
  static const Color saffronLight = Color(0xFFF5A656);
  static const Color gold         = Color(0xFFD4A017);
  static const Color goldBright   = Color(0xFFF2C94C);
  static const Color marigold     = Color(0xFFF5821F);
  static const Color turmeric     = Color(0xFFE8A820);

  // ── Backgrounds ───────────────────────────────────────────────────────────
  static const Color cream     = Color(0xFFFDF6EC);
  static const Color creamDark = Color(0xFFF5E8D0);
  static const Color brownDark = Color(0xFF3D1F0A);
  static const Color brownMid  = Color(0xFF6B3A1F);
  static const Color maroon    = Color(0xFF8B1A1A);
  static const Color white     = Color(0xFFFFFBF5);

  // ── Accent ────────────────────────────────────────────────────────────────
  static const Color lotusPink   = Color(0xFFE8789A);
  static const Color tulsiGreen  = Color(0xFF4A7C59);
  static const Color jainPurple  = Color(0xFF7B4EA4);
  static const Color satvikGreen = Color(0xFF2D6B3F);
  static const Color vratBlue    = Color(0xFF3A6EA8);

  // ── Dietary Badge Colors ──────────────────────────────────────────────────
  static const Color badgeSatvik = Color(0xFF2D6B3F);
  static const Color badgeJain   = Color(0xFF7B4EA4);
  static const Color badgeVrat   = Color(0xFFE8A820);
  static const Color badgePrasad = Color(0xFF8B1A1A);
  static const Color badgeNonog  = Color(0xFF3A6EA8);

  // ── Gradients ─────────────────────────────────────────────────────────────
  static const LinearGradient saffronGold = LinearGradient(
    colors: [saffron, gold],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient darkTemple = LinearGradient(
    colors: [brownDark, Color(0xFF5A2A0A), brownMid],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient maroonTemple = LinearGradient(
    colors: [Color(0xFF6B1A1A), Color(0xFF3D1F0A), Color(0xFF6B3A1F)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}

class AppTheme {
  static ThemeData get theme {
    return ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: AppColors.cream,

      // ── Color Scheme ──────────────────────────────────────────────────────
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.saffron,
        brightness: Brightness.light,
        primary: AppColors.saffron,
        secondary: AppColors.gold,
        surface: AppColors.white,
      ),

      textTheme: _buildTextTheme(),

      // ── AppBar ────────────────────────────────────────────────────────────
      appBarTheme: AppBarTheme(
        backgroundColor: AppColors.brownDark,
        foregroundColor: AppColors.goldBright,
        elevation: 0,
        scrolledUnderElevation: 0,
        titleTextStyle: GoogleFonts.notoSerif(
          fontSize: 20,
          fontWeight: FontWeight.w600,
          color: AppColors.goldBright,
        ),
      ),

      // ── Bottom Nav ────────────────────────────────────────────────────────
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: AppColors.brownDark,
        selectedItemColor: AppColors.goldBright,
        unselectedItemColor: Color(0x80FDF6EC),
        selectedLabelStyle: TextStyle(fontSize: 11),
        unselectedLabelStyle: TextStyle(fontSize: 11),
        type: BottomNavigationBarType.fixed,
      ),

      // ── Elevated Button ───────────────────────────────────────────────────
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.saffron,
          foregroundColor: AppColors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(50),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 14),
          elevation: 4,
          // Use hex alpha instead of .withOpacity() to stay const-compatible
          shadowColor: Color(0x66E8722A), // saffron @ ~40% opacity
          textStyle: GoogleFonts.crimsonPro(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.5,
          ),
        ),
      ),

      // ── Card ─────────────────────────────────────────────────────────────
      // Use CardThemeData (not CardTheme) — required in Flutter 3.16+
      // Avoid .withOpacity() on const colors; use hex ARGB literals instead.
      cardTheme: CardThemeData(
        color: AppColors.white,
        surfaceTintColor: Colors.transparent,
        elevation: 4,
        shadowColor: const Color(0x26E8722A), // saffron @ 15% opacity
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
      ),

      // ── Chip ─────────────────────────────────────────────────────────────
      chipTheme: ChipThemeData(
        backgroundColor: AppColors.white,
        selectedColor: AppColors.saffron,
        disabledColor: AppColors.creamDark,
        labelStyle: GoogleFonts.crimsonPro(fontSize: 14),
        secondaryLabelStyle: GoogleFonts.crimsonPro(
          fontSize: 14,
          color: AppColors.white,
        ),
        side: const BorderSide(color: AppColors.creamDark),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(30),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 4),
      ),

      // ── Input Decoration ──────────────────────────────────────────────────
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.cream,
        contentPadding:
        const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: AppColors.creamDark),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: AppColors.creamDark),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: AppColors.saffron, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: AppColors.maroon, width: 1.5),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: AppColors.maroon, width: 2),
        ),
        hintStyle: GoogleFonts.crimsonPro(
          fontSize: 15,
          color: const Color(0x80000000),
        ),
        errorStyle: GoogleFonts.crimsonPro(
          fontSize: 12,
          color: AppColors.maroon,
        ),
      ),

      // ── Divider ───────────────────────────────────────────────────────────
      dividerTheme: const DividerThemeData(
        color: AppColors.creamDark,
        thickness: 1,
        space: 1,
      ),

      // ── Snackbar ──────────────────────────────────────────────────────────
      snackBarTheme: SnackBarThemeData(
        backgroundColor: AppColors.brownDark,
        contentTextStyle: GoogleFonts.crimsonPro(
          fontSize: 15,
          color: AppColors.goldBright,
        ),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    );
  }

  // ── Text Theme ─────────────────────────────────────────────────────────────
  static TextTheme _buildTextTheme() {
    return TextTheme(
      displayLarge: GoogleFonts.notoSerif(
        fontSize: 56,
        fontWeight: FontWeight.w700,
        color: AppColors.brownDark,
      ),
      displayMedium: GoogleFonts.notoSerif(
        fontSize: 40,
        fontWeight: FontWeight.w700,
        color: AppColors.brownDark,
      ),
      displaySmall: GoogleFonts.notoSerif(
        fontSize: 32,
        fontWeight: FontWeight.w600,
        color: AppColors.brownDark,
      ),
      headlineLarge: GoogleFonts.notoSerif(
        fontSize: 28,
        fontWeight: FontWeight.w600,
        color: AppColors.brownDark,
      ),
      headlineMedium: GoogleFonts.notoSerif(
        fontSize: 22,
        fontWeight: FontWeight.w600,
        color: AppColors.brownDark,
      ),
      headlineSmall: GoogleFonts.notoSerif(
        fontSize: 18,
        fontWeight: FontWeight.w600,
        color: AppColors.brownDark,
      ),
      titleLarge: GoogleFonts.crimsonPro(
        fontSize: 20,
        fontWeight: FontWeight.w600,
        color: AppColors.brownDark,
      ),
      titleMedium: GoogleFonts.crimsonPro(
        fontSize: 17,
        fontWeight: FontWeight.w600,
        color: AppColors.brownDark,
      ),
      titleSmall: GoogleFonts.crimsonPro(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        color: AppColors.brownDark,
      ),
      bodyLarge: GoogleFonts.crimsonPro(
        fontSize: 18,
        color: AppColors.brownMid,
        height: 1.8,
      ),
      bodyMedium: GoogleFonts.crimsonPro(
        fontSize: 16,
        color: AppColors.brownMid,
        height: 1.7,
      ),
      bodySmall: GoogleFonts.crimsonPro(
        fontSize: 13,
        color: AppColors.brownMid,
      ),
      labelLarge: GoogleFonts.crimsonPro(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.5,
        color: AppColors.brownDark,
      ),
      labelMedium: GoogleFonts.crimsonPro(
        fontSize: 12,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.5,
        color: AppColors.brownMid,
      ),
      labelSmall: GoogleFonts.crimsonPro(
        fontSize: 11,
        letterSpacing: 0.5,
        color: AppColors.brownMid,
      ),
    );
  }
}