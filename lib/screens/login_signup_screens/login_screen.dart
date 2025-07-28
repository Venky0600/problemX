import 'package:flutter/material.dart';
import 'package:problemx/screens/login_signup_screens/signup_screen.dart';
import 'package:problemx/widgets/login_screen_widgets/socialmedia_buttons.dart';
import 'package:problemx/widgets/login_screen_widgets/textfield.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:  Color.fromARGB(255, 226, 233, 236),
      body: Center(
        child: SingleChildScrollView(
          child: 
          Container(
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
              children: [
                Text("Wecome Back",
                style: TextStyle(fontSize: 24,fontWeight: FontWeight.bold),),
                SizedBox(height: 4,),
                Text("Sign in to your ProblemX account",style: TextStyle(color: Colors.grey),),
                SizedBox(height: 20,),
                SocialButtons(),
                SizedBox(height: 15,),
                Row(
                  children: [
                    Expanded(child: Divider(
                      thickness: 2,
                      color: Colors.grey,
                    )),
                     Padding(
                     padding: const EdgeInsets.symmetric(horizontal: 10),
                      child: Text("OR"),
                    ),
                    Expanded(child: Divider(
                      thickness: 2,
                      color: Colors.grey,
                    )),
                  ],
                ),
                SizedBox(height: 20,),
                Text_Field(controller: emailController, hint: "Hari06@gmail.com", label: "EMAIL ADDRESS"),
                SizedBox(height: 20,),
                Text_Field(controller: passwordController, hint: "12345678", label: "PASSWORD"),
                SizedBox(height: 20,),
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(onPressed: (){

                  }, child: Text("Forgot password",style: TextStyle(color: Colors.blue),)),
                ),
                SizedBox(height: 20,),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(onPressed: (){}, 
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color.fromARGB(255, 142, 57, 245)
                  ),
                  child: Text("Login ->",style: TextStyle(color: Colors.white),)),
                ),
                SizedBox(height:20,),
                Text("don't have an account?"),
                TextButton(onPressed: (){
                  Navigator.push(context,
                  MaterialPageRoute(builder: (context)=> SignupScreen()),);
                },
                 child: Text("Sign In",style: TextStyle(color: Colors.blue),))
              ],
            ),
          ),
        ),
      )
    );
  }
}