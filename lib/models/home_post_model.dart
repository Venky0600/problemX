// lib/models/home_post_model.dart
import 'package:cloud_firestore/cloud_firestore.dart'; // Import for Timestamp

class PostsModel {
  final String userId;
  final String postId;
  final String problemStatement;
  final String scenario;
  final String description;
  final String imgUrl;
  final String topic; // This seems to be the category/topic
  final DateTime timeStamp;
  final List<String>? tags;
  final bool isCollab;

  int dislikeCount; // Made mutable
  int likeCount; // Made mutable
  int commentCount; // Made mutable
  int challengeCount; // Made mutable
  int collabrationsCount; // Made mutable
  int views; // Added views field

  PostsModel({
    required this.userId,
    required this.postId,
    required this.topic, // Corresponds to category
    required this.problemStatement,
    required this.scenario,
    required this.description,
    required this.imgUrl,
    required this.timeStamp,
    required this.isCollab,
    this.tags,
    this.likeCount = 0,
    this.dislikeCount = 0,
    this.commentCount = 0,
    this.challengeCount = 0,
    this.collabrationsCount = 0,
    this.views = 0, // Initialize views
  });

  // Method to convert a PostsModel object to a JSON map for Firestore
  Map<String, dynamic> toMap() {
    return {
      'userId': userId,
      'postId': postId,
      'problemStatement': problemStatement,
      'scenario': scenario,
      'description': description,
      'imgUrl': imgUrl,
      'topic': topic,
      'timeStamp': Timestamp.fromDate(
        timeStamp,
      ), // Convert DateTime to Firestore Timestamp
      'tags': tags,
      'isCollab': isCollab,
      'likeCount': likeCount,
      'dislikeCount': dislikeCount,
      'commentCount': commentCount,
      'challengeCount': challengeCount,
      'collabrationsCount': collabrationsCount,
      'views': views, // Include views in toMap
    };
  }

  // Factory constructor to create a PostsModel object from a Firestore map
  factory PostsModel.fromMap(Map<String, dynamic> map) {
    return PostsModel(
      userId: map['userId'] as String,
      postId: map['postId'] as String,
      problemStatement: map['problemStatement'] as String,
      scenario: map['scenario'] as String,
      description: map['description'] as String,
      imgUrl: map['imgUrl'] as String,
      topic: map['topic'] as String,
      timeStamp:
          (map['timeStamp'] as Timestamp)
              .toDate(), // Convert Firestore Timestamp to DateTime
      tags:
          (map['tags'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList(), // Handle null and cast list elements
      isCollab: map['isCollab'] as bool,
      likeCount: map['likeCount'] as int? ?? 0,
      dislikeCount: map['dislikeCount'] as int? ?? 0,
      commentCount: map['commentCount'] as int? ?? 0,
      challengeCount: map['challengeCount'] as int? ?? 0,
      collabrationsCount: map['collabrationsCount'] as int? ?? 0,
      views: map['views'] as int? ?? 0, // Include views from map
    );
  }
}
