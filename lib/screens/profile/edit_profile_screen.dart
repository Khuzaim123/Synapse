import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:provider/provider.dart';
import 'package:synapse/providers/auth_provider.dart';
import 'package:synapse/utils/helpers.dart';
import 'package:synapse/utils/svg_icons.dart';
import 'package:synapse/widgets/custom_text_field.dart';
import 'package:synapse/widgets/gradient_button.dart';

class EditProfileScreen extends StatefulWidget {
  final Map<String, dynamic> initialData;
  const EditProfileScreen({super.key, required this.initialData});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameCtrl;
  late final TextEditingController _phoneCtrl;
  late final TextEditingController _dobCtrl;
  late final TextEditingController _bioCtrl;
  late String _gender;
  bool _loading = false;

  @override
  void initState() {
    super.initState();
    _nameCtrl = TextEditingController(text: widget.initialData['name'] ?? '');
    _phoneCtrl = TextEditingController(text: widget.initialData['phone'] ?? '');
    _dobCtrl = TextEditingController(text: widget.initialData['dob'] ?? '');
    _bioCtrl = TextEditingController(text: widget.initialData['bio'] ?? '');
    _gender = widget.initialData['gender'] ?? 'Prefer not to say';
  }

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
      lastDate: DateTime.now().subtract(const Duration(days: 365 * 13)),
    );
    if (picked != null) {
      setState(() {
        _dobCtrl.text =
            "${picked.year}-${picked.month.toString().padLeft(2, '0')}-${picked.day.toString().padLeft(2, '0')}";
      });
    }
  }

  Future<void> _saveProfile() async {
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
          .update({
            'name': _nameCtrl.text.trim(),
            'phone': _phoneCtrl.text.trim(),
            'dob': _dobCtrl.text.trim(),
            'gender': _gender,
            'bio': _bioCtrl.text.trim(),
          });

      if (mounted) {
        Helpers.showSnackBar(context, 'Profile updated successfully!');
        Navigator.pop(context, true);
      }
    } catch (e) {
      if (mounted)
        Helpers.showSnackBar(context, 'Error updating profile', isError: true);
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        leading: BackButton(color: dark ? Colors.white : Colors.black87),
        title: const Text('Edit Profile'),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 20),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomTextField(
                  controller: _nameCtrl,
                  hint: 'Full Name',
                  svgIcon: SynapseIcons.profile,
                  validator: (v) => v!.isEmpty ? 'Enter your name' : null,
                ),
                const SizedBox(height: 16),

                CustomTextField(
                  controller: _phoneCtrl,
                  hint: 'Phone Number',
                  svgIcon: SynapseIcons.connection,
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
                      svgIcon: SynapseIcons.warning,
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
                  hint: 'Bio/About Me',
                  svgIcon: SynapseIcons.chat,
                  maxLines: 3,
                ),
                const SizedBox(height: 40),

                GradientButton(
                  text: 'Save Changes',
                  isLoading: _loading,
                  onPressed: _saveProfile,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
