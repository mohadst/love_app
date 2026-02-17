import 'package:flutter/material.dart';
import 'package:flutter_card_swiper/flutter_card_swiper.dart';

class SwipePage extends StatelessWidget {
  const SwipePage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> users = [
      {
        "name": "Anna",
        "age": "24",
        "image": "https://picsum.photos/400/700?1"
      },
      {
        "name": "Sophie",
        "age": "26",
        "image": "https://picsum.photos/400/700?2"
      },
      {
        "name": "Kate",
        "age": "22",
        "image": "https://picsum.photos/400/700?3"
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text("Discover"),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: CardSwiper(
        cardsCount: users.length,
        cardBuilder: (context, index, percentThresholdX, percentThresholdY) {
          final user = users[index];

          return ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: Stack(
              fit: StackFit.expand,
              children: [
                Image.network(
                  user["image"]!,
                  fit: BoxFit.cover,
                ),
                Container(
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.bottomCenter,
                      end: Alignment.center,
                      colors: [Colors.black54, Colors.transparent],
                    ),
                  ),
                ),
                Positioned(
                  bottom: 20,
                  left: 20,
                  child: Text(
                    "${user["name"]}, ${user["age"]}",
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                )
              ],
            ),
          );
        },
      ),
    );
  }
}
