// lib/screens/chat_notification/chat_detail_screen.dart
import 'package:flutter/material.dart';

// A simple model for individual chat messages
class ChatMessage {
  final String
  senderId; // ID of the sender (e.g., current user's ID or participant's ID)
  final String text;
  final DateTime timestamp;
  final bool isMe; // True if the message is from the current user

  ChatMessage({
    required this.senderId,
    required this.text,
    required this.timestamp,
    required this.isMe,
  });

  // Optional: Add toMap() and fromMap() for Firebase integration
  Map<String, dynamic> toMap() {
    return {
      'senderId': senderId,
      'text': text,
      'timestamp':
          timestamp
              .toIso8601String(), // Or Timestamp.fromDate(timestamp) for Firestore
      'isMe':
          isMe, // This might be derived on the client-side based on current user's ID
    };
  }

  factory ChatMessage.fromMap(Map<String, dynamic> map) {
    return ChatMessage(
      senderId: map['senderId'] as String,
      text: map['text'] as String,
      timestamp: DateTime.parse(
        map['timestamp'] as String,
      ), // Or (map['timestamp'] as Timestamp).toDate()
      isMe:
          map['isMe'] as bool, // This would typically be determined client-side
    );
  }
}

// Mock messages organized by chatId (conversation ID)
// In a real app, this data would be fetched from Firebase based on chatId.
final Map<String, List<ChatMessage>> mockChatMessagesByChatId = {
  'chat_001': [
    // Messages for Alice Johnson
    ChatMessage(
      senderId: 'user123', // Current user
      text:
          'Hi Alice! Regarding the smart home AI project, I had a thought about the data collection phase.',
      timestamp: DateTime.now().subtract(const Duration(minutes: 10)),
      isMe: true,
    ),
    ChatMessage(
      senderId: 'alice456', // Alice's ID from mockConversations in MessagesPage
      text: 'Oh, interesting! What were you thinking?',
      timestamp: DateTime.now().subtract(const Duration(minutes: 8)),
      isMe: false,
    ),
    ChatMessage(
      senderId: 'user123',
      text:
          'I believe we should focus on anonymized energy consumption patterns first, rather than individual appliance data, to ensure privacy.',
      timestamp: DateTime.now().subtract(const Duration(minutes: 5)),
      isMe: true,
    ),
    ChatMessage(
      senderId: 'alice456',
      text:
          'That\'s a valid point. Privacy is crucial. Let\'s make sure we incorporate that into the initial design document.',
      timestamp: DateTime.now().subtract(const Duration(minutes: 2)),
      isMe: false,
    ),
    ChatMessage(
      senderId: 'user123',
      text:
          'Sounds good! I\'ll draft some points and send them over later today.',
      timestamp: DateTime.now().subtract(const Duration(minutes: 1)),
      isMe: true,
    ),
  ],
  'chat_002': [
    // Messages for Bob Williams
    ChatMessage(
      senderId: 'bob789', // Bob's ID
      text:
          'Hey! I\'ve sent you the updated proposal document. Let me know your thoughts.',
      timestamp: DateTime.now().subtract(const Duration(hours: 2)),
      isMe: false,
    ),
    ChatMessage(
      senderId: 'user123',
      text: 'Got it, thanks! I\'ll review it this afternoon.',
      timestamp: DateTime.now().subtract(const Duration(hours: 1, minutes: 50)),
      isMe: true,
    ),
  ],
  'chat_003': [
    // Messages for Project Team Alpha (Group Chat)
    ChatMessage(
      senderId: 'carol101', // Carol
      text:
          'Hi team! Can you review the latest changes by tomorrow? It\'s for the final submission.',
      timestamp: DateTime.now().subtract(const Duration(days: 1)),
      isMe: false,
    ),
    ChatMessage(
      senderId: 'user123',
      text: 'Sure, I\'ll get on it first thing in the morning.',
      timestamp: DateTime.now().subtract(const Duration(days: 1, hours: 2)),
      isMe: true,
    ),
    ChatMessage(
      senderId: 'dave202', // Dave
      text: 'I\'ll also take a look. Will send my comments by end of day.',
      timestamp: DateTime.now().subtract(const Duration(days: 1, hours: 1)),
      isMe: false,
    ),
  ],
  'chat_004': [
    // Messages for David Lee
    ChatMessage(
      senderId: 'david333', // David
      text:
          'Thanks for the feedback on the environmental project! It was very helpful.',
      timestamp: DateTime.now().subtract(const Duration(days: 3)),
      isMe: false,
    ),
    ChatMessage(
      senderId: 'user123',
      text: 'You\'re welcome! Glad I could help.',
      timestamp: DateTime.now().subtract(const Duration(days: 3, hours: 1)),
      isMe: true,
    ),
  ],
};

