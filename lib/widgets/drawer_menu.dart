import 'package:flutter/material.dart';
import 'package:flutter_zoom_drawer/flutter_zoom_drawer.dart';
import 'package:provider/provider.dart';

import '../provider/locale_provider.dart';
import '../provider/them_provider.dart';

class DrawerMenu extends StatelessWidget {
  final ZoomDrawerController controller;
  const DrawerMenu({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context, listen: false);
    final localeProvider = Provider.of<LocaleProvider>(context, listen: false);

    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.blue, Colors.blue],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      padding: const EdgeInsets.only(top: 100, left: 20, right: 20, bottom: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const CircleAvatar(
            radius: 40,
            backgroundImage: AssetImage("assets/images/profile.png"),
          ),
          const SizedBox(height: 16),
          const Text(
            "Malek Ayman",
            style: TextStyle(
              fontSize: 22,
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 40),

          // 🔹 القايمة العادية
          buildMenuItem(Icons.home, "Home", () {
            controller.close?.call();
          }),
          buildMenuItem(Icons.favorite, "Favorites", () {}),
          buildMenuItem(Icons.settings, "Settings", () {}),
          buildMenuItem(Icons.info, "About", () {}),

          const Spacer(),

          // 🌙 زرار تغيير اللون
          buildMenuItem(Icons.brightness_6, " Theme", () {
            themeProvider.toggleTheme();
          }),

          // 🌍 زرار تغيير اللغة
          buildMenuItem(Icons.language, " Language", () {
            localeProvider.toggleLocale();
          }),

          const Divider(color: Colors.white54, thickness: 1, height: 30),

          // 🚪 تسجيل الخروج
          buildMenuItem(Icons.logout, "Logout", () {}),
        ],
      ),
    );
  }

  Widget buildMenuItem(IconData icon, String title, VoidCallback onTap) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10.0),
      child: GestureDetector(
        onTap: onTap,
        child: Row(
          children: [
            Icon(icon, color: Colors.white, size: 26),
            const SizedBox(width: 16),
            Text(
              title,
              style: const TextStyle(fontSize: 18, color: Colors.white),
            ),
          ],
        ),
      ),
    );
  }
}
