import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class SignInHeader extends StatelessWidget {
  const SignInHeader({super.key});

  @override
  Widget build(BuildContext context) {
    // Use slightly narrower width and make the header flush to the top.
    final double maxWidth = MediaQuery.of(context).size.width * 0.86;
    return Container(
      // No top margin so the header is flush with the top of the stack/parent.
      margin: EdgeInsets.only(top: 60),
      alignment: Alignment.topCenter,
      // Material with elevation lets the header cast a shadow above the form.
      child: Material(
        color: const Color.fromARGB(0, 20, 20, 20),
        elevation: 8,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 4, sigmaY: 4),
            child: Container(
              // Slight opacity for a glass-like look while still allowing shadow.
              color: const Color.fromARGB(255, 49, 49, 49),
              height: 90,
              width: maxWidth,
              // Small internal padding so text isn't flush against the top edge.
              padding: const EdgeInsets.only(top: 6),
              alignment: Alignment.center,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Welcome Back',
                    style: GoogleFonts.workSans(
                      color: Colors.white,
                      fontSize: 36,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
