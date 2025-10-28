import 'package:flutter/material.dart';
import 'dart:async';
import 'package:lottie/lottie.dart'; // ✅ استورد مكتبة لوتي
import 'intro_screen.dart'; // ✅ استورد صفحة الانترو

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  double _scale = 0.5;

  @override
  void initState() {
    super.initState();

    // تأثير تكبير اللوجو
    Future.delayed(const Duration(milliseconds: 300), () {
      setState(() => _scale = 1.0);
    });

    // بعد 3 ثواني ينتقل لصفحة الانترو
    Future.delayed(const Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const IntroScreen()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blueAccent,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Spacer(), // علشان نخلي اللوجو في النص
          Center(
            child: AnimatedScale(
              scale: _scale,
              duration: const Duration(seconds:5),
              curve: Curves.easeOutBack,
              child: Image.asset(
                "assets/mims_image/Feel.png",
                width: 180,
              ),
            ),
          ),
          const Spacer(),
          // ✅ الأنيميشن في الأسفل
          Lottie.asset(
            "assets/lotties/welcom.json", // هنا حط مسار ملف اللوتي بتاعك
            width: 150,
            height: 150,
            fit: BoxFit.contain,
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}
