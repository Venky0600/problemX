import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class SocialButtons extends StatelessWidget {
  const SocialButtons({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _buildButton("assets/login_screen_icons/google.svg", 'Continue with Google   '),
         SizedBox(height: 12),
        Row(
          children: [ 
          ],
        )
      ],
    );
  }
  
  Widget _buildButton(String icon, String label) {
    return ElevatedButton.icon(
      onPressed: () {},
      icon: Padding(
        padding: const EdgeInsets.all(8.0),
        child: SvgPicture.asset(icon, width: 20,),
      ),
      label: Text(label, style:  TextStyle(color: Colors.black)),
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.white,
        padding: EdgeInsets.symmetric(vertical: 14),
        side: BorderSide(color: Colors.grey.shade300),
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
    );
  }
}