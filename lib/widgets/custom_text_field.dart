import 'package:flutter/material.dart';
import 'package:synapse/widgets/synapse_icon.dart';

class CustomTextField extends StatelessWidget {
  final TextEditingController controller;
  final String hint;
  final String? svgIcon;
  final bool obscure;
  final Widget? suffixWidget;
  final TextInputType keyboardType;
  final String? Function(String?)? validator;
  final int maxLines;

  const CustomTextField({
    super.key,
    required this.controller,
    required this.hint,
    this.svgIcon,
    this.obscure = false,
    this.suffixWidget,
    this.keyboardType = TextInputType.text,
    this.validator,
    this.maxLines = 1,
  });

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    return TextFormField(
      controller: controller,
      obscureText: obscure,
      keyboardType: keyboardType,
      validator: validator,
      maxLines: maxLines,
      style: TextStyle(
        color: dark ? Colors.white : Colors.black87,
        fontSize: 15,
      ),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: TextStyle(color: Colors.grey.shade500),
        prefixIcon: svgIcon != null
            ? Padding(
                padding: const EdgeInsets.all(14),
                child: SynapseIcon(
                  svgIcon!,
                  size: 20,
                  color: Colors.grey.shade500,
                ),
              )
            : null,
        suffixIcon: suffixWidget,
      ),
    );
  }
}