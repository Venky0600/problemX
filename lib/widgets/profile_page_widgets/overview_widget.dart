import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:percent_indicator/flutter_percent_indicator.dart';
import 'package:problemx/models/profile_models/user_model.dart';
import 'package:problemx/providers/user_provider.dart';
import 'package:provider/provider.dart';

class OverviewWidget extends StatefulWidget {
 final UserModel user;
 const OverviewWidget({super.key, required this.user});

  @override
  State<OverviewWidget> createState() => _OverviewWidgetState();
}

class _OverviewWidgetState extends State<OverviewWidget> {
  @override
  Widget build(BuildContext context) {
    final userProvider = Provider.of<UserProvider>(context);
    final user = userProvider.user;
    final xp = userProvider.xp;
    final currentLevel = userProvider.user.level;
    final xpToNext = userProvider.xpToNextLevel;
    double percent = xpToNext <= 0 ? 1.0 : xp / (xp + xpToNext);
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(12),
      margin: EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Theme.of(context).shadowColor.withOpacity(0.1),
            spreadRadius: 2,
            blurRadius: 3,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              SvgPicture.asset(
                'assets/profile_page_icons/star-svgrepo-com.svg',
                colorFilter: ColorFilter.mode(Theme.of(context).colorScheme.onSurface, BlendMode.srcIn),
                width: 30,
                height: 30,
              ),
              SizedBox(width: 8),
              Text(
                "Level Progress",
                style: Theme.of(context).textTheme.headlineMedium,
              ),
            ],
          ),

          SizedBox(height: 16),

          Text(
            "Current Level - $currentLevel",
            style: Theme.of(context).textTheme.bodyLarge,
          ),
          SizedBox(height: 8),
          Container(
            width: double.infinity,
            decoration: BoxDecoration(borderRadius: BorderRadius.circular(12)),
            child: LinearPercentIndicator(
              animation: true,
              animateFromLastPercent: true,
              lineHeight: 20,
              percent: percent > 1.0 ? 1.0 : percent,
              backgroundColor: Colors.grey.shade300,
              linearGradient: LinearGradient(
                colors: [
                  Theme.of(context).colorScheme.primary,
                  Theme.of(context).colorScheme.secondary,
                ],
              ),
              barRadius: Radius.circular(12),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(4.0),
            child: Text(
              xpToNext > 0
                  ? "$xp XP • $xpToNext XP to next level"
                  : "$xp XP • Max Level Reached",
              style: Theme.of(context).textTheme.bodySmall!.copyWith(
                color: Theme.of(context).colorScheme.onSurface,
              ),
            ),
          ),
          Divider(color: Colors.grey),
          user.claimedBadges.isEmpty
              ? Container(
                padding: EdgeInsets.all(12),
                margin: EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Theme.of(context).cardColor.withOpacity(0.7),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Center(
                  child: Text(
                    "No Rewards yet",
                    style: Theme.of(context).textTheme.labelLarge!.copyWith(
                      color: Theme.of(context).colorScheme.onSurface,
                    ),
                  ),
                ),
              )
              : ListView.separated(
                separatorBuilder: (context, index) => Divider(),
                itemCount: user.claimedBadges.length,
                shrinkWrap: true,
                itemBuilder: (context, index) {
                  final badge = user.claimedBadges[index];
                  return ListTile(
                    title: Text(
                      badge,
                      style: Theme.of(context).textTheme.labelMedium!.copyWith(
                        color: Theme.of(context).colorScheme.onSurface,
                      ),
                    ),
                    trailing: Chip(label: Text("Claimed")),
                  );
                },
              ),
        ],
      ),
    );
  }
}
