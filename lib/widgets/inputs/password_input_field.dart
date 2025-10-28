import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Reusable password input field. Parent can manage visibility state and
/// pass an optional suffix icon (e.g. visibility toggle).
class PasswordInputField extends StatelessWidget {
  final TextEditingController controller;
  final FocusNode? focusNode;
  final String label;
  final bool obscure;
  final String? Function(String?)? validator;
  final Widget? suffixIcon;
  final EdgeInsetsGeometry padding;

  const PasswordInputField({
    super.key,
    required this.controller,
    this.focusNode,
    this.label = 'Password',
    this.obscure = true,
    this.validator,
    this.suffixIcon,
    this.padding = const EdgeInsets.fromLTRB(16, 12, 16, 0),
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: padding,
      child: TextFormField(
        controller: controller,
        focusNode: focusNode,
        obscureText: obscure,
        textInputAction: TextInputAction.next,
        style: GoogleFonts.plusJakartaSans(
          color: const Color(0xFF15161E),
          fontSize: 14,
          fontWeight: FontWeight.w500,
        ),
        decoration: InputDecoration(
          labelText: label,
          labelStyle: GoogleFonts.plusJakartaSans(
            color: const Color(0xFF606A85),
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
          filled: true,
          // avoid deprecated withOpacity usage
          fillColor: theme.colorScheme.surfaceContainerHighest.withAlpha(77),
          contentPadding: const EdgeInsets.fromLTRB(24, 24, 20, 24),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: theme.colorScheme.onSurfaceVariant, width: 2),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: theme.colorScheme.primary, width: 2),
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Color(0xFFFF5963), width: 2),
          ),
          focusedErrorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Color(0xFFFF5963), width: 2),
          ),
          suffixIcon: suffixIcon,
        ),
        validator: validator,
      ),
    );
  }
}
