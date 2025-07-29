import 'package:flutter/material.dart';

class CustomTextField extends StatelessWidget {
  final String label;
  final IconData icon;
  final TextEditingController ctrl;
  final String? Function(String) validate;
  

  const CustomTextField({
    super.key,
    required this.label,
    required this.icon,
    required this.ctrl,
    required this.validate,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: ctrl,
      validator: (val){
        return validate(val ?? "");
      },
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon),
         border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        errorStyle: TextStyle(color: Colors.red),
        errorBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.redAccent, ),
          borderRadius: BorderRadius.circular(12)
        )
      
      ),
    );
  }
}
