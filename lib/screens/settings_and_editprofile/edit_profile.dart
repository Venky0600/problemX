import 'package:buttons_tabbar/buttons_tabbar.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:problemx/providers/user_provider.dart';
import 'package:problemx/widgets/profile_page_widgets/post_page_widget.dart';
import 'package:provider/provider.dart';

class EditProfile extends StatefulWidget {

  const EditProfile({super.key});

  @override
  State<EditProfile> createState() => _EditProfileState();
}

class _EditProfileState extends State<EditProfile> {

 
  late TextEditingController nameCtrl;

  late TextEditingController addressCtrl;

  late TextEditingController jobTitleCtrl;

  late TextEditingController companyNameCtrl;

  late TextEditingController emailCtrl;

  late TextEditingController mobileCtrl;

  late TextEditingController bioCtrl;

  late TextEditingController profileLinkCtrl;

  late TextEditingController leetCodeCtrl;

  late TextEditingController hackerRankCtrl;

  late TextEditingController codeChefCtrl;

  late TextEditingController gitHubCtrl;

  @override
  void didChangeDependencies() {
    
    super.didChangeDependencies();
    final user = Provider.of<UserProvider>(context, listen: false).user;
    nameCtrl = TextEditingController(text: user!.name);
    addressCtrl = TextEditingController(text: user.address);
    jobTitleCtrl = TextEditingController(text: user.jobTitle);
    companyNameCtrl = TextEditingController(text: user.company);
    emailCtrl = TextEditingController(text: user.email);
    mobileCtrl = TextEditingController(text: user.mobile);
    profileLinkCtrl = TextEditingController(text: user.profileLink);
    bioCtrl = TextEditingController(text: user.bio);
    leetCodeCtrl = TextEditingController(text: user.leetcodeProfile);
    hackerRankCtrl = TextEditingController(text: user.hackerRankProfile);
    codeChefCtrl = TextEditingController(text: user.codechefProfile);
    gitHubCtrl = TextEditingController(text: user.githubProfile);
    
  }

Future<void> saveUserData() async {
  final userProvider = Provider.of<UserProvider>(context, listen: false);
  final uid = userProvider.user!.uid;

  final updateData = {
    'name': nameCtrl.text.trim(),
    'address': addressCtrl.text.trim(),
    'jobTitle': jobTitleCtrl.text.trim(),
    'company': companyNameCtrl.text.trim(),
    'email': emailCtrl.text.trim(),
    'mobile': mobileCtrl.text.trim(),
    'bio': bioCtrl.text.trim(),
    'profileLink': profileLinkCtrl.text.trim(),
    'leetcodeProfile': leetCodeCtrl.text.trim(),
    'githubProfile': gitHubCtrl.text.trim(),
    'codechefProfile': codeChefCtrl.text.trim(),
    'hackerRankProfile': hackerRankCtrl.text.trim(),
  };

  try{
    await FirebaseFirestore.instance.collection('user').doc(uid).update(updateData);
     userProvider.user!.name = updateData['name']!;
    userProvider.user!.address = updateData['address']!;
    userProvider.user!.jobTitle = updateData['jobTitle']!;
    userProvider.user!.company = updateData['company']!;
    userProvider.user!.email = updateData['email']!;
    userProvider.user!.mobile = updateData['mobile']!;
    userProvider.user!.bio = updateData['bio']!;
    userProvider.user!.profileLink = updateData['profileLink']!;
    userProvider.user!.leetcodeProfile = updateData['leetcodeProfile']!;
    userProvider.user!.githubProfile = updateData['githubProfile']!;
    userProvider.user!.codechefProfile = updateData['codechefProfile']!;
    userProvider.user!.hackerRankProfile = updateData['hackerRankProfile']!;

    userProvider.notifyListeners();

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Profile updated successfully!")),
    );
    Navigator.pop(context);
  }catch (e){
   debugPrint("Error updating profile: $e");
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Failed to update profile")),
    );
  }
}

  @override
  Widget build(BuildContext context) {
   
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            "Edit Profile",
            style: Theme.of(context).textTheme.headlineMedium!.copyWith(
              color: Theme.of(context).colorScheme.onSurface,
            ),
          ),
        ),
        body: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(height: 20),
              //tab bar
              ButtonsTabBar(
                buttonMargin: EdgeInsets.symmetric(horizontal: 8),
                contentPadding: EdgeInsets.symmetric(horizontal: 16),
                unselectedBackgroundColor: Colors.grey[200],
                labelStyle: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
                unselectedLabelStyle: TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                ),
                contentCenter: true,
                tabs: [
                  Tab(text: "Personal Information"),
                  Tab(text: "Coding Profiles"),
                ],
              ),
          
              //tabbar view
              SizedBox(
                height: MediaQuery.sizeOf(context).height * 0.77,
                child: TabBarView(
                  children: [
                    //personal information inputs
                    _personalInformationInputs(),
                    //coding profile inputs
                    _codingProfileInputs(),
                  ],
                ),
              ),
          
              ElevatedButton(onPressed: saveUserData, child: Text("Save")),
            ],
          ),
        ),
      ),
    );
  }

  Widget _personalInformationInputs() {
    return SingleChildScrollView(
      child: Container(
        padding: EdgeInsets.all(12),
        margin: EdgeInsets.all(12),
        color: Theme.of(context).cardColor,
        child: Column(
          children: [
            customInputs(context, nameCtrl, "Name", "Enter your name", 1),
            customInputs(context, addressCtrl, "Address", "address", 1),
            customInputs(
              context,
              jobTitleCtrl,
              "Job Title",
              "Ex: Software Engineer",
              1,
            ),
            customInputs(context, companyNameCtrl, "Company", "Ex: TCS pvt", 1),
            customInputs(context, emailCtrl, "Email", "Add your mail", 1),
            customInputs(context, mobileCtrl, "Mobile", "Enter your number", 1),
            customInputs(
              context,
              bioCtrl,
              "About",
              "Describe about yourself",
              4,
            ),
          ],
        ),
      ),
    );
  }

  Widget _codingProfileInputs() {
    return SingleChildScrollView(
      child: Container(
        padding: EdgeInsets.all(12),
        margin: EdgeInsets.all(12),
        color: Theme.of(context).cardColor,
        child: Column(
          children: [
            customInputs(
              context,
              profileLinkCtrl,
              "Portfolio",
              "Add your profile link",
              1,
            ),
            customInputs(context, leetCodeCtrl, "Leetcode", "Add your link", 1),
            customInputs(context, gitHubCtrl, "Github", "Add your link", 1),
            customInputs(context, codeChefCtrl, "CodeChef", "Add your link", 1),
            customInputs(
              context,
              hackerRankCtrl,
              "HackerRank",
              "Add your link",
              1,
            ),
          ],
        ),
      ),
    );
  }
}
