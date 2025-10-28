import 'package:flutter/material.dart';

class SignInBackground extends StatelessWidget {
  final Size size;

  const SignInBackground({super.key, required this.size});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: size.height * 0.55,
      child: Image.asset(
        'assets/images/signin_screen.jpg',
        fit: BoxFit.cover,
      ),
    );
  }
}
