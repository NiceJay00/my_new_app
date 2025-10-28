import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class SignInSocialRow extends StatelessWidget {
  const SignInSocialRow({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: const [
        Icon(Icons.facebook, color: Colors.white, size: 36),
        FaIcon(FontAwesomeIcons.github, color: Colors.white, size: 36),
        FaIcon(FontAwesomeIcons.google, color: Colors.white, size: 36),
      ],
    );
  }
}
