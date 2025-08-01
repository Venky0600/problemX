import 'package:flutter/material.dart';

class SplashScreen extends StatelessWidget{
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Image(image: AssetImage('assets/problemX_logo-removebg-preview.png'));
  }
}