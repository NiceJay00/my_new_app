import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:my_new_app/navigation/app_routes.dart';

class SignInFooter extends StatelessWidget {
  const SignInFooter({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          "Do not have an account? ",
          style: GoogleFonts.inter(color: Colors.white),
        ),
        TextButton(
          onPressed: () {
            Navigator.pushNamed(context, AppRoutes.signUp);
          },
          child: Text(
            "Sign Up",
            style: GoogleFonts.inter(
              color: Colors.orangeAccent,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ],
    );
  }
}
