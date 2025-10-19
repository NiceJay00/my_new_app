import 'package:flutter/material.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
      ),
      extendBodyBehindAppBar: true,
      body: Stack(
        children: [
          Image.asset('assets/images/SplashScreen_Background_(Compressed).jpg',
          fit: BoxFit.cover,
          width: double.infinity,
          height: double.infinity,),
          const SafeArea(
              child: Text('Splash Screen'))

        ],
      ),

    );
  }

}