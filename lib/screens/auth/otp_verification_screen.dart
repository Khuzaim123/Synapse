import 'dart:async';
import 'package:flutter/material.dart';
import 'package:pinput/pinput.dart';
import 'package:provider/provider.dart';
import 'package:synapse/config/theme.dart';
import 'package:synapse/providers/auth_provider.dart';
import 'package:synapse/screens/auth/complete_profile_screen.dart';
import 'package:synapse/services/email_service.dart';
import 'package:synapse/utils/helpers.dart';
import 'package:synapse/widgets/gradient_button.dart';

class OTPVerificationScreen extends StatefulWidget {
  final String email;
  final String password;
  final String correctOtp;

  const OTPVerificationScreen({
    super.key,
    required this.email,
    required this.password,
    required this.correctOtp,
  });

  @override
  State<OTPVerificationScreen> createState() => _OTPVerificationScreenState();
}

class _OTPVerificationScreenState extends State<OTPVerificationScreen> {
  final _otpController = TextEditingController();
  final _focusNode = FocusNode();
  int _secondsLeft = 60;
  Timer? _timer;
  bool _isExpired = false;
  int _attempts = 0;

  late String _currentOtp;
  bool _isResending = false;

  @override
  void initState() {
    super.initState();
    _currentOtp = widget.correctOtp;
    _startTimer();
  }

  void _startTimer() {
    setState(() {
      _secondsLeft = 60;
      _isExpired = false;
      _attempts = 0;
    });
    _otpController.clear();
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_secondsLeft > 0) {
        setState(() => _secondsLeft--);
      } else {
        setState(() => _isExpired = true);
        timer.cancel();
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _otpController.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  Future<void> _verifyOtp() async {
    if (_isExpired) return;

    final entered = _otpController.text;
    if (entered.length < 6) return;

    if (entered != _currentOtp) {
      _attempts++;
      if (_attempts >= 3) {
        setState(() => _isExpired = true);
        _timer?.cancel();
        Helpers.showSnackBar(
          context,
          'Too many failed attempts. Please resend OTP.',
          isError: true,
        );
      } else {
        Helpers.showSnackBar(
          context,
          'Invalid OTP. Please try again.',
          isError: true,
        );
        _otpController.clear();
      }
      return;
    }

    // Success - Create user
    final auth = context.read<AuthProvider>();
    final ok = await auth.signUpEmail(widget.email, widget.password);

    if (ok && mounted) {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (_) => const CompleteProfileScreen()),
      );
    } else if (!ok && mounted && auth.error != null) {
      Helpers.showSnackBar(context, auth.error!, isError: true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();
    final dark = Theme.of(context).brightness == Brightness.dark;

    final defaultPinTheme = PinTheme(
      width: 56,
      height: 64,
      textStyle: const TextStyle(fontSize: 24, fontWeight: FontWeight.w600),
      decoration: BoxDecoration(
        color: dark ? const Color(0xFF1F2937) : const Color(0xFFF3F4F6),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: dark ? Colors.white10 : Colors.grey.shade200),
      ),
    );

    return Scaffold(
      appBar: AppBar(
        leading: BackButton(color: dark ? Colors.white : Colors.black87),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(28),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Verify Email',
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.w800),
              ),
              const SizedBox(height: 8),
              Text(
                'We sent a code to ${widget.email}',
                style: TextStyle(
                  color: Colors.grey.shade500,
                  fontSize: 15,
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 40),

              Center(
                child: Pinput(
                  length: 6,
                  controller: _otpController,
                  focusNode: _focusNode,
                  defaultPinTheme: defaultPinTheme,
                  focusedPinTheme: defaultPinTheme.copyWith(
                    decoration: defaultPinTheme.decoration!.copyWith(
                      border: Border.all(
                        color: SynapseColors.primary,
                        width: 2,
                      ),
                    ),
                  ),
                  onCompleted: (_) => _verifyOtp(),
                ),
              ),

              const SizedBox(height: 32),

              Center(
                child: Text(
                  _isExpired
                      ? 'OTP Expired'
                      : '0:${_secondsLeft.toString().padLeft(2, '0')}',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    color:
                        _isExpired
                            ? SynapseColors.error
                            : SynapseColors.primary,
                  ),
                ),
              ),

              const SizedBox(height: 40),

              GradientButton(
                text: 'Verify OTP',
                isLoading: auth.loading,
                onPressed: _isExpired ? null : _verifyOtp,
              ),

              const SizedBox(height: 24),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Didn\'t receive the code? ',
                    style: TextStyle(color: Colors.grey.shade600),
                  ),
                  GestureDetector(
                    onTap:
                        (_isExpired && !_isResending)
                            ? () async {
                              setState(() => _isResending = true);
                              final newOtp =
                                  (100000 + DateTime.now().millisecond % 900000)
                                      .toString();

                              final success = await EmailService.sendOtpEmail(
                                recipientEmail: widget.email,
                                otp: newOtp,
                              );

                              if (mounted) setState(() => _isResending = false);

                              if (success) {
                                if (mounted) {
                                  setState(() => _currentOtp = newOtp);
                                  Helpers.showSnackBar(
                                    context,
                                    'New OTP has been sent successfully.',
                                  );
                                  _startTimer();
                                }
                              } else {
                                if (mounted) {
                                  Helpers.showSnackBar(
                                    context,
                                    'Failed to send OTP. Please try again.',
                                    isError: true,
                                  );
                                }
                              }
                            }
                            : null,
                    child:
                        _isResending
                            ? const SizedBox(
                              width: 16,
                              height: 16,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                            : Text(
                              'Resend',
                              style: TextStyle(
                                color:
                                    (_isExpired && !_isResending)
                                        ? SynapseColors.primary
                                        : Colors.grey.shade400,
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
    );
  }
}
