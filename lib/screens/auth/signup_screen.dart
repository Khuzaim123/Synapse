import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:synapse/config/theme.dart';
import 'package:synapse/providers/auth_provider.dart';
import 'package:synapse/screens/shell_screen.dart';
import 'package:synapse/screens/auth/otp_verification_screen.dart';
import 'package:synapse/services/email_service.dart';
import 'package:synapse/utils/helpers.dart';
import 'package:synapse/utils/svg_icons.dart';
import 'package:synapse/widgets/custom_text_field.dart';
import 'package:synapse/widgets/gradient_button.dart';
import 'package:synapse/widgets/synapse_icon.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailCtrl = TextEditingController();
  final _passCtrl = TextEditingController();
  final _confirmCtrl = TextEditingController();
  bool _obscure = true;

  @override
  void dispose() {
    _emailCtrl.dispose();
    _passCtrl.dispose();
    _confirmCtrl.dispose();
    super.dispose();
  }

  bool _sendingOtp = false;

  Future<void> _signUp() async {
    if (!_formKey.currentState!.validate()) return;
    final auth = context.read<AuthProvider>();

    if (!auth.firebaseReady) {
      Navigator.of(context).pushAndRemoveUntil(
        MaterialPageRoute(builder: (_) => const ShellScreen()),
        (_) => false,
      );
      return;
    }

    setState(() => _sendingOtp = true);

    // Generate random 6-digit OTP
    final randomOtp = (100000 + DateTime.now().millisecond % 900000).toString();

    final success = await EmailService.sendOtpEmail(
      recipientEmail: _emailCtrl.text.trim(),
      otp: randomOtp,
    );

    if (mounted) setState(() => _sendingOtp = false);

    if (!success) {
      if (mounted) {
        Helpers.showSnackBar(
          context,
          'Failed to send OTP email. Please check your connection.',
          isError: true,
        );
      }
      return;
    }

    if (mounted) {
      Navigator.of(context).push(
        MaterialPageRoute(
          builder:
              (_) => OTPVerificationScreen(
                email: _emailCtrl.text.trim(),
                password: _passCtrl.text,
                correctOtp:
                    randomOtp, // We pass the correct OTP to verify against
              ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 28),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 16),
                GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: SynapseIcon(
                    SynapseIcons.arrowBack,
                    size: 24,
                    color: Theme.of(context).iconTheme.color,
                  ),
                ),
                const SizedBox(height: 32),
                const Text(
                  'Create Account',
                  style: TextStyle(fontSize: 28, fontWeight: FontWeight.w800),
                ),
                const SizedBox(height: 8),
                Text(
                  'Start your AI journey with Synapse',
                  style: TextStyle(color: Colors.grey.shade500, fontSize: 15),
                ),
                const SizedBox(height: 40),

                CustomTextField(
                  controller: _emailCtrl,
                  hint: 'Email address',
                  svgIcon: SynapseIcons.email,
                  keyboardType: TextInputType.emailAddress,
                  validator: (v) {
                    if (v == null || v.isEmpty) return 'Enter your email';
                    if (!v.contains('@')) return 'Invalid email';
                    return null;
                  },
                ),
                const SizedBox(height: 16),

                CustomTextField(
                  controller: _passCtrl,
                  hint: 'Password',
                  svgIcon: SynapseIcons.key,
                  obscure: _obscure,
                  validator: (v) {
                    if (v == null || v.isEmpty) return 'Enter a password';
                    if (v.length < 6) return 'Minimum 6 characters';
                    return null;
                  },
                  suffixWidget: GestureDetector(
                    onTap: () => setState(() => _obscure = !_obscure),
                    child: Padding(
                      padding: const EdgeInsets.all(14),
                      child: SynapseIcon(
                        _obscure ? SynapseIcons.eyeOff : SynapseIcons.eye,
                        size: 20,
                        color: Colors.grey.shade500,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 16),

                CustomTextField(
                  controller: _confirmCtrl,
                  hint: 'Confirm password',
                  svgIcon: SynapseIcons.check,
                  obscure: true,
                  validator: (v) {
                    if (v != _passCtrl.text) return 'Passwords do not match';
                    return null;
                  },
                ),
                const SizedBox(height: 32),

                GradientButton(
                  text: 'Create Account',
                  isLoading: auth.loading || _sendingOtp,
                  onPressed: _sendingOtp ? null : _signUp,
                ),
                const SizedBox(height: 24),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Already have an account? ',
                      style: TextStyle(color: Colors.grey.shade600),
                    ),
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: const Text(
                        'Sign In',
                        style: TextStyle(
                          color: SynapseColors.primary,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
