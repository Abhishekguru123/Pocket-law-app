import 'package:flutter/material.dart';

import 'homeshell.dart';   // <-- Change path based on your project structure

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {

  @override
  void initState() {
    super.initState();

    // Navigate after a delay
    Future.delayed(const Duration(seconds: 2), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => HomeShell()), // your main screen
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,   // WHITE BACKGROUND
      body: Center(
        child: SizedBox(
          width: 350,   // adjust size
          height: 350,
          child: Image.asset(
            "assets/image/splashlogo.png", // <-- replace with your splash image
            fit: BoxFit.contain,
          ),
        ),
      ),
    );
  }
}
