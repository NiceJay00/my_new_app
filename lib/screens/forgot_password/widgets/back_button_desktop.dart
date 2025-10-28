import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class BackButtonDesktop extends StatelessWidget {
  const BackButtonDesktop({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
      child: Row(
        children: [
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 12),
            child: Icon(Icons.arrow_back_rounded, color: Color(0xFF15161E), size: 24),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 12),
            child: Text(
              'Back',
              style: GoogleFonts.plusJakartaSans(
                color: const Color(0xFF15161E),
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
