// lib/screens/chat_notification/chat_screen.dart
import 'package:flutter/material.dart';
import 'package:problemx/screens/chat_notify/message_page.dart'; // Import the model

class ChatScreen extends StatelessWidget {
  final chatUser;

  const ChatScreen({super.key, required this.chatUser});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(chatUser.userName)),
      body: Center(
        child: Text(
          'This is the chat screen for ${chatUser.userName}.',
          style: const TextStyle(fontSize: 18),
        ),
      ),
    );
  }
}
