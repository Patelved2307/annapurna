// lib/theme/app_constants.dart

/// All named route paths in one place.
/// Referenced by both main.dart and any Navigator.pushNamed() calls.
class AppRoutes {
  AppRoutes._();

  static const String splash         = '/';
  static const String onboarding1    = '/onboarding1';
  static const String onboarding2    = '/onboarding2';
  static const String onboardingAuth = '/onboarding-auth';
  static const String login          = '/login';
  static const String signup         = '/signup';
  static const String signupTerms    = '/signup-terms';
  static const String home           = '/home';
}

/// App-wide spacing & sizing constants – keep in sync with design system.
class AppSpacing {
  AppSpacing._();

  static const double xs  =  4.0;
  static const double sm  =  8.0;
  static const double md  = 16.0;
  static const double lg  = 24.0;
  static const double xl  = 32.0;
  static const double xxl = 48.0;
}

/// Shared border-radius values.
class AppRadius {
  AppRadius._();

  static const double sm  =  8.0;
  static const double md  = 16.0;
  static const double lg  = 20.0;
  static const double xl  = 28.0;
  static const double pill = 50.0;
}

/// Animation durations used across the app.
class AppDuration {
  AppDuration._();

  static const Duration fast   = Duration(milliseconds: 200);
  static const Duration normal = Duration(milliseconds: 350);
  static const Duration slow   = Duration(milliseconds: 600);
  static const Duration splash = Duration(milliseconds: 3200);
}

/// Asset path helpers.
class AppAssets {
  AppAssets._();

  static const String imagesDir = 'assets/images/';
  static const String iconsDir  = 'assets/icons/';

  // Placeholder – replace with real paths once images are added
  static String image(String name) => '$imagesDir$name';
  static String icon(String name)  => '$iconsDir$name';
}