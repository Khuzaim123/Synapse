import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:synapse/providers/auth_provider.dart';
import 'package:synapse/utils/helpers.dart';
import 'package:synapse/utils/svg_icons.dart';
import 'package:synapse/widgets/custom_text_field.dart';
import 'package:synapse/widgets/gradient_button.dart';
import 'package:synapse/widgets/synapse_icon.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final _emailCtrl = TextEditingController();

  @override
  void dispose() {
    _emailCtrl.dispose();
    super.dispose();
  }

  Future<void> _reset() async {
    final email = _emailCtrl.text.trim();
    if (email.isEmpty || !email.contains('@')) {
      Helpers.showSnackBar(context, 'Enter a valid email', isError: true);
      return;
    }

    final auth = context.read<AuthProvider>();
    await auth.resetPassword(email);
    if (mounted) {
      if (auth.error != null) {
        Helpers.showSnackBar(context, auth.error!, isError: true);
      } else {
        Helpers.showSnackBar(context, 'Reset link sent! Check your email.');
        Navigator.pop(context);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 28),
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
                'Reset Password',
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.w800),
              ),
              const SizedBox(height: 8),
              Text(
                'Enter your email and we\'ll send a reset link.',
                style: TextStyle(color: Colors.grey.shade500, fontSize: 15),
              ),
              const SizedBox(height: 40),
              CustomTextField(
                controller: _emailCtrl,
                hint: 'Email address',
                svgIcon: SynapseIcons.email,
                keyboardType: TextInputType.emailAddress,
              ),
              const SizedBox(height: 32),
              GradientButton(
                text: 'Send Reset Link',
                isLoading: auth.loading,
                onPressed: _reset,
              ),
            ],
          ),
        ),
      ),
    );
  }
}