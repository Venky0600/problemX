// lib/models/chat_model.dart
import 'package:cloud_firestore/cloud_firestore.dart';

class ChatModel {
  final String chatId; // Unique ID for this conversation
  final List<String> participantIds; // IDs of all users in this chat
  final String lastMessageText; // Text of the last message
  final DateTime lastMessageTimestamp; // Timestamp of the last message
  final bool isGroupChat;
  final String? chatName; // Optional: for group chats
  final String? chatImageUrl; // Optional: for group chat avatars
  bool hasUnread; // CRITICAL: This must be present for unread tracking

  ChatModel({
    required this.chatId,
    required this.participantIds,
    required this.lastMessageText,
    required this.lastMessageTimestamp,
    this.isGroupChat = false,
    this.chatName,
    this.chatImageUrl,
    this.hasUnread = false, // CRITICAL: Initialize hasUnread
  });

  // Convert ChatModel object to a Map for Firestore
  Map<String, dynamic> toMap() {
    return {
      'chatId': chatId,
      'participantIds': participantIds,
      'lastMessageText': lastMessageText,
      'lastMessageTimestamp': Timestamp.fromDate(lastMessageTimestamp),
      'isGroupChat': isGroupChat,
      'chatName': chatName,
      'chatImageUrl': chatImageUrl,
      'hasUnread': hasUnread, // CRITICAL: Include in toMap()
    };
  }

  // Create ChatModel object from a Firestore Map
  factory ChatModel.fromMap(Map<String, dynamic> map) {
    return ChatModel(
      chatId: map['chatId'] as String,
      participantIds: List<String>.from(map['participantIds'] as List),
      lastMessageText: map['lastMessageText'] as String,
      lastMessageTimestamp: (map['lastMessageTimestamp'] as Timestamp).toDate(),
      isGroupChat: map['isGroupChat'] as bool,
      chatName: map['chatName'] as String?,
      chatImageUrl: map['chatImageUrl'] as String?,
      hasUnread:
          map['hasUnread'] as bool? ?? false, // CRITICAL: Include in fromMap()
    );
  }
}
