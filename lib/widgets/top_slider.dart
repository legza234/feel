import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class TopSlider extends StatelessWidget {
  const TopSlider({super.key});

  @override
  Widget build(BuildContext context) {
    final sliders = [
      {
        "lottie": "assets/lotties/Welcome.json",
        "title": "Welcome Back!",
        "subtitle": "Let's make today amazing 💪",
        "color": Colors.orange.shade100,
      },
      {
        "lottie": "assets/lotties/Thinking.json",
        "title": "Thank you",
        "subtitle": "Thanks for using my app ",
        "color": Colors.blue.shade100,
      },
      {
        "lottie": "assets/lotties/Support.json",
        "title": "Can you support me?",
        "subtitle": "Please rate my app 🌟",
        "color": Colors.teal.shade100,
      },
      {
        "lottie": "assets/lotties/Rating Character Animation.json",
        "title": "Rate Us!",
        "subtitle": "Your feedback means a lot ❤️",
        "color": Colors.purple.shade100,
      },
    ];

    return CarouselSlider(
      options: CarouselOptions(
        height: 200,
        autoPlay: true,
        enlargeCenterPage: true,
        viewportFraction: 0.9,
      ),
      items: sliders.map((item) {
        return Container(
          margin: const EdgeInsets.symmetric(horizontal: 6),
          decoration: BoxDecoration(
            color: item["color"] as Color,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.black12,
                blurRadius: 6,
                offset: const Offset(2, 2),
              ),
            ],
          ),
          child: Row(
            children: [
              // ✏️ الكلام ناحية الشمال
              Expanded(
                flex: 2,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        item["title"] as String,
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,color: Colors.black
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        item["subtitle"] as String,
                        style: const TextStyle(
                          fontSize: 14,
                          color: Colors.black,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // 🎞 Lottie Animation ناحية اليمين
              Expanded(
                flex: 3,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8.0),
                  child: Lottie.asset(
                    item["lottie"] as String,
                    fit: BoxFit.contain,
                    repeat: true,
                  ),
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }
}
