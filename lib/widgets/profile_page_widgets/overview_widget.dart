import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:percent_indicator/linear_percent_indicator.dart';
import 'package:problemx/providers/user_provider.dart';
import 'package:provider/provider.dart';

class OverviewWidget extends StatelessWidget {
  const OverviewWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final userProvider = Provider.of<UserProvider>(context);
    final user = userProvider.user;
    if (user == null) {
  return const Center(child: CircularProgressIndicator());
 }

    final xp = userProvider.xp;
    final currentLevel = user.level;
    final xpToNext = userProvider.xpToNextLevel;
    final percent = xpToNext <= 0 ? 1.0 : xp / (xp + xpToNext);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      margin: const EdgeInsets.all(12),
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
          /// Header
          Row(
            children: [
              SvgPicture.asset(
                'assets/profile_page_icons/star-svgrepo-com.svg',
                width: 30,
                height: 30,
                colorFilter: ColorFilter.mode(
                  Theme.of(context).colorScheme.onSurface,
                  BlendMode.srcIn,
                ),
              ),
              const SizedBox(width: 8),
              Text(
                "Level Progress",
                style: Theme.of(context).textTheme.headlineMedium,
              ),
            ],
          ),
          const SizedBox(height: 16),

          /// Current Level
          Text(
            "Current Level - $currentLevel",
            style: Theme.of(context).textTheme.bodyLarge,
          ),
          const SizedBox(height: 8),

          /// XP Bar
          LinearPercentIndicator(
            animation: true,
            animateFromLastPercent: true,
            lineHeight: 20,
            percent: percent.clamp(0.0, 1.0),
            backgroundColor: Colors.grey.shade300,
            linearGradient: LinearGradient(
              colors: [
                Theme.of(context).colorScheme.primary,
                Theme.of(context).colorScheme.secondary,
              ],
            ),
            barRadius: const Radius.circular(12),
          ),
          const SizedBox(height: 4),
          Text(
            xpToNext > 0
                ? "$xp XP • $xpToNext XP to next level"
                : "$xp XP • Max Level Reached",
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: Theme.of(context).colorScheme.onSurface,
                ),
          ),

          const Divider(height: 32),

          /// Badges / Rewards
          user.claimedBadges.isEmpty
              ? Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Theme.of(context).cardColor.withOpacity(0.7),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Center(
                    child: Text(
                      "No Rewards yet",
                      style: Theme.of(context).textTheme.labelLarge?.copyWith(
                            color: Theme.of(context).colorScheme.onSurface,
                          ),
                    ),
                  ),
                )
              : ListView.separated(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: user.claimedBadges.length,
                  separatorBuilder: (_, __) => const Divider(),
                  itemBuilder: (context, index) {
                    final badge = user.claimedBadges[index];
                    return ListTile(
                      title: Text(
                        badge,
                        style: Theme.of(context).textTheme.labelMedium,
                      ),
                      trailing: const Chip(label: Text("Claimed")),
                    );
                  },
                ),
        ],
      ),
    );
  }
}
