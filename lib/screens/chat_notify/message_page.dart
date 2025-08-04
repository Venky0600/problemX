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
  // Now requires a chatUserId to know which conversation to load
  final String chatUserId;

  const MessagesPage({super.key, required this.chatUserId});

  @override
  State<MessagesPage> createState() => _MessagesPageState();
}

class _MessagesPageState extends State<MessagesPage> {
  bool _isLoading = true; // State to manage the loading indicator
  final TextEditingController _textController = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  // This list will be populated with real messages from your database
  final List<ChatMessage> _messages = [];

  // This will be your real-time data stream subscription
  StreamSubscription? _chatStreamSubscription;

  @override
  void initState() {
    super.initState();
    // This is where you would start listening to your chat stream.
    // Example: fetchMessagesForUser(widget.chatUserId);
    // For now, we'll just simulate loading to show the UI works.
    _simulateLoading();
  }

  void _simulateLoading() {
    Timer(const Duration(milliseconds: 1500), () {
      if (mounted) {
        setState(() {
          _isLoading = false;
          // You will add your real messages to the _messages list here
          // For now, let's add some placeholder messages.
          _messages.addAll([
            ChatMessage(
              text:
                  'Hello! This is a real chat with user ID: ${widget.chatUserId}',
              isMe: false,
            ),
            ChatMessage(
              text: 'This is my reply!',
              isMe: true,
            ),
          ]);
        });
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
      // Here, you will send the message to your database
      // and then add it to the local list for an instant UI update.
      _messages.add(ChatMessage(text: text, isMe: true));
    });
    _scrollToBottom();
  }

  @override
  void dispose() {
    _chatStreamSubscription?.cancel(); // Cancel the stream subscription
    _textController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        // Now the title is dynamic based on the user
        title: Text('Chat with ${widget.chatUserId}'),
      ),
      body: _isLoading
          ? const Center(
              child: CircularProgressIndicator(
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
                message.isMe ? const Radius.circular(16.0) : const Radius.circular(4.0),
            bottomRight:
                message.isMe ? const Radius.circular(4.0) : const Radius.circular(16.0),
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
                          value: loadingProgress.expectedTotalBytes != null
                              ? loadingProgress.cumulativeBytesLoaded /
                                  loadingProgress.expectedTotalBytes!
                              : null,
                        ),
                      );
                    },
                    errorBuilder: (context, error, stackTrace) => const Icon(Icons.error),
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
              // TODO: Implement file attachment logic here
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
            onPressed: () => _handleSubmitted(_textController.text),
            color: Colors.indigo,
          ),
        ],
      ),
    );
  }
}