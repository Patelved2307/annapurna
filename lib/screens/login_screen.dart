// lib/screens/login_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';
import '../theme/app_constants.dart';
import '../widgets/common_widgets.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen>
    with SingleTickerProviderStateMixin {
  final _formKey = GlobalKey<FormState>();
  final _phoneCtrl = TextEditingController();
  final _otpCtrl = TextEditingController();

  late AnimationController _fadeCtrl;
  late Animation<double> _fade;

  bool _otpSent = false;
  bool _loading = false;

  @override
  void initState() {
    super.initState();
    _fadeCtrl = AnimationController(
      vsync: this,
      duration: AppDuration.slow,
    )..forward();
    _fade = CurvedAnimation(parent: _fadeCtrl, curve: Curves.easeOut);
  }

  @override
  void dispose() {
    _fadeCtrl.dispose();
    _phoneCtrl.dispose();
    _otpCtrl.dispose();
    super.dispose();
  }

  Future<void> _sendOtp() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _loading = true);
    await Future.delayed(const Duration(seconds: 1)); // simulate network
    if (mounted) setState(() { _otpSent = true; _loading = false; });
  }

  Future<void> _verifyOtp() async {
    if (_otpCtrl.text.length < 4) return;
    setState(() => _loading = true);
    await Future.delayed(const Duration(seconds: 1));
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
          // Warm top arc
          Positioned(
            top: 0, left: 0, right: 0,
            child: Container(
              height: 280,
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
                    const Text('🪔', style: TextStyle(fontSize: 48)),
                    const SizedBox(height: 12),
                    Text(
                      'Namaste 🙏',
                      style: GoogleFonts.notoSerif(
                        fontSize: 30,
                        fontWeight: FontWeight.w700,
                        color: AppColors.goldBright,
                      ),
                    ),
                    Text(
                      'Welcome back, Devotee',
                      style: GoogleFonts.crimsonPro(
                        fontSize: 16,
                        color: AppColors.saffronLight,
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // Back button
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

          // Form card
          Positioned(
            top: 240,
            left: 20,
            right: 20,
            child: FadeTransition(
              opacity: _fade,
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
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        _otpSent ? 'Enter OTP' : 'Enter Mobile Number',
                        style: GoogleFonts.notoSerif(
                          fontSize: 22,
                          fontWeight: FontWeight.w700,
                          color: AppColors.brownDark,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        _otpSent
                            ? 'We sent a 4-digit code to +91 ${_phoneCtrl.text}'
                            : 'We\'ll send you a one-time password',
                        style: GoogleFonts.crimsonPro(
                          fontSize: 15,
                          color: AppColors.brownMid,
                        ),
                      ),
                      const SizedBox(height: 24),

                      if (!_otpSent) ...[
                        // Phone field
                        _TempleField(
                          controller: _phoneCtrl,
                          label: 'Mobile Number',
                          hint: '10-digit mobile number',
                          prefixEmoji: '📱',
                          prefixText: '+91 ',
                          keyboardType: TextInputType.phone,
                          inputFormatters: [
                            FilteringTextInputFormatter.digitsOnly,
                            LengthLimitingTextInputFormatter(10),
                          ],
                          validator: (v) {
                            if (v == null || v.length < 10) {
                              return 'Enter a valid 10-digit number';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 24),
                        _loading
                            ? const Center(child: _SaffronLoader())
                            : GradientButton(
                          label: 'Send OTP  →',
                          width: double.infinity,
                          onTap: _sendOtp,
                        ),
                      ] else ...[
                        // OTP field
                        _OtpRow(controller: _otpCtrl),
                        const SizedBox(height: 24),
                        _loading
                            ? const Center(child: _SaffronLoader())
                            : GradientButton(
                          label: '🙏  Verify & Continue',
                          width: double.infinity,
                          onTap: _verifyOtp,
                        ),
                        const SizedBox(height: 14),
                        Center(
                          child: TextButton(
                            onPressed: () =>
                                setState(() => _otpSent = false),
                            child: Text(
                              'Change Number',
                              style: GoogleFonts.crimsonPro(
                                fontSize: 15,
                                color: AppColors.saffron,
                                decoration: TextDecoration.underline,
                              ),
                            ),
                          ),
                        ),
                      ],

                      const SizedBox(height: 20),
                      const GoldDivider(),
                      const SizedBox(height: 20),

                      Center(
                        child: GestureDetector(
                          onTap: () => Navigator.pushReplacementNamed(
                              context, AppRoutes.signup),
                          child: RichText(
                            text: TextSpan(
                              style: GoogleFonts.crimsonPro(
                                fontSize: 15,
                                color: AppColors.brownMid,
                              ),
                              children: [
                                const TextSpan(text: 'New devotee? '),
                                TextSpan(
                                  text: 'Create account',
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
        ],
      ),
    );
  }
}

// ─── Sub-widgets ──────────────────────────────────────────────────────────────

class _TempleField extends StatelessWidget {
  final TextEditingController controller;
  final String label;
  final String hint;
  final String prefixEmoji;
  final String? prefixText;
  final TextInputType keyboardType;
  final List<TextInputFormatter>? inputFormatters;
  final String? Function(String?)? validator;

  const _TempleField({
    required this.controller,
    required this.label,
    required this.hint,
    required this.prefixEmoji,
    this.prefixText,
    this.keyboardType = TextInputType.text,
    this.inputFormatters,
    this.validator,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: GoogleFonts.crimsonPro(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: AppColors.brownMid,
            letterSpacing: 1,
          ),
        ),
        const SizedBox(height: 8),
        TextFormField(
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
              borderSide:
              const BorderSide(color: AppColors.maroon, width: 1.5),
            ),
            contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          ),
        ),
      ],
    );
  }
}

class _OtpRow extends StatelessWidget {
  final TextEditingController controller;
  const _OtpRow({required this.controller});

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      keyboardType: TextInputType.number,
      maxLength: 4,
      textAlign: TextAlign.center,
      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
      style: GoogleFonts.notoSerif(
        fontSize: 28,
        fontWeight: FontWeight.w700,
        color: AppColors.brownDark,
        letterSpacing: 16,
      ),
      decoration: InputDecoration(
        counterText: '',
        hintText: '• • • •',
        hintStyle: GoogleFonts.notoSerif(
          fontSize: 28,
          color: AppColors.brownMid.withOpacity(0.3),
          letterSpacing: 16,
        ),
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
        contentPadding: const EdgeInsets.symmetric(vertical: 18),
      ),
    );
  }
}

class _SaffronLoader extends StatelessWidget {
  const _SaffronLoader();

  @override
  Widget build(BuildContext context) {
    return const SizedBox(
      width: 36,
      height: 36,
      child: CircularProgressIndicator(
        strokeWidth: 3,
        valueColor: AlwaysStoppedAnimation<Color>(AppColors.saffron),
      ),
    );
  }
}