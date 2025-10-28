import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../splash_theme.dart';

class SplashButtonSection extends StatelessWidget {
  final VoidCallback onStartPressed;
  final SplashColors colors;

  const SplashButtonSection({
    super.key,
    required this.onStartPressed,
    required this.colors,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        SizedBox(
          width: 287.8,
          height: 40,
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: colors.primaryText,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              elevation: 0,
            ),
            onPressed: onStartPressed,
            child: Text(
              "Let's Get Started",
              style: GoogleFonts.interTight(
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
          ),
        ),
        const SizedBox(height: 12),
        Text(
          'By tapping on "Let\'s Get Started" you agree to our Terms and Privacy Policy',
          textAlign: TextAlign.center,
          style: GoogleFonts.inter(
            fontSize: 12,
            color: colors.secondaryText,
          ),
        ),
        const SizedBox(height: 20),
      ],
    );
  }
}
