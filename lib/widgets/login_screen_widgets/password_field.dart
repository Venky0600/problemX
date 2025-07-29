import 'package:flutter/material.dart';

class PasswordField extends StatefulWidget {
  final String label;
  final TextEditingController ctrl;
  final String? Function(String) validate;

  const PasswordField({super.key, required this.label, required this.ctrl, required this.validate});

  @override
  State<PasswordField> createState() => _PasswordFieldState();
}

class _PasswordFieldState extends State<PasswordField> {
   bool show = false;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: widget.ctrl,
      validator: (val){
        return widget.validate(val ?? "");
      },
      obscureText: !show,
      decoration: InputDecoration(
        labelText: widget.label,
        prefixIcon: Icon(Icons.lock),
        suffixIcon: IconButton(onPressed: (){
          setState(() {
            show = !show;
          });
        }, icon: show ? Icon(Icons.visibility_off_outlined):Icon(Icons.visibility_outlined),),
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
