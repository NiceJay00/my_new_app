import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class SignUpHeader extends StatelessWidget {
  const SignUpHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      width: double.infinity,
      height: 140,
      alignment: Alignment.centerLeft,
      padding: const EdgeInsetsDirectional.only(start: 24),
      child: Text(
        'CoLab',
        style: GoogleFonts.interTight(
          fontSize: 36,
          fontWeight: FontWeight.w600,
          color: theme.colorScheme.onSurface,
        ),
      ),
    );
  }
}
