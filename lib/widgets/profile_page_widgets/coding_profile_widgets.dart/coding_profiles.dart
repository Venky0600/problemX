import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:problemx/models/profile_models/user_model.dart';
import 'package:url_launcher/url_launcher.dart';

class CodingProfiles extends StatelessWidget{
 final UserModel user;
  const CodingProfiles({super.key, required this.user});

Future<void> _launchUrl(String url) async {
  Uri uri = Uri.parse(url);
  if(await canLaunchUrl(uri)){
    await launchUrl(uri, mode: LaunchMode.inAppBrowserView);
  }else{
    throw 'Could not launch $url';
  }
}

  @override
  Widget build(BuildContext context) {
    ThemeData theme = Theme.of(context);
    ColorScheme  colorScheme = theme.colorScheme;
    return Column(children: [
      //container for about
      
        _aboutContainer(theme, colorScheme),

      //contaner for contact information
      _contactInformationContainer(theme, colorScheme),

      //container for social links
      _socialLinksContainer(theme, colorScheme),

      //container for Quick Stats
      _quickStats(theme, colorScheme)
    ],);
  }
 Widget _aboutContainer(ThemeData theme, ColorScheme colorScheme) {
  return Container(
    padding: EdgeInsets.all(12),
    margin: EdgeInsets.all(12),
    decoration: BoxDecoration(
      color: theme.cardColor,
      borderRadius: BorderRadius.circular(12),
      boxShadow: [
        BoxShadow(
          color: theme.shadowColor.withOpacity(0.1),
          spreadRadius: 2,
          blurRadius: 3
        )
      ]
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "About",
          style: theme.textTheme.titleLarge!.copyWith(
            color: colorScheme.onSurface,
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height: 12),
        if (user.bio != null && user.bio!.isNotEmpty)
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(
              user.bio!,
              style: theme.textTheme.bodyMedium!.copyWith(
                color: colorScheme.onSurface,
              ),
            ),
          )
        else
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(
              "No bio provided.",
              style: theme.textTheme.bodyMedium!.copyWith(
                color: colorScheme.onSurface.withOpacity(0.6),
              ),
            ),
          ),
      ],
    ),
  );
}

