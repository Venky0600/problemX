import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:problemx/models/profile_models/user_model.dart';
import 'package:problemx/providers/user_provider.dart';
import 'package:problemx/screens/settings_and_editprofile/edit_profile.dart';
import 'package:problemx/screens/settings_and_editprofile/settings.dart';
import 'package:provider/provider.dart';

class SettingBtn extends StatelessWidget {
  final String svgUrl;
  final bool isGradient;
  final ThemeData theme;
  final ColorScheme colorScheme;
  final UserModel user;

  const SettingBtn({
    super.key,
    required this.svgUrl,
    this.isGradient = false,
    required this.theme,
    required this.colorScheme,
    required this.user,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: isGradient ? colorScheme.primary : Colors.white,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        splashColor: isGradient ? Colors.blueGrey : Colors.grey,
        onTap: () {
          final userProvider = Provider.of<UserProvider>(
            context,
            listen: false,
          );

          Navigator.push(
            context,
            MaterialPageRoute(
              builder:
                  (context) => ChangeNotifierProvider.value(
                    value: userProvider,
                    child: !isGradient ? Settings() : EditProfile(),
                  ),
            ),
          );
        },
        child: Container(
          padding: EdgeInsets.all(16),
          decoration: BoxDecoration(
            border:
                isGradient
                    ? Border.all(color: Colors.transparent)
                    : Border.all(width: 1, color: Colors.grey),
            borderRadius: BorderRadius.circular(16),
          ),
          child: SvgPicture.asset(svgUrl, width: 20, height: 20),
        ),
      ),
    );
  }
}
