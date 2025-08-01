import 'dart:convert';
import 'package:buttons_tabbar/buttons_tabbar.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:problemx/models/profile_models/user_model.dart';
import 'package:problemx/screens/login_signup_screens/login_screen.dart';
import 'package:problemx/widgets/profile_page_widgets/coding_profile_widgets.dart/coding_profiles.dart';
import 'package:problemx/widgets/profile_page_widgets/details_widget.dart';
import 'package:problemx/widgets/profile_page_widgets/overview_widget.dart';
import 'package:problemx/widgets/profile_page_widgets/points_widget.dart';
import 'package:problemx/widgets/profile_page_widgets/post_page_widget.dart';
import 'package:problemx/widgets/profile_page_widgets/setting_btn.dart';
import 'package:problemx/widgets/profile_page_widgets/skill_widgets/skill_widget.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen>
    with TickerProviderStateMixin {
  Future<UserModel?> fetchCurrentUserModel() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return null;

    final doc =
        await FirebaseFirestore.instance.collection('user').doc(user.uid).get();
    if (!doc.exists) return null;

    return UserModel.fromMap(doc.data()!);
  }

  File? _bannerImg;
  File? _profileImg;
  String? profileImgUrl;
  String? bannerImgUrl;
  bool _isUploading = false;

  Future<File?> compressImage(File file) async {
    final dir = await getTemporaryDirectory();
    final targetPath = p.join(dir.absolute.path, 'temp.jpg');

    var result = await FlutterImageCompress.compressAndGetFile(
      file.absolute.path,
      targetPath,
      quality: 70,
    );

    return result != null ? File(result.path) : null;
  }

  Future<String?> uploadCloudinary(File imageFile) async {
    String cloudName = 'dlwxxqsgg';
    String uploadPreset = 'testing';

    final url = Uri.parse(
      'https://api.cloudinary.com/v1_1/$cloudName/image/upload',
    );

    final request =
        http.MultipartRequest('POST', url)
          ..fields['upload_preset'] = uploadPreset
          ..files.add(
            await http.MultipartFile.fromPath('file', imageFile.path),
          );

    final response = await request.send();
    final resData = await response.stream.bytesToString();

    if (response.statusCode == 200) {
      final data = jsonDecode(resData);
      return data['secure_url'];
    } else {
      debugPrint("Upload failed: $resData");
      return null;
    }
  }

  Future<void> _profieImgPicker() async {
    final pickedFile = await ImagePicker().pickImage(
      source: ImageSource.gallery,
    );

    if (pickedFile != null) {
      File original = File(pickedFile.path);

      // Compress
      File? compressed = await compressImage(original);
      if (compressed == null) {
        debugPrint("Compression failed");
        return;
      }

      setState(() {
        _profileImg = compressed;
        _isUploading = true;
      });

      final imageUrl = await uploadCloudinary(_profileImg!);

      if (imageUrl != null) {
        final uid = FirebaseAuth.instance.currentUser!.uid;
        await FirebaseFirestore.instance.collection('user').doc(uid).update({
          'profileImgUrl': imageUrl,
        });
        setState(() {
          _userFuture = fetchCurrentUserModel();
        });

        setState(() {
          profileImgUrl = imageUrl;
          _isUploading = false;
        });
        debugPrint("Image uploaded: $imageUrl");
      }

      setState(() {
        _isUploading = false;
      });
    }
  }

  Future<void> _bannerImgPicker() async {
    final pickedFile = await ImagePicker().pickImage(
      source: ImageSource.gallery,
    );

    if (pickedFile != null) {
      File original = File(pickedFile.path);

      // Compress
      File? compressed = await compressImage(original);
      if (compressed == null) {
        debugPrint("Compression failed");
        return;
      }

      setState(() {
        _bannerImg = compressed;
        _isUploading = true;
      });

      final imageUrl = await uploadCloudinary(_bannerImg!);

      if (imageUrl != null) {
        final uid = FirebaseAuth.instance.currentUser!.uid;
        await FirebaseFirestore.instance.collection('user').doc(uid).update({
          'bannerImgUrl': imageUrl,
        });
        setState(() {
          _userFuture = fetchCurrentUserModel();
        });

        setState(() {
          bannerImgUrl = imageUrl;
          _isUploading = false;
        });
        debugPrint("Image uploaded: $imageUrl");
      }

      setState(() {
        _isUploading = false;
      });
    }
  }

  

  bool isVerified = true;
  late final TabController _ctrl;
  int _index = 0;
  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  late Future<UserModel?> _userFuture;
  @override
  void initState() {
    super.initState();
    _ctrl = TabController(length: 4, vsync: this);
    _userFuture = fetchCurrentUserModel();
  }

  void _updateTab(int index) {
    if (_index != index) {
      setState(() {
        _index = index;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    ThemeData theme = Theme.of(context);
    ColorScheme colorScheme = theme.colorScheme;

    return FutureBuilder<UserModel?>(
      future: _userFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Center(child: CircularProgressIndicator());
        }
        if (snapshot.hasError) {
          return Center(child: Text("Something went wrong: ${snapshot.error}"));
        }
        if (!snapshot.hasData || snapshot.data == null) {
          Future.microtask((){
            Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (_)=>LoginScreen()));
          });
          return Center(child: Text("User data not found"));
        }
        final user = snapshot.data!;
        final List<Widget> pages = [
          PostPageWidget(user: user),
          SkillWidget(),
          OverviewWidget(),
          CodingProfiles(user: user),
        ];

        return RefreshIndicator(
          onRefresh: ()  async{
            setState(() {
              _userFuture = fetchCurrentUserModel();
            });
            await _userFuture;
          },
          child: Scaffold(
            backgroundColor: theme.scaffoldBackgroundColor,
            body: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  //Profile Card
                  _profileCard(
                    context,
                    user,
                    isVerified,
                    _profieImgPicker,
                    _bannerImgPicker,
                    theme,
                    colorScheme,
                    _isUploading,
                  ),
          
                  //points and acheivements details
                  Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: _buildPointsGrid(user),
                  ),
          
                  const SizedBox(height: 12),
                  //tab bar
                  _buildTabBar(
                    _ctrl,
                    _index,
                    _updateTab,
                    context,
                    theme,
                    colorScheme,
                  ),
          
                  IndexedStack(index: _index, children: pages),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

Widget _profileCard(
  BuildContext context,
  UserModel user,
  bool isVerified,
  VoidCallback profileImgPiker,
  VoidCallback bannerImgPicker,
  ThemeData theme,
  ColorScheme colorScheme,
  bool isLoading,
) {
  return Column(
    children: [
      //container for gradient color and profile pic
      Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          color: Theme.of(context).cardColor,
          boxShadow: [
            BoxShadow(
              color: theme.shadowColor.withOpacity(0.1),
              blurRadius: 5,
              spreadRadius: 2,
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              height: 105,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.only(bottomLeft: Radius.circular(16), bottomRight: Radius.circular(16)),
                image:
                    user.bannerImgUrl.isNotEmpty
                        ? DecorationImage(
                          image: NetworkImage(user.bannerImgUrl),
                          fit: BoxFit.fitWidth,
                        )
                        : null,
                gradient:
                    user.bannerImgUrl.isEmpty
                        ? LinearGradient(
                          colors: [
                            theme.colorScheme.primary,
                            theme.colorScheme.secondary,
                          ],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        )
                        : null,
              ),
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  Positioned(
                    bottom: 10,
                    right: 10,
                    child: GestureDetector(
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.black12.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(12),
                          boxShadow: [
                            BoxShadow(
                              color: theme.shadowColor.withOpacity(0.1),
                              blurRadius: 2,
                              spreadRadius: 1,
                            ),
                          ],
                        ),
                        child: IconButton(
                          onPressed: () {
                            bannerImgPicker();
                          },
                          icon: Icon(Icons.camera_alt_outlined, size: 24),
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: -35,
                    left: 20,
                    child: Container(
                      padding: EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        color: Theme.of(context).cardColor,
                        shape: BoxShape.circle,
                      ),
                      child: Stack(
                        clipBehavior: Clip.none,
                        children: [
                          GestureDetector(
                            onTap: profileImgPiker,
                            onLongPress: () {
                              showDialog(
                                context: context,
                                builder: (context) {
                                  return Dialog(
                                    backgroundColor: Colors.transparent,
                                    child: Container(
                                      height: 200,
                                      width: 200,
                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        image: DecorationImage(
                                          image:
                                              user.profileImgUrl.isNotEmpty
                                                  ? NetworkImage(
                                                    user.profileImgUrl,
                                                  )
                                                  : NetworkImage(
                                                    "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTr3jhpAFYpzxx39DRuXIYxNPXc0zI5F6IiMQ&s",
                                                  ),
                                          fit: BoxFit.cover,
                                        ),
                                      ),
                                    ),
                                  );
                                },
                              );
                            },
                            // profile image
                            child: CircleAvatar(
                              radius: 35,
                              backgroundImage:
                                  user.profileImgUrl.isNotEmpty
                                      ? NetworkImage(user.profileImgUrl)
                                      : NetworkImage(
                                            "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSufblmwbitnOroirqrgZmvravDqs-iGCwjbQ&s",
                                          )
                                          as ImageProvider,
                            ),
                          ),
                          Positioned(
                            bottom: -2,
                            right: -2,
                            child: Container(
                              width: 28,
                              height: 28,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: colorScheme.primary,
                                  width: 2,
                                ),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black26,
                                    blurRadius: 4,
                                  ),
                                ],
                              ),
                              child: Icon(
                                Icons.camera_alt_outlined,
                                size: 16,
                                color: colorScheme.primary,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),

      SizedBox(height: 32),
      //name and details Container
      Container(
        margin: EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: theme.cardColor,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: theme.shadowColor.withOpacity(0.1),
              spreadRadius: 2,
              blurRadius: 4,
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            //name and badge
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    captialize(user.name),
                    style: theme.textTheme.headlineLarge?.copyWith(
                      color: colorScheme.onSurface,
                      fontSize: 18,
                    ),
                  ),
                  SizedBox(width: 8),
                  Visibility(
                    visible: isVerified,
                    child: SvgPicture.asset(
                      'assets/profile_page_icons/verified.svg',
                      colorFilter: ColorFilter.mode(
                        colorScheme.primary,
                        BlendMode.srcIn,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            //Job Title and company
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    captialize(user.jobTitle),
                    style: theme.textTheme.bodyLarge?.copyWith(
                      color: colorScheme.onSurface.withOpacity(0.8),
                    ),
                  ),
                  Text(
                    captialize(user.company),
                    style: theme.textTheme.bodyLarge?.copyWith(
                      color: colorScheme.onSurface.withOpacity(0.8),
                    ),
                  ),

                  //additional details of user
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    child: DetailsWidget(
                      icon: Icons.location_on_outlined,
                      text: captialize(user.address),
                      iconColor: colorScheme.onSurface,
                    ),
                  ),

                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Row(
                      spacing: 8,
                      children: [
                        SettingBtn(
                          svgUrl: "assets/profile_page_icons/settings.svg",
                          theme: theme,
                          colorScheme: colorScheme,
                          user: user,
                        ),
                        SettingBtn(
                          svgUrl:
                              "assets/profile_page_icons/edit-pencil-svgrepo-com.svg",
                          isGradient: true,
                          theme: theme,
                          colorScheme: colorScheme,
                          user: user,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    ],
  );
}

String captialize(String s) {
  return s[0].toUpperCase() + s.substring(1).toLowerCase();
}

Widget _buildPointsGrid(UserModel user) {
  return GridView.count(
    shrinkWrap: true,
    padding: EdgeInsets.zero,
    physics: NeverScrollableScrollPhysics(),
    childAspectRatio: 1.9,
    crossAxisSpacing: 8,
    mainAxisSpacing: 8,
    crossAxisCount: 2,

    children: [
      PointsWidget(
        points: user.collabrations,
        category: "Collabrations",
        color: Colors.deepOrangeAccent,
      ),
      PointsWidget(
        points: user.posts,
        category: "Posts",
        color: const Color.fromARGB(173, 41, 73, 255),
      ),
      PointsWidget(
        points: user.points,
        category: "Total Points",
        color: const Color.fromARGB(255, 29, 124, 202),
        isPoints: true,
      ),
      PointsWidget(
        points: user.level,
        category: "Level",
        color: const Color.fromARGB(255, 95, 156, 97),
      ),
      PointsWidget(
        points: user.acheivements,
        category: "Achievements",
        color: const Color.fromARGB(255, 175, 46, 198),
      ),
      PointsWidget(
        points: user.points,
        category: "Rewards",
        color: Colors.white,
        isReward: true,
      ),
    ],
  );
}

Widget _buildTabBar(
  TabController ctrl,
  int index,
  Function updateTab,
  BuildContext context,
  ThemeData theme,
  ColorScheme colorScheme,
) {
  return Container(
    height: 50,
    margin: const EdgeInsets.symmetric(horizontal: 12),
    child: ButtonsTabBar(
      onTap: (val) {
        updateTab(val);
      },
      controller: ctrl,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [colorScheme.primary, colorScheme.secondary],
        ),
        borderRadius: BorderRadius.circular(16),
      ),
      buttonMargin: EdgeInsets.symmetric(horizontal: 8),
      contentPadding: EdgeInsets.symmetric(horizontal: 16),
      unselectedBackgroundColor: Colors.grey[200],
      labelStyle: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
      unselectedLabelStyle: TextStyle(
        color: Colors.black,
        fontWeight: FontWeight.bold,
      ),
      contentCenter: true,
      tabs: [
        Tab(
          icon: Padding(
            padding: const EdgeInsets.all(8.0),
            child: SvgPicture.asset(
              'assets/profile_page_icons/posts_icon.svg',
              width: 30,
            ),
          ),
          text: "Posts",
        ),
        Tab(
          icon: Padding(
            padding: const EdgeInsets.all(8.0),
            child: SvgPicture.asset(
              'assets/profile_page_icons/brain-illustration-1-svgrepo-com.svg',
              width: 20,
            ),
          ),
          text: "Skills",
        ),
        Tab(
          icon: Padding(
            padding: const EdgeInsets.all(8.0),
            child: SvgPicture.asset(
              'assets/profile_page_icons/achievements.svg',
              width: 20,
            ),
          ),
          text: "Achievements",
        ),
        Tab(
          icon: Padding(
            padding: const EdgeInsets.all(8.0),
            child: SvgPicture.asset(
              'assets/profile_page_icons/user-profile-account-person-svgrepo-com.svg',
              width: 20,
            ),
          ),
        ),
      ],
    ),
  );
}
