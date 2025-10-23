import 'package:flutter/material.dart';
import 'package:flutter_card_swiper/flutter_card_swiper.dart';

import '../screens/pet_screen.dart';

class TinderSwipeScreen extends StatefulWidget {
  const TinderSwipeScreen({Key? key}) : super(key: key);

  @override
  State<TinderSwipeScreen> createState() => _TinderSwipeScreenState();
}

class _TinderSwipeScreenState extends State<TinderSwipeScreen> {
  final List<Map<String, String>> pets = [
    {"image": "https://i.imgur.com/1Q9Z1ZQ.jpg", "name": "Bella - Cat"},
    {"image": "https://i.imgur.com/7FhNf2z.jpg", "name": "Max - Dog"},
    {"image": "https://i.imgur.com/fvFtoA1.jpg", "name": "Luna - Rabbit"},
  ];

  final CardSwiperController controller = CardSwiperController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Swipe Pets ❤️"),
        centerTitle: true,
      ),
      body: CardSwiper(
        controller: controller,
        cardsCount: pets.length,
        numberOfCardsDisplayed: 1,
        onSwipe: (previousIndex, currentIndex, direction) {
          if (currentIndex != null && currentIndex < pets.length) {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => PetScreen(petData: pets[currentIndex]),
              ),
            );
          }
          return true;
        },
        cardBuilder: (context, index, percentX, percentY) {
          final pet = pets[index];
          return Card(
            margin: const EdgeInsets.all(16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            elevation: 6,
            child: Container(
              padding: const EdgeInsets.all(12),
              child: Row(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(15),
                    child: Image.network(
                      pet["image"]!,
                      width: 120,
                      height: 200,
                      fit: BoxFit.cover,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      pet["name"]!,
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  )
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
