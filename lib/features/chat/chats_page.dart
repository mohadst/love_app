import 'package:flutter/material.dart';

class ChatsPage extends StatelessWidget {
  const ChatsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final matches = [
      {"name": "Anna", "lastMessage": "Hey 👋"},
      {"name": "Sophie", "lastMessage": "How are you?"},
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text("Chats"),
        centerTitle: true,
      ),
      body: ListView.builder(
        itemCount: matches.length,
        itemBuilder: (context, index) {
          final match = matches[index];

          return ListTile(
            leading: const CircleAvatar(
              backgroundImage:
                  NetworkImage("https://picsum.photos/200"),
            ),
            title: Text(match["name"]!),
            subtitle: Text(match["lastMessage"]!),
            onTap: () {},
          );
        },
      ),
    );
  }
}