class ChatDetailScreen extends StatefulWidget {
  final String participantName;
  final String participantId; // This is now the chatId

  const ChatDetailScreen({
    super.key,
    required this.participantName,
    required this.participantId,
  });

  @override
  State<ChatDetailScreen> createState() => _ChatDetailScreenState();
}

class _ChatDetailScreenState extends State<ChatDetailScreen> {
  final TextEditingController _messageController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  List<ChatMessage> _messages =
      []; // This will now hold messages specific to the chat

  @override
  void initState() {
    super.initState();
    // Load messages specific to the participantId (which is the chatId)
    _messages = List.from(mockChatMessagesByChatId[widget.participantId] ?? []);

    // Scroll to the bottom after the first frame is rendered
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        // Check if controller is attached
        _scrollController.jumpTo(_scrollController.position.maxScrollExtent);
      }
    });
  }

  @override
  void dispose() {
    _messageController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _sendMessage() {
    if (_messageController.text.trim().isEmpty) return;

    final newMessage = ChatMessage(
      senderId: 'user123', // Assuming 'user123' is the current user's ID
      text: _messageController.text.trim(),
      timestamp: DateTime.now(),
      isMe: true,
    );

    setState(() {
      _messages.add(newMessage);
      _messageController.clear();
    });

    // Scroll to the bottom to show the new message
    // Use WidgetsBinding.instance.addPostFrameCallback to ensure layout is updated
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });

    // In a real app, you would send this message to Firebase here.
    // Example: FirebaseFirestore.instance.collection('chats').doc(widget.participantId).collection('messages').add(newMessage.toMap());
  }

  // Helper to format message timestamp
  String _formatMessageTime(DateTime timestamp) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final messageDate = DateTime(
      timestamp.year,
      timestamp.month,
      timestamp.day,
    );

    if (messageDate.isAtSameMomentAs(today)) {
      return TimeOfDay.fromDateTime(
        timestamp,
      ).format(context); // e.g., "10:30 AM"
    } else if (messageDate.isAtSameMomentAs(
      today.subtract(const Duration(days: 1)),
    )) {
      return 'Yesterday ${TimeOfDay.fromDateTime(timestamp).format(context)}';
    } else {
      return '${timestamp.day}/${timestamp.month}/${timestamp.year} ${TimeOfDay.fromDateTime(timestamp).format(context)}'; // e.g., "25/07/2025 10:30 AM"
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F2F5),
      appBar: AppBar(
        title: Text(
          widget.participantName,
          style: const TextStyle(
            color: Colors.black87,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.grey),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              controller: _scrollController,
              padding: const EdgeInsets.all(8.0),
              itemCount: _messages.length,
              itemBuilder: (context, index) {
                final message = _messages[index];
                return Align(
                  alignment:
                      message.isMe
                          ? Alignment.centerRight
                          : Alignment.centerLeft,
                  child: Container(
                    margin: const EdgeInsets.symmetric(
                      vertical: 4.0,
                      horizontal: 8.0,
                    ),
                    padding: const EdgeInsets.all(12.0),
                    decoration: BoxDecoration(
                      color: message.isMe ? Colors.indigo[100] : Colors.white,
                      borderRadius: BorderRadius.only(
                        topLeft: const Radius.circular(16),
                        topRight: const Radius.circular(16),
                        bottomLeft: Radius.circular(message.isMe ? 16 : 4),
                        bottomRight: Radius.circular(message.isMe ? 4 : 16),
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.1),
                          spreadRadius: 1,
                          blurRadius: 3,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment:
                          message.isMe
                              ? CrossAxisAlignment.end
                              : CrossAxisAlignment.start,
                      children: [
                        Text(
                          message.text,
                          style: const TextStyle(
                            color: Colors.black87,
                            fontSize: 15,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          _formatMessageTime(message.timestamp),
                          style: const TextStyle(
                            color: Colors.grey,
                            fontSize: 10,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _messageController,
                    decoration: InputDecoration(
                      hintText: 'Type a message...',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(25.0),
                        borderSide: BorderSide.none,
                      ),
                      filled: true,
                      fillColor: Colors.white,
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 20.0,
                        vertical: 10.0,
                      ),
                    ),
                    onSubmitted: (value) => _sendMessage(),
                  ),
                ),
                const SizedBox(width: 8),
                FloatingActionButton(
                  onPressed: _sendMessage,
                  mini: true,
                  backgroundColor: Colors.indigo[600],
                  foregroundColor: Colors.white,
                  elevation: 2,
                  child: const Icon(Icons.send),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
