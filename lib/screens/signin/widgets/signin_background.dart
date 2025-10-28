import 'package:flutter/material.dart';

class SignInBackground extends StatelessWidget {
  final Size size;

  const SignInBackground({super.key, required this.size});

  @override
  Widget build(BuildContext context) {
    // Expand to fill the parent container instead of using a fixed height.
    return SizedBox.expand(
      child: Image.asset(
        'assets/images/signin_background.jpg',
        fit: BoxFit.cover,
      ),
    );
  }
}

