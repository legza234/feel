import 'package:feel/widgets/info_card.dart';
import 'package:flutter/material.dart';

class MissYouScreen extends StatelessWidget {
  const MissYouScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cards = [
      {
        "title": "Friends",
        "image": "assets/mims_image/9168f2df6e3f7859fb11d65b5e2f6dbc.jpg",
        "color": Colors.pink.shade100,
      },
      {
        "title": "Messages",
        "image": "assets/mims_image/9168f2df6e3f7859fb11d65b5e2f6dbc.jpg",
        "color": Colors.blue.shade100,
      },
      {
        "title": "Memories",
        "image": "assets/mims_image/9168f2df6e3f7859fb11d65b5e2f6dbc.jpg",
        "color": Colors.orange.shade100,
      },
      {
        "title": "Support",
        "image": "assets/mims_image/9168f2df6e3f7859fb11d65b5e2f6dbc.jpg",
        "color": Colors.green.shade100,
      },
    ];

    return Scaffold(
      appBar: AppBar(title: const Text("Colorful Cards")),
      body: ListView(
        children: cards.map((card) {
          return InfoCard(
            imagePath: card["image"]! as String,
            title: card["title"]! as String,
            color: card["color"]! as Color,
          );
        }).toList(),
      ),
    );
  }
}