Widget _contactInformationContainer(ThemeData theme, ColorScheme colorScheme) {
  return Container(
    padding: EdgeInsets.all(12),
    margin: EdgeInsets.all(12),
    decoration: BoxDecoration(
      color: theme.cardColor,
      borderRadius: BorderRadius.circular(12),
      boxShadow: [
        BoxShadow(
          color: theme.shadowColor.withOpacity(0.1),
          spreadRadius: 2,
          blurRadius: 3,
        )
      ],
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 8,
      children: [
        Text("Contact Information", style: theme.textTheme.titleLarge!.copyWith(
            color: colorScheme.onSurface,
            fontWeight: FontWeight.bold,
          ),),
        SizedBox(height: 12),

        if (user.email.isNotEmpty)
          Row(
            children: [
              Icon(Icons.mail_outline, color: colorScheme.onSurface,),
              SizedBox(width: 8),
              Text(user.email, style: theme.textTheme.labelLarge!.copyWith(color: colorScheme.onSurface),),
            ],
          ),
        if (user.mobile.isNotEmpty)
          Row(
            children: [
              Icon(Icons.phone_outlined, color: colorScheme.onSurface,),
              SizedBox(width: 8),
              Text(user.mobile, style: theme.textTheme.labelLarge!.copyWith(color: colorScheme.onSurface),),
            ],
          ),
        if (user.profileLink != null && user.profileLink!.isNotEmpty)
          GestureDetector(
            onTap: (){
              _launchUrl(user.profileLink!);
            },
            child: Row(
              children: [
                Icon(Icons.language_outlined, color: colorScheme.onSurface,),
                SizedBox(width: 8),
                Text(user.profileLink!, style: theme.textTheme.labelLarge!.copyWith(color: colorScheme.onSurface),),
              ],
            ),
          ),
        if (user.address.isNotEmpty)
          Row(
            children: [
              Icon(Icons.location_on_outlined, color: colorScheme.onSurface,),
              SizedBox(width: 8),
              Text(user.address, style: theme.textTheme.labelLarge!.copyWith(color: colorScheme.onSurface),),
            ],
          ),
      ],
    ),
  );
}

  Widget _socialLinksContainer(ThemeData theme, ColorScheme colorScheme){
    return Container(
       padding: EdgeInsets.all(12),
    margin: EdgeInsets.all(12),
    decoration: BoxDecoration(
      color: theme.cardColor,
      borderRadius: BorderRadius.circular(12),
      boxShadow: [
        BoxShadow(
          color: theme.shadowColor.withOpacity(0.1),
          spreadRadius: 2,
          blurRadius: 3,
        )
      ],
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("Coding Profiles", style: theme.textTheme.titleLarge!.copyWith(
            color: colorScheme.onSurface,
            fontWeight: FontWeight.bold,
          ),),
        SizedBox(height: 12),
        if(user.leetcodeProfile!.isNotEmpty && user.leetcodeProfile != null)
           _buildLinkTile("Leetcode", "assets/profile_page_icons/leetcode.svg", user.leetcodeProfile!, colorScheme, theme),
        if(user.codechefProfile!.isNotEmpty && user.codechefProfile != null)
           _buildLinkTile("CodeChef", "assets/profile_page_icons/codeChef.svg", user.codechefProfile!, colorScheme, theme),
        if(user.hackerRankProfile!.isNotEmpty && user.hackerRankProfile != null)
           _buildLinkTile("HackerRank", "assets/profile_page_icons/hackerRank.svg", user.hackerRankProfile!, colorScheme, theme),
        if(user.githubProfile!.isNotEmpty && user.githubProfile != null)
           _buildLinkTile("Github", "assets/profile_page_icons/github.svg", user.githubProfile!, colorScheme, theme),

      ],
    ),
    );
  }

Widget _buildLinkTile(String title, String icon, String url, ColorScheme colorScheme, ThemeData theme){
  return InkWell(
    onTap: ()=> _launchUrl(url),
    child: Padding(padding: EdgeInsets.symmetric(vertical: 12),
    child: Row(
      children: [
        SvgPicture.asset(icon, width: 25, colorFilter: ColorFilter.mode(colorScheme.onSurface, BlendMode.srcIn),),
        SizedBox(width: 8,),
        Text(title, style: theme.textTheme.labelMedium!.copyWith(color: colorScheme.onSurface),)
      ], 
    ),),
  );
}

  Widget _quickStats(ThemeData theme, ColorScheme colorScheme){
    return Container(
      padding: EdgeInsets.all(12),
    margin: EdgeInsets.all(12),
    decoration: BoxDecoration(
      color: theme.cardColor,
      borderRadius: BorderRadius.circular(12),
      boxShadow: [
        BoxShadow(
          color: theme.shadowColor.withOpacity(0.1),
          spreadRadius: 2,
          blurRadius: 3,
        )
      ],
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 8,
      children: [
         Text("Quick Stats", style: theme.textTheme.titleLarge!.copyWith(
            color: colorScheme.onSurface,
            fontWeight: FontWeight.bold,
          ),),
        SizedBox(height: 12),

        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text("Member since", style: theme.textTheme.labelLarge!.copyWith(color: colorScheme.onSurface),),
            Text(user.joinDate, style: theme.textTheme.titleMedium!.copyWith(color: colorScheme.onSurface, fontWeight: FontWeight.bold),),
          ],
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text("Current Level", style: theme.textTheme.labelLarge!.copyWith(color: colorScheme.onSurface),),
            Text("${user.level}", style: theme.textTheme.titleMedium!.copyWith(color: colorScheme.onSurface, fontWeight: FontWeight.bold),)
          ],
        )
      ],
    ),
    );
  }

}