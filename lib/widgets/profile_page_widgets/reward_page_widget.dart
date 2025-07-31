import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:problemx/models/profile_models/user_model.dart';
import 'package:problemx/providers/user_provider.dart';
import 'package:provider/provider.dart';

class RewardPageWidget extends StatefulWidget {
  const RewardPageWidget({super.key});

  @override
  State<RewardPageWidget> createState() => _RewardPageWidgetState();
}

class _RewardPageWidgetState extends State<RewardPageWidget> {
  @override
  Widget build(BuildContext context) {
    ThemeData theme = Theme.of(context);
    ColorScheme colorScheme = theme.colorScheme;
    final user = Provider.of<UserProvider>(context).user;
    if (user == null) {
  return const Center(child: CircularProgressIndicator());
}
    return SingleChildScrollView(
      child: Container(
        color: theme.scaffoldBackgroundColor,
        padding: EdgeInsets.all(12),
        child: Column(
          mainAxisSize: MainAxisSize.max,
          children: [
            ListTile(
              leading: SvgPicture.asset(
                'assets/profile_page_icons/star.svg',
                width: 50,
              ),
              title: Text(
                "Rewards & Achievements",
                style: TextStyle(
                  color: Theme.of(context).colorScheme.onSurface,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              trailing: IconButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                icon: Icon(
                  Icons.close,
                  color: Theme.of(context).colorScheme.onSurface,
                  size: 24,
                ),
              ),
            ),

            SizedBox(height: 16),
            //level 1 Badge
            _badgeContainer(
              context,
              user,
              "assets/profile_page_icons/rocket.svg",
              "Innovative Pioneer",
              "Points Required",
              "Epic",
              500,
              Colors.greenAccent,
              100,
              theme,
              colorScheme,
            ),
            //Level 2 Badge
            _badgeContainer(
              context,
              user,
              "assets/profile_page_icons/collabrate.svg",
              "Master Collaborator",
              "Complete 25+ Collabrators",
              "Rare",
              1000,
              Colors.purpleAccent,
              300,
              theme,
              colorScheme,
            ),
            //Level 3 Badge
            _badgeContainer(
              context,
              user,
              "assets/profile_page_icons/crossed-swords-.svg",
              "Code Warrior",
              "Solve 500+ coding problems",
              "Legendary",
              2000,
              Colors.yellow.shade800,
              500,
              theme,
              colorScheme,
            ),
          ],
        ),
      ),
    );
  }

  Widget _badgeContainer(
    BuildContext context,
    UserModel user,
    String icon,
    String title,
    String requirement,
    String difficulty,
    int pointsRequired,
    Color color,
    int pointsGain,
    ThemeData theme,
    ColorScheme colorScheme,
  ) {
    bool claimed = user.claimedBadges.contains(title);
    return Container(
      padding: EdgeInsets.all(12),
      margin: EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: theme.cardColor,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: theme.shadowColor.withOpacity(0.1),
            blurRadius: 5,
            spreadRadius: 2,
          ),
        ],
      ),
      child: Column(
        children: [
          Align(
            alignment: Alignment.topRight,
            child: Chip(
              side: BorderSide(style: BorderStyle.none),
              backgroundColor: color,
              label: Text(difficulty),
            ),
          ),
          SvgPicture.asset(icon, width: 50),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Center(
              child: Text(
                title,
                style: theme.textTheme.labelMedium!.copyWith(
                  color: colorScheme.onSurface,
                  fontSize: 20,
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(
              "$requirement - $pointsRequired Points",
              style: theme.textTheme.bodySmall!.copyWith(
                color: colorScheme.onSurface,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Theme(
              data: Theme.of(context).copyWith(
                splashFactory:
                    (claimed || user.points < pointsRequired)
                        ? NoSplash.splashFactory
                        : InkSplash.splashFactory,
                highlightColor: Colors.transparent,
                splashColor: Colors.transparent,
              ),
              child: ElevatedButton(
                style: ButtonStyle(
                  mouseCursor: WidgetStatePropertyAll(
                    user.points >= pointsRequired && !claimed
                        ? SystemMouseCursors.click
                        : SystemMouseCursors.basic,
                  ),
                  backgroundColor: WidgetStateProperty.all(
                    user.points >= pointsRequired && !claimed
                        ? Colors.blue
                        : Colors.blueGrey,
                  ),
                  foregroundColor: WidgetStateProperty.all(Colors.white),
                  side: WidgetStatePropertyAll(
                    BorderSide(style: BorderStyle.none),
                  ),
                ),
                onPressed:  (claimed || user.points < pointsRequired)
        ? null // disables tap event completely
        : () {
                  if (user.points >= pointsRequired && !claimed) {
                    Provider.of<UserProvider>(
                      context,
                      listen: false,
                    ).claimBadge(title, pointsGain);
                    showDialog(
                      context: context,
                      builder: (BuildContext context) {
                        return AlertDialog(
                          title: SvgPicture.asset(icon, width: 40),
                          content: Text(
                            "You Won $title Badge & Gained $pointsGain Points",
                          ),
                          actions: [
                            TextButton(
                              onPressed: () {
                                Navigator.pop(context);
                              },
                              child: Text("OK"),
                            ),
                          ],
                        );
                      },
                    );
                  }
                },
                child: Text(claimed ? "Claimed" : "Claim"),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
