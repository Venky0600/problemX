import 'package:flutter/material.dart';

class Text_Field extends StatelessWidget {
  final TextEditingController controller;
  final String hint;
  final String label;
  final bool isPassword;

  const Text_Field({
    required this.controller,
    required this.hint,
    required this.label,
    this.isPassword = false,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      obscureText: isPassword,
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
        suffixIcon: isPassword ? Icon(Icons.visibility_off) : null,
      ),
    );
  }
}