import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class CustomCard extends StatefulWidget {
  final String title;
  final String subtitle;
  final Color color;
  final String lottiePath;
  final Widget page;

  const CustomCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.color,
    required this.lottiePath,
    required this.page,
  });

  @override
  State<CustomCard> createState() => _CustomCardState();
}

class _CustomCardState extends State<CustomCard> {
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) {
        // لما المستخدم يلمس الكارت
        setState(() => _isPressed = true);
      },
      onTapUp: (_) async {
        // يرجع الحجم الطبيعي ويفتح الصفحة
        await Future.delayed(const Duration(milliseconds: 100));
        setState(() => _isPressed = false);
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => widget.page),
        );
      },
      onTapCancel: () {
        // لو المستخدم لغى اللمسة
        setState(() => _isPressed = false);
      },
      child: AnimatedScale(
        scale: _isPressed ? 1.08 : 1.0, // 👈 تكبير بسيط عند اللمس
        duration: const Duration(milliseconds: 150),
        curve: Curves.easeOut,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          curve: Curves.easeOut,
          decoration: BoxDecoration(
            color: widget.color,
            borderRadius: BorderRadius.circular(20),
            boxShadow: _isPressed
                ? [
              BoxShadow(
                color: Colors.black,
                blurRadius: 12,
                offset: const Offset(0, 6),
              )
            ]
                : [
              BoxShadow(
                color: Colors.black38,
                blurRadius: 6,
                offset: const Offset(3, 3),
              )
            ],
          ),
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Expanded(
                child: Lottie.asset(
                  widget.lottiePath,
                  fit: BoxFit.contain,
                  repeat: true,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                widget.title,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,color: Colors.black
                ),
              ),
              const SizedBox(height: 4),
              Text(
                widget.subtitle,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 12,
                  color: Colors.black,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
