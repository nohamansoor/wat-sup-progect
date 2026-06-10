import 'package:flutter/material.dart';
import 'chat_details_screen.dart';

class ChatsScreen extends StatelessWidget {
  const ChatsScreen({super.key});

  final List<Map<String, String>> chats = const [
    {
      "name": "Ahmed",
      "message": "كيفك؟",
      "time": "10:30 AM",
      "image": "assets/images/user1.png",
    },
    {
      "name": "Sara",
      "message": "وينك؟",
      "time": "9:20 AM",
      "image": "assets/images/user2.png",
    },
    {
      "name": "Ali",
      "message": "تمام 👍",
      "time": "Yesterday",
      "image": "assets/images/user3.png",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: chats.length,
      itemBuilder: (context, index) {
        final chat = chats[index];

        return ListTile(
          leading: CircleAvatar(
            radius: 25,
            backgroundImage: AssetImage(chat["image"]!),
          ),
          title: Text(
            chat["name"]!,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
          subtitle: Text(
            chat["message"]!,
            style: const TextStyle(color: Colors.grey),
          ),
          trailing: Text(
            chat["time"]!,
            style: const TextStyle(color: Colors.grey, fontSize: 12),
          ),
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => ChatDetailsScreen(
                  name: chat["name"]!,
                  imagePath: chat["image"]!,
                ),
              ),
            );
          },
        );
      },
    );
  }
}
