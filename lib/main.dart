import 'package:flutter/material.dart';
import 'package:my_new_app/screens/splashScreen.dart';


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: const Text('thanks nigga'),
        ),
        body: const Center(
          child: Text('This is stupid'),
        ),
      ),
    );
  }
}