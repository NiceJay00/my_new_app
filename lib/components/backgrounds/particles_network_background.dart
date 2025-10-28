import 'package:flutter/material.dart';
import 'package:particles_network/particles_network.dart';

class SignInBackground extends StatelessWidget {
  final Size size;

  const SignInBackground({super.key, required this.size});

  @override
  Widget build(BuildContext context) 
  {
    // Expand to fill the parent container instead of using a fixed height.
    return 
      Stack(
        children: [
        ParticleNetwork(
          particleCount: 150,
          maxSpeed: 1.0,
          maxSize: 0.5,
          lineWidth: 0.5,
          lineDistance: 100,
          particleColor: const Color.fromARGB(255, 0, 0, 0),
          lineColor: const Color.fromARGB(255, 0, 0, 0),
          touchColor: const Color.fromARGB(255, 255, 0, 0),
          touchActivation: true,
          drawNetwork: true,
          fill: true,
          isComplex: false,
        ),
        ],
     ); 
  }
}


