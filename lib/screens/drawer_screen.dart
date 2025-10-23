import 'package:flutter/material.dart';
import 'package:flutter_zoom_drawer/flutter_zoom_drawer.dart';
import '../widgets/drawer_menu.dart';
import 'home_screen.dart'; // الصفحة الرئيسية اللي عندك

class ZoomDrawerScreen extends StatefulWidget {
  const ZoomDrawerScreen({super.key});

  @override
  State<ZoomDrawerScreen> createState() => _ZoomDrawerScreenState();
}

class _ZoomDrawerScreenState extends State<ZoomDrawerScreen> {
  final ZoomDrawerController _controller = ZoomDrawerController();

  @override
  Widget build(BuildContext context) {
    return ZoomDrawer(
      controller: _controller,
      borderRadius: 30.0,
      showShadow: true,
      angle: -8.0,
      menuBackgroundColor: Colors.blue.shade400,
      slideWidth: MediaQuery.of(context).size.width * 0.65,
      openCurve: Curves.fastOutSlowIn,
      closeCurve: Curves.easeInOut,
      mainScreenTapClose: true,
      menuScreen: DrawerMenu(controller: _controller),
      mainScreen: const HomeScreen(),
    );
  }
}
