

import 'package:cloud_firestore/cloud_firestore.dart';

class PostsModel {
  final String userId;
  final String postId;
 final String problemStatement;
  final String scenario;
  final String description;
  final String imgUrl;
  final String topic;
  final DateTime timeStamp;
  final List<String>? tags;
  final bool isCollab;
  Set<String>? likedBy;

   int dislikeCount;
   int likeCount;
   int commentCount;
   int challengeCount;
   int collabrationsCount;

  PostsModel({
    required this.userId,
    required this.postId,
    required this.topic,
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

  });

  Map<String, dynamic> toMap(){
    return {
      'userId': userId,
      'postId': postId,
      'problemStatement': problemStatement,
      'scenario': scenario,
      'description': description,
      'imgUrl': imgUrl,
      'topic': topic,
      'timeStamp': timeStamp,
      'tags': tags,
      'isCollab': isCollab,
      'likeCount': likeCount,
      'dislikeCount': dislikeCount,
      'commentCount': commentCount,
      'challengeCount': challengeCount,
      'collabrationsCount': collabrationsCount,
    };
    
  }

  factory PostsModel.fromMap(Map<String, dynamic> map){
    return PostsModel(
      userId: map['userId'],
      postId: map['postId'],
      problemStatement: map['problemStatement'],
      scenario: map['scenario'],
      description: map['description'],
      imgUrl: map['imgUrl'],
      topic: map['topic'],
      timeStamp: (map['timeStamp'] as Timestamp).toDate(),
      tags: List<String>.from(map['tags'] ?? []),
      isCollab: map['isCollab'],
      likeCount: map['likeCount'] ?? 0,
      dislikeCount: map['dislikeCount'] ?? 0,
      commentCount: map['commentCount'] ?? 0,
      challengeCount: map['challengeCount'] ?? 0,
      collabrationsCount: map['collabrationsCount'] ?? 0,
  );}
}



