import 'package:buttons_tabbar/buttons_tabbar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:problemx/models/profile_models/posts_model.dart';
import 'package:problemx/models/profile_models/user_model.dart';
import 'package:problemx/providers/user_provider.dart';
import 'package:problemx/widgets/profile_page_widgets/coding_profile_widgets.dart/coding_profiles.dart';
import 'package:problemx/widgets/profile_page_widgets/details_widget.dart';
import 'package:problemx/widgets/profile_page_widgets/overview_widget.dart';
import 'package:problemx/widgets/profile_page_widgets/points_widget.dart';
import 'package:problemx/widgets/profile_page_widgets/post_page_widget.dart';
import 'package:problemx/widgets/profile_page_widgets/setting_btn.dart';
import 'package:problemx/widgets/profile_page_widgets/skill_widgets/skill_widget.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';

import 'package:provider/provider.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen>
    with TickerProviderStateMixin {
  File? _bannerImg;
  File? _profileImg;
  

  Future<void> _banner() async {
    final pickedFile = await ImagePicker().pickImage(
      source: ImageSource.gallery,
    );

    if (pickedFile != null) {
      setState(() {
        _bannerImg = File(pickedFile.path);
      });
    }
  }

  Future<void> _profile() async {
    final pickedFile = await ImagePicker().pickImage(
      source: ImageSource.gallery,
    );

    if (pickedFile != null) {
      setState(() {
        _profileImg = File(pickedFile.path);
      });
    }
  }

  bool isVerified = true;
  int points = 50;
  int level = 1;
  int achievements = 0;
  late final TabController _ctrl;
  int _index = 0;
  int collabrations = 0;
  int post = 0;
 

  @override
  void initState() {
    super.initState();
    _ctrl = TabController(length: 4, vsync: this);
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
    final user = Provider.of<UserProvider>(context).user;
   final List<Widget> pages = [
    PostPageWidget(user: user),
    SkillWidget(),
    OverviewWidget(user: user),
    CodingProfiles(user: user),
  ];
    ThemeData theme = Theme.of(context);
    ColorScheme colorScheme = theme.colorScheme;
    return Scaffold(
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
              _banner,
              _profile,
              _bannerImg,
              _profileImg,
              theme,
              colorScheme,
            ),

            //points and acheivements details
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: _buildPointsGrid(
                user.points,
                user.level,
                user.acheivements,
                user.collabrations,
                user,
              ),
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
    );
  }
}

Widget _profileCard(
  BuildContext context,
  UserModel user,
  bool isVerified,
  VoidCallback bannerImgPicker,
  VoidCallback profileImgPiker,
  File? bannerImg,
  File? profileImg,
  ThemeData theme,
  ColorScheme colorScheme,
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
              height: 150,

              decoration: BoxDecoration(
                image:
                    bannerImg != null
                        ? DecorationImage(
                          image: FileImage(bannerImg),
                          fit: BoxFit.cover,
                        )
                        : null,
                gradient:
                    bannerImg == null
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
                    top: 10,
                    right: 10,
                    child: GestureDetector(
                      child: Container(
                        padding: EdgeInsets.all(4),
                        decoration: BoxDecoration(
                          color: Colors.black12,
                          borderRadius: BorderRadius.circular(12),
                          boxShadow: [
                            BoxShadow(
                              color: theme.shadowColor.withOpacity(0.1),
                              blurRadius: 4,
                              spreadRadius: 2,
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
                                          image: FileImage(profileImg!),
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
                                  profileImg != null
                                      ? FileImage(profileImg)
                                      : NetworkImage(user.imgUrl)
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
              padding: const EdgeInsets.all(8.0),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    user.name,
                    style: theme.textTheme.headlineLarge?.copyWith(
                      color: colorScheme.onSurface,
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
                    user.jobTitle,
                    style: theme.textTheme.bodyLarge?.copyWith(
                      color: colorScheme.onSurface.withOpacity(0.8),
                    ),
                  ),
                  Text(
                    user.company,
                    style: theme.textTheme.bodyLarge?.copyWith(
                      color: colorScheme.onSurface.withOpacity(0.8),
                    ),
                  ),

                  //additional details of user
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    child: DetailsWidget(
                      icon: Icons.location_on_outlined,
                      text: user.address,
                      iconColor: colorScheme.onSurface.withOpacity(0.6),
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
                        ),
                        SettingBtn(
                          svgUrl:
                              "assets/profile_page_icons/edit-pencil-svgrepo-com.svg",
                          isGradient: true,
                          theme: theme,
                          colorScheme: colorScheme,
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

Widget _buildPointsGrid(
  int points,
  int level,
  int achievements,
  int collaborators,
  UserModel user,
) {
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
        points: collaborators,
        category: "Collabrations",
        color: Colors.deepOrangeAccent,
      ),
      PointsWidget(
        points: posts.length,
        category: "Posts",
        color: const Color.fromARGB(173, 41, 73, 255),
      ),
      PointsWidget(
        points: points,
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
        points: achievements,
        category: "Achievements",
        color: const Color.fromARGB(255, 175, 46, 198),
      ),
      PointsWidget(
        points: points,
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
