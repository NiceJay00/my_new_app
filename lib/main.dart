import 'package:flutter/material.dart';
//import 'package:my_new_app/screens/splash_screen.dart';
import 'package:my_new_app/screens/signin_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget will act as the root and entrypoint of MyApp.

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const SignInScreen(),
    );
  }
}