import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Simple, shared email input field used across screens.
class EmailField extends StatelessWidget {
  final TextEditingController controller;
  final FocusNode? focusNode;
  final String label;
  final String hintText;
  final EdgeInsetsGeometry padding;
  final String? Function(String?)? validator;

  const EmailField({
    super.key,
    required this.controller,
    this.focusNode,
    this.label = 'Email',
    this.hintText = 'Enter your email...',
    this.padding = const EdgeInsets.fromLTRB(16, 12, 16, 0),
    this.validator,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: padding,
      child: TextFormField(
        controller: controller,
        focusNode: focusNode,
        autofillHints: const [AutofillHints.email],
        textInputAction: TextInputAction.next,
        keyboardType: TextInputType.emailAddress,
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
          hintText: hintText,
          hintStyle: GoogleFonts.plusJakartaSans(
            color: const Color(0xFF606A85),
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
          filled: true,
          fillColor: theme.colorScheme.surfaceContainerHighest.withAlpha(77),
          contentPadding: const EdgeInsets.fromLTRB(24, 24, 20, 24),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: theme.colorScheme.onSurfaceVariant, width: 2),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Color(0xFF6F61EF), width: 2),
          ),
        ),
        validator: validator ?? (value) {
          if (value == null || value.isEmpty) return 'Please enter your email';
          if (!value.contains('@') || !value.contains('.')) return 'Please enter a valid email';
          return null;
        },
      ),
    );
  }
}
