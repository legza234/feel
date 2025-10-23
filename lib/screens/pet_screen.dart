import 'package:flutter/material.dart';
import 'package:flutter_card_swiper/flutter_card_swiper.dart';

class PetScreen extends StatefulWidget {
  const PetScreen({super.key, required Map<String, String> petData});

  @override
  State<PetScreen> createState() => _PetScreenState();
}

class _PetScreenState extends State<PetScreen> {
  // 🔹 قائمة لتتبع الكروت اللي اتعملها Select
  final Set<int> selectedCards = {};

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> cards = [
      {
        "title": "Friends",
        "image": "assets/mims_image/9168f2df6e3f7859fb11d65b5e2f6dbc.jpg",
        "color": Colors.pink.shade100,
        "items": [
          {"icon": Icons.pets, "text": "Cute cats"},
          {"icon": Icons.favorite, "text": "Lovely dogs"},
          {"icon": Icons.group, "text": "New friends"},
        ]
      },
      {
        "title": "Messages",
        "image": "assets/mims_image/9168f2df6e3f7859fb11d65b5e2f6dbc.jpg",
        "color": Colors.blue.shade100,
        "items": [
          {"icon": Icons.chat_bubble, "text": "Pet chat"},
          {"icon": Icons.notifications, "text": "Reminders"},
          {"icon": Icons.mail, "text": "Inbox"},
        ]
      },
      {
        "title": "Memories",
        "image": "assets/mims_image/9168f2df6e3f7859fb11d65b5e2f6dbc.jpg",
        "color": Colors.orange.shade100,
        "items": [
          {"icon": Icons.camera_alt, "text": "Photos"},
          {"icon": Icons.video_library, "text": "Videos"},
          {"icon": Icons.star, "text": "Highlights"},
        ]
      },
      {
        "title": "Support",
        "image": "assets/mims_image/9168f2df6e3f7859fb11d65b5e2f6dbc.jpg",
        "color": Colors.green.shade100,
        "items": [
          {"icon": Icons.call, "text": "Contact vet"},
          {"icon": Icons.medical_information, "text": "Health tips"},
          {"icon": Icons.healing, "text": "Care guide"},
        ]
      },
    ];

    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        title: const Text(
          "Pet Cards 🐾",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: Center(
        child: SizedBox(
          height: MediaQuery.of(context).size.height * 0.82,
          width: MediaQuery.of(context).size.width * 0.9,
          child: CardSwiper(
            cardsCount: cards.length,
            isLoop: true,
            numberOfCardsDisplayed: 1,
            cardBuilder:
                (context, index, percentThresholdX, percentThresholdY) {
              final card = cards[index];
              final isSelected = selectedCards.contains(index);

              return Card(
                color: card["color"] as Color,
                elevation: 8,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(25),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(20),
                        child: Image.asset(
                          card["image"] as String,
                          height: 240,
                          width: double.infinity,
                          fit: BoxFit.cover,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        card["title"] as String,
                        style: const TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 12),

                      // 🔹 الكروت الصغيرة
                      Expanded(
                        child: GridView.builder(
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: (card["items"] as List).length,
                          gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            childAspectRatio: 3,
                            crossAxisSpacing: 10,
                            mainAxisSpacing: 10,
                          ),
                          itemBuilder: (context, i) {
                            final item = (card["items"] as List)[i];
                            return Card(
                              color: Colors.white,
                              elevation: 3,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(15),
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(item["icon"], color: Colors.teal),
                                  const SizedBox(width: 8),
                                  Text(
                                    item["text"],
                                    style: const TextStyle(
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                      ),

                      // 🔘 الزرار تحت الكارت
                      const SizedBox(height: 8),
                      ElevatedButton(
                        onPressed: () {
                          setState(() {
                            if (isSelected) {
                              selectedCards.remove(index);
                            } else {
                              selectedCards.add(index);
                            }
                          });
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor:
                          isSelected ? Colors.teal : Colors.grey,
                          padding: const EdgeInsets.symmetric(
                              horizontal: 40, vertical: 12),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(25),
                          ),
                        ),
                        child: Text(
                          isSelected ? "Selected ✅" : "Select",
                          style: const TextStyle(
                            fontSize: 18,
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
