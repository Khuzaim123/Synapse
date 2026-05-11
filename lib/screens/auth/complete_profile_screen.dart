import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:provider/provider.dart';
import 'package:synapse/config/theme.dart';
import 'package:synapse/providers/auth_provider.dart';
import 'package:synapse/screens/shell_screen.dart';
import 'package:synapse/utils/helpers.dart';
import 'package:synapse/utils/svg_icons.dart';
import 'package:synapse/widgets/custom_text_field.dart';
import 'package:synapse/widgets/gradient_button.dart';

class CompleteProfileScreen extends StatefulWidget {
  const CompleteProfileScreen({super.key});

  @override
  State<CompleteProfileScreen> createState() => _CompleteProfileScreenState();
}

class _CompleteProfileScreenState extends State<CompleteProfileScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _phoneCtrl = TextEditingController();
  final _dobCtrl = TextEditingController();
  final _bioCtrl = TextEditingController();
  String _gender = 'Prefer not to say';
  bool _loading = false;

  @override
  void dispose() {
    _nameCtrl.dispose();
    _phoneCtrl.dispose();
    _dobCtrl.dispose();
    _bioCtrl.dispose();
    super.dispose();
  }

  Future<void> _selectDate() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now().subtract(const Duration(days: 365 * 18)),
      firstDate: DateTime(1900),
      lastDate: DateTime.now().subtract(
        const Duration(days: 365 * 13),
      ), // Must be 13+
    );
    if (picked != null) {
      setState(() {
        _dobCtrl.text =
            "${picked.year}-${picked.month.toString().padLeft(2, '0')}-${picked.day.toString().padLeft(2, '0')}";
      });
    }
  }

  Future<void> _completeSetup() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _loading = true);

    final auth = context.read<AuthProvider>();
    if (auth.user == null) {
      setState(() => _loading = false);
      return;
    }

    try {
      await FirebaseFirestore.instance
          .collection('users')
          .doc(auth.user!.uid)
          .set({
            'name': _nameCtrl.text.trim(),
            'phone': _phoneCtrl.text.trim(),
            'dob': _dobCtrl.text.trim(),
            'gender': _gender,
            'bio': _bioCtrl.text.trim(),
            'email': auth.user!.email,
            'createdAt': FieldValue.serverTimestamp(),
          }, SetOptions(merge: true));

      if (mounted) {
        Navigator.of(context).pushAndRemoveUntil(
          MaterialPageRoute(builder: (_) => const ShellScreen()),
          (_) => false,
        );
      }
    } catch (e) {
      if (mounted)
        Helpers.showSnackBar(context, 'Error saving profile', isError: true);
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 28),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 40),
                const Text(
                  'Welcome!',
                  style: TextStyle(fontSize: 28, fontWeight: FontWeight.w800),
                ),
                const SizedBox(height: 8),
                Text(
                  'Let\'s complete your profile',
                  style: TextStyle(color: Colors.grey.shade500, fontSize: 15),
                ),
                const SizedBox(height: 40),

                CustomTextField(
                  controller: _nameCtrl,
                  hint: 'Full Name',
                  svgIcon: SynapseIcons.profile,
                  validator: (v) => v!.isEmpty ? 'Enter your name' : null,
                ),
                const SizedBox(height: 16),

                CustomTextField(
                  controller: _phoneCtrl,
                  hint: 'Phone Number (e.g. +1 234...)',
                  svgIcon:
                      SynapseIcons.connection, // placeholder icon for phone
                  keyboardType: TextInputType.phone,
                  validator:
                      (v) => v!.isEmpty ? 'Enter your phone number' : null,
                ),
                const SizedBox(height: 16),

                GestureDetector(
                  onTap: _selectDate,
                  child: AbsorbPointer(
                    child: CustomTextField(
                      controller: _dobCtrl,
                      hint: 'Date of Birth (13+)',
                      svgIcon: SynapseIcons.warning, // placeholder for calendar
                      validator:
                          (v) =>
                              v!.isEmpty ? 'Select your date of birth' : null,
                    ),
                  ),
                ),
                const SizedBox(height: 16),

                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  decoration: BoxDecoration(
                    color:
                        dark
                            ? const Color(0xFF1F2937)
                            : const Color(0xFFF3F4F6),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: DropdownButtonHideUnderline(
                    child: DropdownButton<String>(
                      value: _gender,
                      isExpanded: true,
                      items: const [
                        DropdownMenuItem(value: 'Male', child: Text('Male')),
                        DropdownMenuItem(
                          value: 'Female',
                          child: Text('Female'),
                        ),
                        DropdownMenuItem(value: 'Other', child: Text('Other')),
                        DropdownMenuItem(
                          value: 'Prefer not to say',
                          child: Text('Prefer not to say'),
                        ),
                      ],
                      onChanged: (v) {
                        if (v != null) setState(() => _gender = v);
                      },
                    ),
                  ),
                ),
                const SizedBox(height: 16),

                CustomTextField(
                  controller: _bioCtrl,
                  hint: 'Bio/About Me (optional)',
                  svgIcon: SynapseIcons.chat,
                  maxLines: 3,
                ),
                const SizedBox(height: 40),

                GradientButton(
                  text: 'Complete Setup',
                  isLoading: _loading,
                  onPressed: _completeSetup,
                ),
                const SizedBox(height: 40),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
