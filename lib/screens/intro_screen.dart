import 'package:feel/screens/drawer_screen.dart';
import 'package:flutter/material.dart';
import 'package:liquid_swipe/liquid_swipe.dart';
import 'package:lottie/lottie.dart';
import 'home_screen.dart';

class IntroScreen extends StatelessWidget {
  const IntroScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final pages = <Widget>[
      _buildPage(
        context: context,
        color: Colors.blueAccent,
        title: "أهلاً بيك!",
        subtitle: "اكتشف طريقة جديدة للاسترخاء والشعور بالراحة 🌿",
        lottie: "assets/lotties/Welcome.json",
      ),
      _buildPage(
        context: context,
        color: Colors.deepPurpleAccent,
        title: "تتبع حالتك المزاجية",
        subtitle: "افهم مشاعرك بشكل أفضل كل يوم 💭",
        lottie: "assets/lotties/Thinking.json",
      ),
      _buildPage(
        context: context,
        color: Colors.teal,
        title: "خليك إيجابي",
        subtitle: "خطوات صغيرة كل يوم بتعمل فرق كبير 💫",
        lottie: "assets/lotties/Rating Character Animation.json",
        showButton: true,
      ),
    ];

    return Scaffold(
      body: SizedBox.expand( // دي بتخلي الـ LiquidSwipe ياخد الشاشة كلها بالظبط
        child: LiquidSwipe(
          pages: pages,
          enableLoop: false,
          fullTransitionValue: 300,
          waveType: WaveType.liquidReveal,
          positionSlideIcon: 0.8,
          slideIconWidget: const Icon(Icons.arrow_back_ios, color: Colors.white),
        ),
      ),
    );
  }

  Widget _buildPage({
    required BuildContext context,
    required Color color,
    required String title,
    required String subtitle,
    required String lottie,
    bool showButton = false,
  }) {
    return Container(
      width: double.infinity,
      height: double.infinity,
      color: color,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Lottie.asset(lottie, height: 300, fit: BoxFit.contain),
          const SizedBox(height: 40),
          Text(
            title,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 30,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 30),
            child: Text(
              subtitle,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Colors.white70,
                fontSize: 16,
              ),
            ),
          ),
          if (showButton) ...[
            const SizedBox(height: 40),
            ElevatedButton(
              onPressed: () {
                Navigator.of(context).pushReplacement(
                  MaterialPageRoute(builder: (_) => const ZoomDrawerScreen()),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: color,
                padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
              child: const Text(
                "ابدأ الآن",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
