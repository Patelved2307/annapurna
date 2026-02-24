// lib/main.dart
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'theme/app_theme.dart';
import 'theme/app_constants.dart';
import 'theme/cart_provider.dart';
import 'screens/splash_screen.dart';
import 'screens/onboarding_screen.dart';
import 'screens/onboarding_auth_screen.dart';
import 'screens/login_screen.dart';
import 'screens/signup_screen.dart';
import 'screens/main_shell.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    statusBarIconBrightness: Brightness.dark,
  ));
  runApp(ChangeNotifierProvider(create: (_) => CartProvider(), child: const AnnapurnaApp()));
}

class AnnapurnaApp extends StatelessWidget {
  const AnnapurnaApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Annapurna',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.theme,
      initialRoute: AppRoutes.splash,
      routes: {
        AppRoutes.splash:         (_) => const SplashScreen(),
        AppRoutes.onboarding1:    (_) => const OnboardingScreen(pageIndex: 0),
        AppRoutes.onboarding2:    (_) => const OnboardingScreen(pageIndex: 1),
        AppRoutes.onboardingAuth: (_) => const OnboardingAuthScreen(),
        AppRoutes.login:          (_) => const LoginScreen(),
        AppRoutes.signup:         (_) => const SignupScreen(),
        AppRoutes.signupTerms:    (_) => const SignupTermsScreen(),
        AppRoutes.home:           (_) => const MainShell(),
      },
    );
  }
}