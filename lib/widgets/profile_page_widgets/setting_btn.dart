import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class SettingBtn extends StatelessWidget {
  final String svgUrl;
  final bool isGradient;
  final ThemeData theme;
  final ColorScheme colorScheme;

  const SettingBtn({super.key, required this.svgUrl, this.isGradient = false, required this.theme, required this.colorScheme});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: isGradient ? colorScheme.primary : Colors.white,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        splashColor: isGradient ? Colors.blueGrey : Colors.grey,
        onTap: () {},
        child: Container(
          padding: EdgeInsets.all(16),
          decoration: BoxDecoration(
            
            border: isGradient ? Border.all(color: Colors.transparent): Border.all(width: 1, color: Colors.grey),
            borderRadius: BorderRadius.circular(16),
          ),
          child: SvgPicture.asset(svgUrl, width: 20, height: 20),
        ),
      ),
    );
  }
}
