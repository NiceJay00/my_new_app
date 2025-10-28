import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ForgotPasswordDescription extends StatelessWidget {
  const ForgotPasswordDescription({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
      child: Text(
        'We will send you an email with a link to reset your password. Please enter the email associated with your account below.',
        style: GoogleFonts.inter(
          color: const Color(0xFF606A85),
          fontSize: 14,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}
