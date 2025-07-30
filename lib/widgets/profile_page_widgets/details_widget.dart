import 'package:flutter/material.dart';

class DetailsWidget extends StatelessWidget{
  final IconData icon;
  final String text;
  final Color iconColor;
  const DetailsWidget({super.key, required this.icon, required this.text, required this.iconColor});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Icon(icon, color: iconColor, ),
        SizedBox(width: 4,),
        Text(text, style: Theme.of(context).textTheme.labelLarge!.copyWith(color: Theme.of(context).colorScheme.onSurface),)
      ],
    );
    
  }

}