import 'package:flutter/material.dart';
import 'package:problemx/screens/login_signup_screens/login_screen.dart';
import 'package:problemx/widgets/login_screen_widgets/password_field.dart';
import 'package:problemx/widgets/login_screen_widgets/socialmedia_buttons.dart';
import 'package:problemx/widgets/login_screen_widgets/textformfield.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  bool _toterm = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:  Color.fromARGB(255, 226, 233, 236),
      body: Center(
        child: SingleChildScrollView(
          child: Container(
            margin: EdgeInsets.symmetric(horizontal: 20,vertical: 30),
            padding: EdgeInsets.all(24),
            width: double.infinity,
            constraints: BoxConstraints(
              maxWidth: 400,
            ),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 12,
                  spreadRadius: 4,
                  offset: Offset(0, 5)
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text("Create Account",
                style: TextStyle(fontSize: 24,fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,),
                SizedBox(height: 8,),
                Text("Join the Problem-X Community Today",
                style: TextStyle(fontSize: 14,color: Colors.grey),
                textAlign: TextAlign.center,),
                SizedBox(height: 15,),
                SocialButtons(),
                SizedBox(height: 20,),
                Row(
                  children: [
                    Expanded(child:Divider(
                      thickness: 2,
                      color: Colors.grey,
                    )),
                    Padding(padding: const EdgeInsets.symmetric(horizontal: 10),
                      child: Text("OR"),),
                    Expanded(child: Divider(
                      thickness: 2,
                      color: Colors.grey,
                    )),
                  ],
                ),
                SizedBox(height: 15,),
                Row(
                  children: [
                    Expanded(child: CustomTextField(label: "First Name", icon: Icons.person)),
                    SizedBox(width: 10,),
                    Expanded(child: CustomTextField(label: "Last Name", icon:Icons.person)),
                  ],
                ),
                SizedBox(height: 15,),
                CustomTextField(label: "Company", icon:Icons.apartment),
                SizedBox(height: 15,),
                Row(
                  children: [
                    Expanded(child: CustomTextField(label: "Job Title", icon: Icons.work)),
                    SizedBox(width: 10),
                    Expanded(child: CustomTextField(label: "Location", icon: Icons.location_on)),
                  ],
                ),
                SizedBox(height: 10),
                CustomTextField(label: "Email Address", icon: Icons.email),
                SizedBox(height: 10),
                PasswordField(label: "Password"),
                SizedBox(height: 10),
                PasswordField(label: "Confirm Password"),
                SizedBox(height: 10),
                 Row(
                  children: [
                    Checkbox(value: _toterm, onChanged: (val) {
                      setState(() {
                        _toterm = val!;
                      });
                    }),
                    SizedBox(width: 8,),
                    Expanded(child: Text("I agree to the terms of service and Privacy Policy"))
                  ],
                ),
                SizedBox(height: 15,),
                ElevatedButton(onPressed: (){},
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  padding: EdgeInsets.symmetric(vertical: 12),
                ),
                 child: Text("Create Account ->"),),
                 SizedBox(height:15,),
                Center(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                      Text("Already Have an Account?"),  
                  TextButton(onPressed: (){
                    Navigator.push(context,
                    MaterialPageRoute(builder: (context)=> LoginScreen()),);
                  },
                   child: Text("Login",style: TextStyle(color: Colors.blue),)),
                  ],
                  ),
                ),
              Container(
                margin: EdgeInsets.symmetric(horizontal: 20,vertical: 30),
                padding: EdgeInsets.all(08),
                width: double.infinity,
                constraints: BoxConstraints(
                maxWidth: 400,),
                decoration: BoxDecoration(
                color:Color.fromARGB(255, 215, 230, 238),
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                BoxShadow(
                  color:  Color.fromARGB(255, 193, 208, 215),
                  blurRadius: 12,
                  spreadRadius: 0.5,
                  
                ),
              ],),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.safety_check,size: 24,),
                  SizedBox(width: 5,),
                  Expanded(child: Text("Your account will be reviewed by our team. Professional accounts are prioritized for faster approval.",
                  style: TextStyle(fontSize: 12, color: Colors.black),))
                ],
              )
              ),
            ],
            ),
          ),
        ),
      )
    );
  }
}