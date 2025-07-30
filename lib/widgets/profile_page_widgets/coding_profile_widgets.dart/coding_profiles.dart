import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:problemx/models/profile_models/user_model.dart';
import 'package:url_launcher/url_launcher.dart';

class CodingProfiles extends StatelessWidget {
  final UserModel user;

  const CodingProfiles({super.key, required this.user});

  static Future<void> _launchUrl(String url) async {
  if (url.trim().isEmpty) return;

  final uri = Uri.tryParse(url.trim());

  if (uri == null || !(uri.isAbsolute && (uri.hasScheme && (uri.scheme == 'http' || uri.scheme == 'https')))) {
    debugPrint('Invalid URL: $url');
    return;
  }

  if (await canLaunchUrl(uri)) {
    await launchUrl(uri, mode: LaunchMode.inAppBrowserView);
  } else {
    debugPrint('Could not launch: $url');
  }
}


  @override
  Widget build(BuildContext context) {
    ThemeData theme = Theme.of(context);
    ColorScheme colorScheme = theme.colorScheme;

    return Column(
      children: [
        _aboutContainer(theme, colorScheme),
        _contactInformationContainer(theme, colorScheme),
        _socialLinksContainer(theme, colorScheme),
        _quickStats(theme, colorScheme),
      ],
    );
  }

  Widget _aboutContainer(ThemeData theme, ColorScheme colorScheme) {
    return _sectionContainer(
      theme,
      colorScheme,
      title: "About",
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Text(
          (user.bio != null && user.bio!.isNotEmpty)
              ? user.bio!
              : "No bio provided.",
          style: theme.textTheme.bodyMedium!.copyWith(
            color: colorScheme.onSurface.withOpacity(
              (user.bio != null && user.bio!.isNotEmpty) ? 1.0 : 0.6,
            ),
          ),
        ),
      ),
    );
  }

  Widget _contactInformationContainer(
      ThemeData theme, ColorScheme colorScheme) {
    return _sectionContainer(
      theme,
      colorScheme,
      title: "Contact Information",
      children: [
        if (user.email.isNotEmpty)
          _infoRow(Icons.mail_outline, user.email, colorScheme, theme),
        if (user.mobile.isNotEmpty)
          _infoRow(Icons.phone_outlined, user.mobile, colorScheme, theme),
        if (user.profileLink != null && user.profileLink!.isNotEmpty)
          GestureDetector(
            onTap: () => _launchUrl(user.profileLink!),
            child: _infoRow(
              Icons.language_outlined,
              user.profileLink!,
              colorScheme,
              theme,
            ),
          ),
        if (user.address.isNotEmpty)
          _infoRow(Icons.location_on_outlined, user.address, colorScheme, theme),
      ],
    );
  }

  Widget _socialLinksContainer(ThemeData theme, ColorScheme colorScheme) {
    return _sectionContainer(
      theme,
      colorScheme,
      title: "Coding Profiles",
      children: [
        if (user.leetcodeProfile != null &&
            user.leetcodeProfile!.isNotEmpty)
          _buildLinkTile("LeetCode", "assets/profile_page_icons/leetcode.svg",
              user.leetcodeProfile!, colorScheme, theme),
        if (user.codechefProfile != null &&
            user.codechefProfile!.isNotEmpty)
          _buildLinkTile("CodeChef", "assets/profile_page_icons/codeChef.svg",
              user.codechefProfile!, colorScheme, theme),
        if (user.hackerRankProfile != null &&
            user.hackerRankProfile!.isNotEmpty)
          _buildLinkTile("HackerRank",
              "assets/profile_page_icons/hackerRank.svg",
              user.hackerRankProfile!, colorScheme, theme),
        if (user.githubProfile != null && user.githubProfile!.isNotEmpty)
          _buildLinkTile("GitHub", "assets/profile_page_icons/github.svg",
              user.githubProfile!, colorScheme, theme),
      ],
    );
  }

  Widget _quickStats(ThemeData theme, ColorScheme colorScheme) {
    return _sectionContainer(
      theme,
      colorScheme,
      title: "Quick Stats",
      children: [
        _statRow("Member since", user.joinDate.trim().split("T").first, colorScheme, theme),
        _statRow("Current Level", "${user.level}", colorScheme, theme),
      ],
    );
  }

  Widget _sectionContainer(
    ThemeData theme,
    ColorScheme colorScheme, {
    required String title,
    Widget? child,
    List<Widget>? children,
  }) {
    return Container(
      width: double.infinity,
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
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: theme.textTheme.titleLarge!.copyWith(
              color: colorScheme.onSurface,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 12),
          if (child != null) child,
          if (children != null) ...children,
        ],
      ),
    );
  }

  Widget _infoRow(
    IconData icon,
    String text,
    ColorScheme colorScheme,
    ThemeData theme,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6.0),
      child: Row(
        children: [
          Icon(icon, color: colorScheme.onSurface),
          SizedBox(width: 8),
          Flexible(
            child: Text(
              text,
              style: theme.textTheme.labelLarge!
                  .copyWith(color: colorScheme.onSurface),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLinkTile(
    String title,
    String icon,
    String url,
    ColorScheme colorScheme,
    ThemeData theme,
  ) {
    return InkWell(
      onTap: () => _launchUrl(url),
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 12),
        child: Row(
          children: [
            SvgPicture.asset(
              icon,
              width: 25,
              colorFilter:
                  ColorFilter.mode(colorScheme.onSurface, BlendMode.srcIn),
            ),
            SizedBox(width: 8),
            Text(
              url,
              style: theme.textTheme.labelMedium!
                  .copyWith(color: colorScheme.onSurface),
            ),
          ],
        ),
      ),
    );
  }

  Widget _statRow(
    String label,
    String value,
    ColorScheme colorScheme,
    ThemeData theme,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label,
              style: theme.textTheme.labelLarge!
                  .copyWith(color: colorScheme.onSurface)),
          Text(value,
              style: theme.textTheme.titleMedium!.copyWith(
                  color: colorScheme.onSurface, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}
