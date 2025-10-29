import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../splash_theme.dart';

class SplashTitleSection extends StatelessWidget {
  const SplashTitleSection({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = SplashColors();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Co-Lab',
          style: GoogleFonts.interTight(
            fontSize: 24,
            fontWeight: FontWeight.w500,
            color: colors.primaryText,
          ),
        ),
        const SizedBox(height: 100),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Stay in the loop',
              style: GoogleFonts.inter(
                fontSize: 20,
                fontWeight: FontWeight.w400,
                color: colors.primaryText,
              ),
            ),
            Text(
              'Do not be locked out.',
              style: GoogleFonts.inter(
                fontSize: 26,
                fontWeight: FontWeight.w600,
                color: colors.accent,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
