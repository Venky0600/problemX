

class PostsModel {
 final String problemStatement;
  final String scenario;
  final String description;
  final String imgUrl;
  final String topic;
  final DateTime timeStamp;
  final List<String>? tags;
  final bool isCollab;
  final bool isLike;
  final int likeCount;
  final int commentCount;

  const PostsModel({
    required this.topic,
    required this.problemStatement,
    required this.scenario,
    required this.description,
    required this.imgUrl,
    required this.timeStamp,
     required this.isCollab,
    this.tags,
    this.isLike = false,
    this.likeCount = 0,
    this.commentCount = 0
  });
}

 final List<PostsModel> posts = [
  PostsModel(
    topic: "Education",
    problemStatement: "Reducing food waste in school cafeterias",
    scenario: "Our school throws away 40% of prepared food daily while some students go hungry",
    description: "We need a system to better match food production with student needs and redistribute excess food to those who need it.",
    imgUrl: "", // Replace with actual image URL
    timeStamp: DateTime.now().subtract(Duration(hours: 2)),
    isCollab: true,
    tags: ["nutrition", "sustainability", "education"],
    isLike: true,
    likeCount: 15,
    commentCount: 8,
  ),
  PostsModel(
    topic: "Technology",
    problemStatement: "Improving accessibility in mobile apps",
    scenario: "Many apps don't properly support screen readers and other accessibility tools",
    description: "Looking for collaborators to create a set of Flutter widgets that enforce accessibility standards by default.",
    imgUrl: "", // No image
    timeStamp: DateTime.now().subtract(Duration(days: 1)),
    isCollab: true,
    tags: ["flutter", "accessibility", "UI/UX"],
    likeCount: 32,
    commentCount: 12,
  ),
  PostsModel(
    topic: "Health Care",
    problemStatement: "Remote patient monitoring for rural areas",
    scenario: "Patients in remote locations struggle to get regular health checkups",
    description: "Developing an IoT-based solution to monitor vital signs and alert doctors when intervention is needed.",
    imgUrl: "", // Replace with actual image URL
    timeStamp: DateTime.now().subtract(Duration(days: 3)),
    isCollab: false,
    tags: ["IoT", "telemedicine", "healthtech"],
    likeCount: 45,
    commentCount: 23,
  ),
  PostsModel(
    topic: "Social Impact",
    problemStatement: "Community garden vandalism",
    scenario: "Our neighborhood garden has been vandalized three times this month",
    description: "Looking for low-cost security solutions and community engagement strategies to protect our garden.",
    imgUrl: "", // Replace with actual image URL
    timeStamp: DateTime.now().subtract(Duration(days: 5)),
    isCollab: true,
    tags: ["community", "sustainability"],
    isLike: true,
    likeCount: 28,
    commentCount: 14,
  ),
  PostsModel(
    topic: "IOT",
    problemStatement: "Smart parking system for campus",
    scenario: "Students waste 15-20 minutes daily searching for parking spots",
    description: "Proposing an IoT solution using sensors to show real-time parking availability on a mobile app.",
    imgUrl: "", // No image
    timeStamp: DateTime.now().subtract(Duration(days: 7)),
    isCollab: false,
    tags: ["IoT", "smart-city", "parking"],
    likeCount: 19,
    commentCount: 5,
  ),
  PostsModel(
    topic: "Education",
    problemStatement: "Digital divide in online learning",
    scenario: "30% of students lack reliable internet access for remote classes",
    description: "Exploring low-cost solutions to provide offline access to educational materials.",
    imgUrl: "", // Replace with actual image URL
    timeStamp: DateTime.now().subtract(Duration(days: 10)),
    isCollab: true,
    tags: ["education", "digital-divide", "offline-learning"],
    isLike: true,
    likeCount: 56,
    commentCount: 31,
  ),
];