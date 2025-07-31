import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:problemx/screens/bottom_navigation_bar/bottom_nav_bar.dart';
import 'package:problemx/screens/login_signup_screens/signup_screen.dart';
import 'package:problemx/widgets/login_screen_widgets/socialmedia_buttons.dart';
import 'package:problemx/widgets/login_screen_widgets/textfield.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _key = GlobalKey<FormState>();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  bool isLoading = false;
  void loginAccount() async {
    setState(() {
      isLoading = true;
    });

    await Future.delayed(Duration(seconds: 2));

    setState(() {
      isLoading = false;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: Colors.green,
        content: Text(
          "Login Successfully",
          style: Theme.of(
            context,
          ).textTheme.bodyMedium!.copyWith(color: Colors.white),
        ),
      ),
    );
  }



  @override
  Widget build(BuildContext context) {
    ThemeData theme = Theme.of(context);
    ColorScheme colorScheme = theme.colorScheme;
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: Center(
        child: SingleChildScrollView(
          child: Container(
            margin: EdgeInsets.symmetric(horizontal: 20, vertical: 30),
            padding: EdgeInsets.all(24),
            width: double.infinity,
            constraints: BoxConstraints(maxWidth: 400),
            decoration: BoxDecoration(
              color: Theme.of(context).cardColor,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Theme.of(context).shadowColor.withOpacity(0.1),
                  blurRadius: 12,
                  spreadRadius: 4,
                  offset: Offset(0, 5),
                ),
              ],
            ),
            child: Form(
              key: _key,
              child: Column(
                children: [
                  Text(
                    "Welcome Back",
                    style: theme.textTheme.headlineLarge!.copyWith(
                      color: colorScheme.onSurface,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    "Sign in to your ProblemX account",
                    style: TextStyle(color: Colors.grey),
                  ),
                  SizedBox(height: 20),
                  SocialButtons(),
                  SizedBox(height: 15),
                  Row(
                    children: [
                      Expanded(
                        child: Divider(thickness: 2, color: Colors.grey),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 10),
                        child: Text(
                          "OR",
                          style: theme.textTheme.bodySmall!.copyWith(
                            color: colorScheme.onSurface,
                          ),
                        ),
                      ),
                      Expanded(
                        child: Divider(thickness: 2, color: Colors.grey),
                      ),
                    ],
                  ),
                  SizedBox(height: 20),
                  TextFieldWidget(
                    controller: emailController,
                    hint: "alice@gmail.com",
                    label: "EMAIL ADDRESS",
                    validate: check,
                  ),
                  SizedBox(height: 20),
                  TextFieldWidget(
                    controller: passwordController,
                    hint: "Alice@45678",
                    label: "PASSWORD",
                    validate: check,
                  ),
                  SizedBox(height: 20),
                  Align(
                    alignment: Alignment.centerRight,
                    child: TextButton(
                      onPressed: () {},
                      child: Text(
                        "Forgot password",
                        style: TextStyle(color: Colors.blue),
                      ),
                    ),
                  ),
                  SizedBox(height: 20),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () async {
                        if (_key.currentState!.validate()) {
                          setState(() {
                            isLoading = true;
                          });
                          try {
                            final credential = await FirebaseAuth.instance
                                .signInWithEmailAndPassword(
                                  email: emailController.text.trim(),
                                  password: passwordController.text.trim(),
                                );
                              if(!mounted) return;
                            if (credential.user != null) {
                              Navigator.pushAndRemoveUntil(
                                context,
                                MaterialPageRoute(
                                  builder:
                                      (context) =>
                                          BottomNavBar(),
                                ),
                                (route) => false,
                              );
                            } else {
                              throw Exception('User is null after sign in.');
                            }

                            await Future.delayed(Duration(seconds: 2));
                            if (!mounted) return;
                            setState(() {
                              isLoading = false;
                            });
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                backgroundColor: Colors.green,
                                content: Text(
                                  "Login Successfully",
                                  style: TextStyle(color: Colors.white),
                                ),
                              ),
                            );
                           
                          } on FirebaseAuthException catch (e) {
                              if (!mounted) return;
                            setState(() {
                              isLoading = false;
                            });
                            debugPrint("Login Error: $e");
                            debugPrint("FirebaseAuthException Code: ${e.code}");
                            debugPrint(
                              "FirebaseAuthException Message: ${e.message}",
                            );
                            String errorMsg = "Invalid Username or Password";
                            if (e.code == "user-not-found") {
                              errorMsg = "No user found with this email";
                            } else if (e.code == "wrong-password") {
                              errorMsg = "Wrong Password";
                            }
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                backgroundColor: Colors.red,

                                content: Text(
                                  errorMsg,
                                  style: TextStyle(color: Colors.white),
                                ),
                              ),
                            );
                          }
                        } else {
                            if (!mounted) return;
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              backgroundColor: Colors.red,

                              content: Text(
                                "Fill Fields Properly",
                                style: TextStyle(color: Colors.white),
                              ),
                            ),
                          );
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color.fromARGB(
                          255,
                          142,
                          57,
                          245,
                        ),
                      ),
                      child:
                          isLoading
                              ? SizedBox(
                                height: 20,
                                width: 20,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: Colors.white,
                                ),
                              )
                              : Text(
                                "Login",
                                style: TextStyle(color: Colors.white),
                              ),
                    ),
                  ),
                  SizedBox(height: 20),
                  Text("don't have an account?"),
                  TextButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => SignupScreen()),
                      );
                    },
                    child: Text(
                      "Sign Up",
                      style: TextStyle(color: Colors.blue),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  String? check(String? val) {
   
    if (val == null || val.trim().isEmpty) {
      return "Fill this field";
    }

    return null;
  }
}
