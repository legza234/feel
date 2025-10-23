import 'dart:math';
import 'package:flutter/material.dart';
import '../widgets/custom_card.dart';
import '../widgets/top_slider.dart';
import '../widgets/bottom_nav.dart';
import 'gym_screen.dart';
import 'happy_screen.dart';
import 'pet_screen.dart';
import 'student_screen.dart';
import 'work_screen.dart';
import 'sleep_screen.dart';
import 'travel_screen.dart';
import 'missyou_screen.dart';
import 'sad_screen.dart';
import 'package:flutter_zoom_drawer/flutter_zoom_drawer.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  late AnimationController _controller;
  final Random _random = Random();

  @override
  void initState() {
    super.initState();
    _controller =
    AnimationController(vsync: this, duration: const Duration(seconds: 15))
      ..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final cards = [
      {
        "title": "Pets",
        "subtitle": "Co-parent pets with your besties",
        "color": Colors.orange.shade100,
        "lottie": "assets/lotties/cats and dogs .json",
        "page":  PetScreen(petData: {},),
      },
      {
        "title": "Student",
        "subtitle": "Record fun activities",
        "color": Colors.pink.shade100,
        "lottie": "assets/lotties/STUDENT.json",
        "page": const StudentScreen(),
      },
      {
        "title": "Work",
        "subtitle": "Share your status anytime",
        "color": Colors.purple.shade100,
        "lottie": "assets/lotties/Working Online.json",
        "page": const WorkScreen(),
      },
      {
        "title": "Sleep",
        "subtitle": "Track and compare sleep",
        "color": Colors.blue.shade100,
        "lottie": "assets/lotties/sleepbanda.json",
        "page": const SleepScreen(),
      },
      {
        "title": "Travel",
        "subtitle": "Pin any fun stuff",
        "color": Colors.teal.shade100,
        "lottie": "assets/lotties/Tourists by car.json",
        "page": const TravelScreen(),
      },
      {
        "title": "Miss You",
        "subtitle": "Send 'Miss you!'",
        "color": Colors.pink.shade50,
        "lottie": "assets/lotties/you lose.json",
        "page": const MissYouScreen(),
      },
      {
        "title": "In Gym",
        "subtitle": "Stay strong and fit!",
        "color": Colors.grey.shade50,
        "lottie": "assets/lotties/gym.json",
        "page": const GymScreen(),
      },
      {
        "title": "Play Football",
        "subtitle": "Enjoy the game!",
        "color": Colors.green.shade50,
        "lottie": "assets/lotties/fiitball.json",
        "page": const MissYouScreen(),
      },
      {
        "title": "Happy",
        "subtitle": "Smile and stay positive!",
        "color": Colors.red.shade50,
        "lottie": "assets/lotties/Happy boy.json",
        "page": const HappyScreen(),
      },
      {
        "title": "Sad",
        "subtitle": "It's okay to feel down",
        "color": Colors.yellow.shade50,
        "lottie": "assets/lotties/Sad Emoji.json",
        "page": const SadScreen(),
      },
    ];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.menu,),
          onPressed: () {
            ZoomDrawer.of(context)?.toggle();
          },
        ),
      ),

      key: _scaffoldKey,
      bottomNavigationBar: const BottomNav(),

      body: Stack(
        children: [
          // 🫧 خلفية فقاعات متحركة
          AnimatedBuilder(
            animation: _controller,
            builder: (context, child) {
              return CustomPaint(
                painter: _BubblesPainter(_controller.value, _random),
                child: Container(),
              );
            },
          ),

          // 🎯 المحتوى
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [

                  const SizedBox(height: 8),
                  const TopSlider(),
                  const SizedBox(height: 24),
                  GridView.count(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    crossAxisCount: 2,
                    crossAxisSpacing: 16,
                    mainAxisSpacing: 16,
                    children: cards.map((card) {
                      return CustomCard(
                        title: card["title"] as String,
                        subtitle: card["subtitle"] as String,
                        color: card["color"] as Color,
                        lottiePath: card["lottie"] as String,
                        page: card["page"] as Widget,
                      );
                    }).toList(),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// 🎨 رسم الفقاعات
class _BubblesPainter extends CustomPainter {
  final double progress;
  final Random random;

  _BubblesPainter(this.progress, this.random);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = Colors.blue.withOpacity(0.1);

    for (int i = 0; i < 20; i++) {
      final x = (size.width / 20) * i + random.nextDouble() * 50;
      final y = size.height * (1 - ((progress + i * 0.05) % 1.0));
      final radius = 10 + random.nextDouble() * 30;
      canvas.drawCircle(Offset(x, y), radius, paint);
    }
  }

  @override
  bool shouldRepaint(covariant _BubblesPainter oldDelegate) => true;
}
