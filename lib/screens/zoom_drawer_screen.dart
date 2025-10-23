import 'package:flutter/material.dart';
import 'package:flutter_zoom_drawer/flutter_zoom_drawer.dart';
import '../widgets/drawer_menu.dart';
import 'home_screen.dart'; // الصفحة الرئيسية اللي بتظهر قدام المستخدم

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
      style: DrawerStyle.defaultStyle,
      borderRadius: 24,
      angle: -10,
      slideWidth: MediaQuery.of(context).size.width * 0.65,
      menuScreen: DrawerMenu(controller: _controller),
      mainScreen: const HomeScreen(),
      showShadow: true,
    );
  }
}
