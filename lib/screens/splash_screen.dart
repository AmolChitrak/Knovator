import 'dart:async';
import 'package:flutter/material.dart';
import '../utils/appcolors.dart';
import 'home_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({Key? key}) : super(key: key);

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();

    Timer(const Duration(seconds: 4), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const HomeScreen()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width  = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "Welcome",
              style: TextStyle(
                fontSize: height * 0.035,   // responsive (28 on big screens)
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: height * 0.04),  // responsive spacing

            SizedBox(
              height: width * 0.1,
              width: width * 0.1,
              child: const CircularProgressIndicator(
                color: AppColors.iconColor,
                strokeWidth: 3,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
