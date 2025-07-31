class UserModel {
  final String uid;
   String profileImgUrl;
   String bannerImgUrl;
   String name;
   String address;
   String jobTitle;
   String company;
  final String joinDate;
   String email;
   String mobile;
   String? profileLink;
   String? bio;
   String? leetcodeProfile;
   String? hackerRankProfile;
   String? codechefProfile;
   String? githubProfile;
  List<String> claimedBadges=[];
   int level;
   int points = 50;
   int collabrations;
   int acheivements;
   int posts;
  List<String> likedPostIds;

  UserModel({
    required this.uid,
    required this.profileImgUrl,
    required this.bannerImgUrl,
    required this.name,
    required this.address,
    required this.jobTitle,
    required this.company,
    required this.joinDate,
    required this.email,
    required this.mobile,
    this.profileLink,
    this.bio,
    this.leetcodeProfile,
    this.hackerRankProfile,
    this.codechefProfile,
    this.githubProfile,
    this.level = 0,
    this.points = 2000,
    this.collabrations = 0,
    this.acheivements = 0,
    this.posts = 0,
    this.likedPostIds = const [],
    required this.claimedBadges,
    
  });

  factory UserModel.fromMap(Map<String, dynamic> map) {
  return UserModel(
    uid: map['uid'] ?? '',
    profileImgUrl: map['profileImgUrl'] ?? '',
    bannerImgUrl: map['bannerImgUrl'] ?? '',
    name: map['name'] ?? '',
    address: map['address'] ?? '',
    jobTitle: map['jobTitle'] ?? '',
    company: map['company'] ?? '',
    joinDate: map['joinDate'] ?? '',
    email: map['email'] ?? '',
    mobile: map['mobile'] ?? '',
    profileLink: map['profileLink'],
    bio: map['bio'],
    leetcodeProfile: map['leetcodeProfile'],
    hackerRankProfile: map['hackerRankProfile'],
    codechefProfile: map['codechefProfile'],
    githubProfile: map['githubProfile'],
    level: map['level'] ?? 0,
    points: map['points'] ?? 2000,
    collabrations: map['collabrations'] ?? 0,
    acheivements: map['acheivements'] ?? 0,
    likedPostIds: List<String>.from(map['likedPostIds'] ?? []),
    claimedBadges: List<String>.from(map['claimedBadges'] ?? []),
  );
}

Map<String, dynamic> toMap() {
  return {
    'profileImgUrl': profileImgUrl,
    'bannerImgUrl': bannerImgUrl,
    'uid':uid,
    'name': name,
    'address': address,
    'jobTitle': jobTitle,
    'company': company,
    'joinDate': joinDate,
    'email': email,
    'mobile': mobile,
    'profileLink': profileLink,
    'bio': bio,
    'leetcodeProfile': leetcodeProfile,
    'hackerRankProfile': hackerRankProfile,
    'codechefProfile': codechefProfile,
    'githubProfile': githubProfile,
    'level': level,
    'points': points,
    'collabrations': collabrations,
    'acheivements': acheivements,
    'claimedBadges': claimedBadges,
    'likedPostIds': likedPostIds,
  };
}



 void addPoints(int value){
    points += value;
  }


}


