class UserModel {
  final String imgUrl;
  final String name;
  final String address;
  final String jobTitle;
  final String company;
  final String joinDate;
  final String email;
  final String mobile;
  final String? profileLink;
  final String? bio;
  final String? leetcodeProfile;
  final String? hackerRankProfile;
  final String? codechefProfile;
  final String? githubProfile;
  List<String> claimedBadges=[];
   int level;
   int points = 50;
   int collabrations;
   int acheivements;

  UserModel({
    required this.imgUrl,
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
    required this.claimedBadges,
    
  });

  factory UserModel.fromMap(Map<String, dynamic> map) {
  return UserModel(
    imgUrl: map['imgUrl'] ?? '',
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
    claimedBadges: List<String>.from(map['claimedBadges'] ?? []),
  );
}

Map<String, dynamic> toMap() {
  return {
    'imgUrl': imgUrl,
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
  };
}



 void addPoints(int value){
    points += value;
  }


}


