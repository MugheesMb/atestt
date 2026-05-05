import 'package:flutter/material.dart';
import 'package:scranwheel/presentation/widgets/animation_dots.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromARGB(255, 239, 134, 29),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset('asset/logo2.png', width: 310, height: 190),
            const SizedBox(height: 25),

            const Text(
              'ScranWheel',
              style: TextStyle(
                color: Colors.white,
                fontSize: 36,
                fontWeight: FontWeight.bold,
                letterSpacing: 0.8,
              ),
            ),

            const Text(
              'Your next meal awaits...',
              style: TextStyle(
                color: Color.fromARGB(255, 255, 255, 255),
                fontSize: 15,
                fontWeight: FontWeight.w400,
              ),
            ),

            const SizedBox(height: 45),

            const AnimatedDots(),
          ],
        ),
      ),
    );
  }
}
