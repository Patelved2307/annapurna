// lib/screens/signup_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';
import '../theme/app_constants.dart';
import '../widgets/common_widgets.dart';

// ─────────────────────────────────────────────────────────────────────────────
// Sign-Up Screen
// ─────────────────────────────────────────────────────────────────────────────
class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen>
    with SingleTickerProviderStateMixin {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _phoneCtrl = TextEditingController();
  final _cityCtrl = TextEditingController();

  late AnimationController _fadeCtrl;
  late Animation<double> _fade;
  late Animation<Offset> _slide;

  bool _loading = false;
  bool _agreed = false;

  // Dietary preferences
  final Map<String, bool> _prefs = {
    '🌿 Satvik': false,
    '🕉️ Jain': false,
    '🌙 Vrat Fasting': false,
    '🛕 Prasad/Bhog': false,
  };

  @override
  void initState() {
    super.initState();
    _fadeCtrl = AnimationController(
      vsync: this,
      duration: AppDuration.slow,
    )..forward();
    _fade = CurvedAnimation(parent: _fadeCtrl, curve: Curves.easeOut);
    _slide = Tween<Offset>(
      begin: const Offset(0, 0.15),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _fadeCtrl, curve: Curves.easeOutCubic));
  }

  @override
  void dispose() {
    _fadeCtrl.dispose();
    _nameCtrl.dispose();
    _phoneCtrl.dispose();
    _cityCtrl.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    if (!_agreed) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            '🙏 Please accept the Terms & Conditions to continue.',
            style: GoogleFonts.crimsonPro(
                fontSize: 15, color: AppColors.goldBright),
          ),
          backgroundColor: AppColors.brownDark,
          behavior: SnackBarBehavior.floating,
          shape:
          RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
      );
      return;
    }
    setState(() => _loading = true);
    await Future.delayed(const Duration(seconds: 1)); // simulate network
    if (mounted) {
      Navigator.pushReplacementNamed(context, AppRoutes.home);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.cream,
      body: Stack(
        children: [
          // Header arc
          Positioned(
            top: 0, left: 0, right: 0,
            child: Container(
              height: 220,
              decoration: const BoxDecoration(
                gradient: AppColors.darkTemple,
                borderRadius: BorderRadius.vertical(
                  bottom: Radius.circular(48),
                ),
              ),
              child: SafeArea(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text('🌸', style: TextStyle(fontSize: 40)),
                    const SizedBox(height: 10),
                    Text(
                      'Join the Community',
                      style: GoogleFonts.notoSerif(
                        fontSize: 26,
                        fontWeight: FontWeight.w700,
                        color: AppColors.goldBright,
                      ),
                    ),
                    Text(
                      'भक्त परिवार में आपका स्वागत है',
                      style: GoogleFonts.notoSerif(
                        fontSize: 13,
                        color: AppColors.saffronLight,
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // Back
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.only(left: 8, top: 4),
              child: IconButton(
                icon: const Icon(Icons.arrow_back_ios_new,
                    color: AppColors.goldBright, size: 20),
                onPressed: () => Navigator.pop(context),
              ),
            ),
          ),

          // Scrollable form
          Positioned(
            top: 185,
            left: 0, right: 0, bottom: 0,
            child: FadeTransition(
              opacity: _fade,
              child: SlideTransition(
                position: _slide,
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(20, 0, 20, 32),
                  child: Form(
                    key: _formKey,
                    child: Container(
                      padding: const EdgeInsets.all(24),
                      decoration: BoxDecoration(
                        color: AppColors.white,
                        borderRadius: BorderRadius.circular(AppRadius.xl),
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.saffron.withOpacity(0.12),
                            blurRadius: 30,
                            offset: const Offset(0, 10),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // ── Name ──
                          _FieldLabel('Full Name'),
                          const SizedBox(height: 8),
                          _TempleField(
                            controller: _nameCtrl,
                            hint: 'Your good name',
                            prefixEmoji: '👤',
                            validator: (v) => (v == null || v.trim().isEmpty)
                                ? 'Please enter your name'
                                : null,
                          ),
                          const SizedBox(height: 18),

                          // ── Phone ──
                          _FieldLabel('Mobile Number'),
                          const SizedBox(height: 8),
                          _TempleField(
                            controller: _phoneCtrl,
                            hint: '10-digit number',
                            prefixEmoji: '📱',
                            prefixText: '+91 ',
                            keyboardType: TextInputType.phone,
                            inputFormatters: [
                              FilteringTextInputFormatter.digitsOnly,
                              LengthLimitingTextInputFormatter(10),
                            ],
                            validator: (v) =>
                            (v == null || v.length < 10)
                                ? 'Enter a valid 10-digit number'
                                : null,
                          ),
                          const SizedBox(height: 18),

                          // ── City ──
                          _FieldLabel('City'),
                          const SizedBox(height: 8),
                          _TempleField(
                            controller: _cityCtrl,
                            hint: 'Your city',
                            prefixEmoji: '🏙️',
                            validator: (v) =>
                            (v == null || v.trim().isEmpty)
                                ? 'Please enter your city'
                                : null,
                          ),
                          const SizedBox(height: 24),

                          // ── Dietary Preferences ──
                          const GoldDivider(),
                          const SizedBox(height: 20),
                          Text(
                            '🌿 My Dietary Practice',
                            style: GoogleFonts.notoSerif(
                              fontSize: 18,
                              fontWeight: FontWeight.w700,
                              color: AppColors.brownDark,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            'Select all that apply — helps us personalise your feed.',
                            style: GoogleFonts.crimsonPro(
                              fontSize: 14,
                              color: AppColors.brownMid,
                            ),
                          ),
                          const SizedBox(height: 16),
                          Wrap(
                            spacing: 10,
                            runSpacing: 10,
                            children: _prefs.entries.map((e) {
                              final active = e.value;
                              return GestureDetector(
                                onTap: () => setState(
                                        () => _prefs[e.key] = !active),
                                child: AnimatedContainer(
                                  duration: AppDuration.fast,
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 16, vertical: 10),
                                  decoration: BoxDecoration(
                                    color: active
                                        ? AppColors.saffron
                                        : AppColors.cream,
                                    borderRadius: BorderRadius.circular(
                                        AppRadius.pill),
                                    border: Border.all(
                                      color: active
                                          ? AppColors.saffron
                                          : AppColors.creamDark,
                                    ),
                                    boxShadow: active
                                        ? [
                                      BoxShadow(
                                        color: AppColors.saffron
                                            .withOpacity(0.3),
                                        blurRadius: 10,
                                      ),
                                    ]
                                        : [],
                                  ),
                                  child: Text(
                                    e.key,
                                    style: GoogleFonts.crimsonPro(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w600,
                                      color: active
                                          ? Colors.white
                                          : AppColors.brownMid,
                                    ),
                                  ),
                                ),
                              );
                            }).toList(),
                          ),

                          const SizedBox(height: 24),
                          const GoldDivider(),
                          const SizedBox(height: 18),

                          // ── Terms ──
                          GestureDetector(
                            onTap: () =>
                                setState(() => _agreed = !_agreed),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                AnimatedContainer(
                                  duration: AppDuration.fast,
                                  width: 24,
                                  height: 24,
                                  decoration: BoxDecoration(
                                    color: _agreed
                                        ? AppColors.saffron
                                        : Colors.transparent,
                                    borderRadius: BorderRadius.circular(6),
                                    border: Border.all(
                                      color: _agreed
                                          ? AppColors.saffron
                                          : AppColors.creamDark,
                                      width: 1.5,
                                    ),
                                  ),
                                  child: _agreed
                                      ? const Icon(Icons.check,
                                      color: Colors.white, size: 16)
                                      : null,
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: GestureDetector(
                                    onTap: () => Navigator.pushNamed(
                                        context, AppRoutes.signupTerms),
                                    child: RichText(
                                      text: TextSpan(
                                        style: GoogleFonts.crimsonPro(
                                          fontSize: 14,
                                          color: AppColors.brownMid,
                                          height: 1.5,
                                        ),
                                        children: [
                                          const TextSpan(
                                            text: 'I agree to Annapurna\'s ',
                                          ),
                                          TextSpan(
                                            text: 'Terms & Conditions',
                                            style: GoogleFonts.crimsonPro(
                                              fontSize: 14,
                                              color: AppColors.saffron,
                                              fontWeight: FontWeight.w700,
                                              decoration:
                                              TextDecoration.underline,
                                            ),
                                          ),
                                          const TextSpan(
                                            text:
                                            ' and affirm I am a pure vegetarian devotee.',
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),

                          const SizedBox(height: 28),

                          // ── Submit ──
                          _loading
                              ? const Center(
                            child: SizedBox(
                              width: 36,
                              height: 36,
                              child: CircularProgressIndicator(
                                strokeWidth: 3,
                                valueColor:
                                AlwaysStoppedAnimation<Color>(
                                    AppColors.saffron),
                              ),
                            ),
                          )
                              : GradientButton(
                            label: '🙏  Create My Account',
                            width: double.infinity,
                            onTap: _submit,
                          ),

                          const SizedBox(height: 20),

                          Center(
                            child: GestureDetector(
                              onTap: () => Navigator.pushReplacementNamed(
                                  context, AppRoutes.login),
                              child: RichText(
                                text: TextSpan(
                                  style: GoogleFonts.crimsonPro(
                                    fontSize: 15,
                                    color: AppColors.brownMid,
                                  ),
                                  children: [
                                    const TextSpan(
                                        text: 'Already a devotee? '),
                                    TextSpan(
                                      text: 'Log In',
                                      style: GoogleFonts.crimsonPro(
                                        fontSize: 15,
                                        color: AppColors.saffron,
                                        fontWeight: FontWeight.w700,
                                        decoration: TextDecoration.underline,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Terms & Conditions Screen  (route: AppRoutes.signupTerms)
// ─────────────────────────────────────────────────────────────────────────────
class SignupTermsScreen extends StatelessWidget {
  const SignupTermsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.cream,
      appBar: AppBar(
        backgroundColor: AppColors.brownDark,
        foregroundColor: AppColors.goldBright,
        title: Text(
          'Terms & Conditions',
          style: GoogleFonts.notoSerif(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: AppColors.goldBright,
          ),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new,
              color: AppColors.goldBright, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: AppColors.darkTemple,
                borderRadius: BorderRadius.circular(AppRadius.xl),
              ),
              child: Column(
                children: [
                  const Text('🛕', style: TextStyle(fontSize: 40)),
                  const SizedBox(height: 10),
                  Text(
                    'Annapurna Platform Agreement',
                    textAlign: TextAlign.center,
                    style: GoogleFonts.notoSerif(
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      color: AppColors.goldBright,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Last updated: January 2026',
                    style: GoogleFonts.crimsonPro(
                      fontSize: 13,
                      color: AppColors.saffronLight,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 28),

            // Sections
            ..._termsSections.map(
                  (s) => _TermsSection(title: s[0], body: s[1]),
            ),

            const SizedBox(height: 32),
            GradientButton(
              label: '✅  I Accept — Go Back',
              width: double.infinity,
              onTap: () => Navigator.pop(context),
            ),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  static const List<List<String>> _termsSections = [
    [
      '1. Our Sacred Commitment',
      'Annapurna is a 100% pure vegetarian platform. By creating an account, you acknowledge and support our non-negotiable commitment to zero cross-contamination and authentic ritual-pure food preparation.'
    ],
    [
      '2. User Eligibility',
      'By signing up, you confirm that you are at least 18 years of age and are a genuine pure vegetarian seeking authentic, devotion-driven food services.'
    ],
    [
      '3. Dietary Integrity',
      'You agree not to misuse the platform to order food for non-vegetarian purposes or attempt to circumvent our certified kitchen network. We reserve the right to suspend accounts that violate our purity standards.'
    ],
    [
      '4. Order & Delivery',
      'All orders are fulfilled by ATC-certified partner kitchens. Delivery times, availability, and menu items may vary by location and festival season. Advance booking is mandatory for bhog and ceremony orders.'
    ],
    [
      '5. Payments & Refunds',
      'Payments are processed securely via UPI, cards, and cash-on-delivery. Refunds are issued within 5-7 business days for cancelled or undelivered orders per our refund policy.'
    ],
    [
      '6. Privacy',
      'Your personal information is used solely to improve your experience on Annapurna. We do not sell, share, or use your data for non-vegetarian food advertising. Ever. See our full Privacy Policy for details.'
    ],
    [
      '7. Governing Law',
      'These Terms are governed by the laws of India. Disputes shall be subject to the exclusive jurisdiction of courts in Ahmedabad, Gujarat.'
    ],
  ];
}

// ─── Shared helpers ───────────────────────────────────────────────────────────

class _FieldLabel extends StatelessWidget {
  final String label;
  const _FieldLabel(this.label);

  @override
  Widget build(BuildContext context) {
    return Text(
      label,
      style: GoogleFonts.crimsonPro(
        fontSize: 13,
        fontWeight: FontWeight.w600,
        color: AppColors.brownMid,
        letterSpacing: 1,
      ),
    );
  }
}

class _TermsSection extends StatelessWidget {
  final String title;
  final String body;
  const _TermsSection({required this.title, required this.body});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: GoogleFonts.notoSerif(
              fontSize: 17,
              fontWeight: FontWeight.w700,
              color: AppColors.brownDark,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            body,
            style: GoogleFonts.crimsonPro(
              fontSize: 15,
              color: AppColors.brownMid,
              height: 1.75,
            ),
          ),
          const SizedBox(height: 4),
          Divider(color: AppColors.creamDark),
        ],
      ),
    );
  }
}

class _TempleField extends StatelessWidget {
  final TextEditingController controller;
  final String hint;
  final String prefixEmoji;
  final String? prefixText;
  final TextInputType keyboardType;
  final List<TextInputFormatter>? inputFormatters;
  final String? Function(String?)? validator;

  const _TempleField({
    required this.controller,
    required this.hint,
    required this.prefixEmoji,
    this.prefixText,
    this.keyboardType = TextInputType.text,
    this.inputFormatters,
    this.validator,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      inputFormatters: inputFormatters,
      validator: validator,
      style: GoogleFonts.notoSerif(
        fontSize: 16,
        color: AppColors.brownDark,
      ),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: GoogleFonts.crimsonPro(
          fontSize: 15,
          color: AppColors.brownMid.withOpacity(0.5),
        ),
        prefixIcon: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(prefixEmoji, style: const TextStyle(fontSize: 18)),
              if (prefixText != null) ...[
                const SizedBox(width: 6),
                Text(
                  prefixText!,
                  style: GoogleFonts.notoSerif(
                    fontSize: 16,
                    color: AppColors.brownDark,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ],
          ),
        ),
        prefixIconConstraints:
        const BoxConstraints(minWidth: 0, minHeight: 0),
        filled: true,
        fillColor: AppColors.cream,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.lg),
          borderSide: const BorderSide(color: AppColors.creamDark),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.lg),
          borderSide: const BorderSide(color: AppColors.creamDark),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.lg),
          borderSide: const BorderSide(color: AppColors.saffron, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.lg),
          borderSide: const BorderSide(color: AppColors.maroon, width: 1.5),
        ),
        contentPadding:
        const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      ),
    );
  }
}