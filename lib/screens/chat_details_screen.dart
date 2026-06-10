import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class ChatDetailsScreen extends StatefulWidget {
  const ChatDetailsScreen({
    super.key,
    required this.name,
    required this.imagePath,
  });

  final String name;
  final String imagePath;

  @override
  State<ChatDetailsScreen> createState() => _ChatDetailsScreenState();
}

class _ChatDetailsScreenState extends State<ChatDetailsScreen> {
  final TextEditingController controller = TextEditingController();
  final ScrollController scrollController = ScrollController();

  List<Map<String, dynamic>> messages = [
    {
      "text": "مرحبا 👋",
      "isMe": false,
      "time": DateTime.now(),
      "seen": false,
    },
    {
      "text": "اهلا!",
      "isMe": true,
      "time": DateTime.now(),
      "seen": true,
    },
  ];

  void sendMessage() {
    if (controller.text.trim().isEmpty) return;

    setState(() {
      messages.insert(0, {
        "text": controller.text,
        "isMe": true,
        "time": DateTime.now(),
        "seen": true,
      });
    });

    controller.clear();

    // Scroll لأحدث رسالة
    scrollController.animateTo(
      0,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOut,
    );

    // رد وهمي
    Future.delayed(const Duration(seconds: 1), () {
      setState(() {
        messages.insert(0, {
          "text": "تمام 👍",
          "isMe": false,
          "time": DateTime.now(),
          "seen": false,
        });
      });
    });
  }

  Widget buildMessage(msg) {
    String time = DateFormat('hh:mm a').format(msg["time"]);

    return Align(
      alignment: msg["isMe"] ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 4, horizontal: 10),
        padding: const EdgeInsets.all(10),
        constraints: const BoxConstraints(maxWidth: 250),
        decoration: BoxDecoration(
          color: msg["isMe"] ? const Color(0xFFDCF8C6) : Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: const Radius.circular(12),
            topRight: const Radius.circular(12),
            bottomLeft: msg["isMe"] ? const Radius.circular(12) : Radius.zero,
            bottomRight: msg["isMe"] ? Radius.zero : const Radius.circular(12),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(msg["text"]),
            const SizedBox(height: 5),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  time,
                  style: const TextStyle(fontSize: 10, color: Colors.grey),
                ),
                const SizedBox(width: 4),
                if (msg["isMe"])
                  Icon(
                    Icons.done_all,
                    size: 15,
                    color: msg["seen"] ? Colors.blue : Colors.grey,
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 40, 44, 59),
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.arrow_back, color: Colors.white),
        ),
        title: Row(
          children: [
            CircleAvatar(
              radius: 18,
              foregroundImage: AssetImage(widget.imagePath),
            ),
            const SizedBox(width: 10),
            Text(
              widget.name,
              style: const TextStyle(color: Colors.white, fontSize: 18),
            ),
          ],
        ),
        actions: const [
          Icon(Icons.call, color: Colors.white),
          SizedBox(width: 10),
          Icon(Icons.more_vert, color: Colors.white),
          SizedBox(width: 10),
        ],
      ),
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/images/bg_chat.png"),
            fit: BoxFit.cover,
          ),
        ),
        child: Column(
          children: [
            Expanded(
              child: ListView.builder(
                controller: scrollController,
                reverse: true,
                itemCount: messages.length,
                itemBuilder: (context, index) {
                  return buildMessage(messages[index]);
                },
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
              color: Colors.white,
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: controller,
                      decoration: InputDecoration(
                        prefixIcon: const Icon(Icons.emoji_emotions_outlined),
                        suffixIcon: const Icon(Icons.camera_alt),
                        hintText: "اكتب رسالة...",
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(25),
                        ),
                      ),
                    ),
                  ),
                  IconButton(
                    icon: const CircleAvatar(
                      backgroundColor: Colors.green,
                      child: Icon(Icons.send, color: Colors.white),
                    ),
                    onPressed: sendMessage,
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
