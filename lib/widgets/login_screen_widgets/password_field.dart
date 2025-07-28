import 'package:flutter/material.dart';

class PasswordField extends StatelessWidget {
  final String label;

  const PasswordField({super.key, required this.label});

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      obscureText: true,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(Icons.lock),
        suffixIcon: Icon(Icons.visibility),
        border: OutlineInputBorder(),
      ),
    );
  }
}
