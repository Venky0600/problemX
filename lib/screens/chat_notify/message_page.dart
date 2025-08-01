// lib/screens/chat_notification/message_page.dart
import 'dart:async';
import 'package:flutter/material.dart';

// Mock chat message data
class ChatMessage {
  final String text;
  final bool isMe;
  final String? imageUrl; // Optional image URL

  const ChatMessage({required this.text, required this.isMe, this.imageUrl});
}

class MessagesPage extends StatefulWidget {
  const MessagesPage({super.key});

  @override
  State<MessagesPage> createState() => _MessagesPageState();
}

class _MessagesPageState extends State<MessagesPage> {
  bool _isLoading = true; // State to manage the loading indicator
  final TextEditingController _textController = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  // Mock messages list.
  final List<ChatMessage> _messages =  [
    ChatMessage(
      text:
          'Hello! I saw your post on AI and smart homes. I\'m interested in collaborating.',
      isMe: false,
    ),
    ChatMessage(
      text:
          'That\'s great! I\'d love to discuss it further. What\'s your area of expertise?',
      isMe: true,
    ),
    ChatMessage(
      text:
          'I\'m a machine learning engineer. I have some ideas for a predictive model.',
      isMe: false,
    ),
    ChatMessage(
      text:
          'That sounds perfect. Here is a sample of the data architecture I was thinking of using.',
      isMe: true,
    ),
    ChatMessage(
      text: '', // A message with only an image
      isMe: true,
      // Using a placeholder image for the demonstration. In a real app, you would use Image.network(imageUrl).
      imageUrl:
          'https://placehold.co/400x200/223355/white?text=Data+Architecture',
    ),
  ];

  @override
  void initState() {
    super.initState();
    // Simulate a network delay for loading messages
    Timer(const Duration(microseconds: 2500), () {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
        // Scroll to the bottom after messages are loaded
        _scrollToBottom();
      }
    });
  }

  void _scrollToBottom() {
    if (_scrollController.hasClients) {
      _scrollController.animateTo(
        _scrollController.position.maxScrollExtent,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    }
  }

  // Method to handle sending a new message
  void _handleSubmitted(String text) {
    if (text.isEmpty) return;
    _textController.clear();
    setState(() {
      // Add the new message to the list (as if sent by the user)
      _messages.add(ChatMessage(text: text, isMe: true));
    });
    // Scroll to the bottom to show the new message
    _scrollToBottom();
  }

  @override
  void dispose() {
    _textController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
     onHorizontalDragEnd: (details) {
        if (details.primaryVelocity != null && details.primaryVelocity! > 0) {
          
         Navigator.pop(context);}},
      child: Scaffold(
        appBar: AppBar(title: const Text('Chat with Collaborator')),
        body:
            _isLoading
                ? const Center(
                  child: CircularProgressIndicator(
                    // The "rotating circle" to indicate loading
                    valueColor: AlwaysStoppedAnimation<Color>(Colors.indigo),
                  ),
                )
                : Column(
                  children: [
                    Expanded(
                      child: ListView.builder(
                        controller: _scrollController,
                        padding: const EdgeInsets.all(8.0),
                        itemCount: _messages.length,
                        itemBuilder: (context, index) {
                          return _buildMessageBubble(_messages[index]);
                        },
                      ),
                    ),
                    const Divider(height: 1.0),
                    _buildTextComposer(),
                  ],
                ),
      ),
    );
  }

  Widget _buildMessageBubble(ChatMessage message) {
    return Align(
      alignment: message.isMe ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 4.0, horizontal: 8.0),
        padding: const EdgeInsets.all(12.0),
        constraints: BoxConstraints(
          maxWidth: MediaQuery.of(context).size.width * 0.75,
        ),
        decoration: BoxDecoration(
          color: message.isMe ? Colors.indigo.shade100 : Colors.grey.shade200,
          borderRadius: BorderRadius.only(
            topLeft: const Radius.circular(16.0),
            topRight: const Radius.circular(16.0),
            bottomLeft:
                message.isMe
                    ? const Radius.circular(16.0)
                    : const Radius.circular(4.0),
            bottomRight:
                message.isMe
                    ? const Radius.circular(4.0)
                    : const Radius.circular(16.0),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (message.text.isNotEmpty)
              Text(message.text, style: const TextStyle(fontSize: 16.0)),
            if (message.imageUrl != null && message.imageUrl!.isNotEmpty)
              Padding(
                padding: EdgeInsets.only(
                  top: message.text.isNotEmpty ? 8.0 : 0,
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(8.0),
                  child: Image.network(
                    message.imageUrl!,
                    fit: BoxFit.cover,
                    loadingBuilder: (context, child, loadingProgress) {
                      if (loadingProgress == null) return child;
                      return Center(
                        child: CircularProgressIndicator(
                          value:
                              loadingProgress.expectedTotalBytes != null
                                  ? loadingProgress.cumulativeBytesLoaded /
                                      loadingProgress.expectedTotalBytes!
                                  : null,
                        ),
                      );
                    },
                    errorBuilder:
                        (context, error, stackTrace) => const Icon(Icons.error),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildTextComposer() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 8.0),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(24.0),
      ),
      child: Row(
        children: [
          IconButton(
            icon: const Icon(Icons.attach_file),
            onPressed: () {
              
            },
          ),
          Flexible(
            child: TextField(
              controller: _textController,
              onSubmitted: _handleSubmitted,
              decoration: const InputDecoration.collapsed(
                hintText: 'Send a message...',
              ),
            ),
          ),
          IconButton(
            icon: const Icon(Icons.send),
            onPressed: () => setState(() {
              _handleSubmitted(_textController.text);
            }),
            color: Colors.indigo,
          ),
        ],
      ),
    );
  }
}
