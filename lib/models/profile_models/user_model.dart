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

 void addPoints(int value){
    points += value;
  }
}


