import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:problemx/providers/user_provider.dart';
import 'package:problemx/widgets/profile_page_widgets/reward_page_widget.dart';
import 'package:provider/provider.dart';

class PointsWidget extends StatelessWidget {
  final int points;

  final String category;
  final Color color;
  final bool isReward;
  final bool isPoints;
  final bool isLevel;
  const PointsWidget({
    super.key,
    required this.points,
    required this.category,
    required this.color,
    this.isReward = false,
    this.isPoints = false,
    this.isLevel = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      decoration: BoxDecoration(
        color: isReward ? Colors.orangeAccent : Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Theme.of(context).shadowColor.withOpacity(0.1),
            blurRadius: 5,
            spreadRadius: 2,
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          Visibility(
            visible: !isReward,
            replacement: InkWell(
              onTap: () {
                final userProvider = Provider.of<UserProvider>(
                  context,
                  listen: false,
                );

                showDialog(
                  context: context,
                  builder:
                      (context) => ChangeNotifierProvider.value(
                        value: userProvider,
                        child: Builder(
                          builder: (innerContext) {
                            return Dialog.fullscreen(child: RewardPageWidget());
                          },
                        ),
                      ),
                );
              },
              child: SvgPicture.asset(
                'assets/profile_page_icons/reward.svg',
                height: 30,
              ),
            ),
            child:
                isPoints
                    ? Consumer<UserProvider>(
                      builder: (context, provider, child) {
                        if(!provider.isInitialized){
                          return CircularProgressIndicator();
                        }
                        return Text(
                          "${provider.user.points}",
                          style: TextStyle(
                            color: color,
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        );
                      },
                    )
                    : Text(
                      points.toString(),
                      style: TextStyle(
                        color: color,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
          ),

          Text(category, style: Theme.of(context).textTheme.labelSmall!.copyWith(color: Theme.of(context).colorScheme.onSurface)),
        ],
      ),
    );
  }
}
