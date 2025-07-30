import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:problemx/screens/login_signup_screens/login_screen.dart';
import 'package:problemx/widgets/login_screen_widgets/password_field.dart';
import 'package:problemx/widgets/login_screen_widgets/socialmedia_buttons.dart';
import 'package:problemx/widgets/login_screen_widgets/textformfield.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final _formKey = GlobalKey<FormState>();
  bool _toterm = false;
  bool isLoading = false;
  void createAccount() async {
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
          "Account created Successfully",
          style: Theme.of(
            context,
          ).textTheme.bodyMedium!.copyWith(color: Colors.white),
        ),
      ),
    );
  }

  final TextEditingController firstNameCtrl = TextEditingController();
  final TextEditingController lastNameCtrl = TextEditingController();
  final TextEditingController companyNameCtrl = TextEditingController();
  final TextEditingController jobTitleCtrl = TextEditingController();
  final TextEditingController locationCtrl = TextEditingController();
  final TextEditingController emailCtrl = TextEditingController();
  final TextEditingController passwordCtrl = TextEditingController();
  final TextEditingController confirmPassCtrl = TextEditingController();
  @override
  void dispose() {
    firstNameCtrl.dispose();
    lastNameCtrl.dispose();
    companyNameCtrl.dispose();
    jobTitleCtrl.dispose();
    locationCtrl.dispose();
    emailCtrl.dispose();
    passwordCtrl.dispose();
    confirmPassCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    ThemeData theme = Theme.of(context);
    ColorScheme colorScheme = theme.colorScheme;
    return Scaffold(
      backgroundColor: Color.fromARGB(255, 226, 233, 236),
      body: Center(
        child: SingleChildScrollView(
          child: Container(
            margin: EdgeInsets.symmetric(horizontal: 20, vertical: 30),
            padding: EdgeInsets.all(24),
            width: double.infinity,
            constraints: BoxConstraints(maxWidth: 400),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 12,
                  spreadRadius: 4,
                  offset: Offset(0, 5),
                ),
              ],
            ),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Center(
                    child: Text(
                      "Create Account",
                      style: theme.textTheme.headlineLarge!.copyWith(
                        color: colorScheme.onSurface,
                      ),
                    ),
                  ),

                  SizedBox(height: 8),
                  Center(
                    child: Text(
                      "Join the Problem-X Community Today",
                      style: TextStyle(fontSize: 14, color: Colors.grey),
                      textAlign: TextAlign.center,
                    ),
                  ),
                  SizedBox(height: 15),
                  SocialButtons(),
                  SizedBox(height: 20),
                  Row(
                    children: [
                      Expanded(
                        child: Divider(thickness: 2, color: Colors.grey),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 10),
                        child: Text("OR"),
                      ),
                      Expanded(
                        child: Divider(thickness: 2, color: Colors.grey),
                      ),
                    ],
                  ),
                  SizedBox(height: 15),
                  Row(
                    children: [
                      Expanded(
                        child: CustomTextField(
                          label: "First Name",
                          icon: Icons.person,
                          ctrl: firstNameCtrl,
                          validate: checkNull,
                        ),
                      ),
                      SizedBox(width: 10),
                      Expanded(
                        child: CustomTextField(
                          label: "Last Name",
                          icon: Icons.person,
                          ctrl: lastNameCtrl,
                          validate: checkNull,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 15),
                  CustomTextField(
                    label: "Company",
                    icon: Icons.apartment,
                    ctrl: companyNameCtrl,
                    validate: checkNull,
                  ),
                  SizedBox(height: 15),
                  Row(
                    children: [
                      Expanded(
                        child: CustomTextField(
                          label: "Job Title",
                          icon: Icons.work,
                          ctrl: jobTitleCtrl,
                          validate: checkNull,
                        ),
                      ),
                      SizedBox(width: 10),
                      Expanded(
                        child: CustomTextField(
                          label: "Location",
                          icon: Icons.location_on,
                          ctrl: locationCtrl,
                          validate: checkNull,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 10),
                  CustomTextField(
                    label: "Email Address",
                    icon: Icons.email,
                    ctrl: emailCtrl,
                    validate: emailCheck,
                  ),
                  SizedBox(height: 10),
                  PasswordField(
                    label: "Password",
                    ctrl: passwordCtrl,
                    validate: passCheck,
                  ),
                  SizedBox(height: 10),
                  PasswordField(
                    label: "Confirm Password",
                    ctrl: confirmPassCtrl,
                    validate: confirmPassCheck,
                  ),
                  SizedBox(height: 10),
                  Row(
                    children: [
                      Checkbox(
                        value: _toterm,
                        onChanged: (val) {
                          setState(() {
                            _toterm = val!;
                          });
                        },
                      ),
                      SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          "I agree to the terms of service and Privacy Policy",
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 15),
                  ElevatedButton(
                    onPressed: () async {
                      if (_formKey.currentState!.validate()) {
                        if (_toterm) {
                          try {
                            //here user is created in firestore
                            createAccount();
                            final userCredential = await FirebaseAuth.instance
                                .createUserWithEmailAndPassword(
                                  email: emailCtrl.text.trim(),
                                  password: passwordCtrl.text.trim(),
                                );
                                
                            //taking user id to store the details of user
                            final uid = userCredential.user!.uid;

                            await FirebaseFirestore.instance
                                .collection('user')
                                .doc(uid)
                                .set({
                                  "uid":uid,
                                  "profileImgUrl":"", 
                                  "bannerImgUrl":"",
                                  "name":"${firstNameCtrl.text.trim()} ${lastNameCtrl.text.trim()}",
                                  "address": locationCtrl.text.trim(),
                                  "jobTitle": jobTitleCtrl.text.trim(),
                                  "company": companyNameCtrl.text.trim(),
                                  "joinDate": DateTime.now().toIso8601String(),
                                  "email": emailCtrl.text.trim(),
                                  "mobile":"",
                                  "profileLink": null,
                                  "bio": null,
                                  "leetcodeProfile": null,
                                  "hackerRankProfile": null,
                                  "codechefProfile": null,
                                  "githubProfile": null,
                                  "claimedBadges": [],
                                  "level": 0,
                                  "points": 50,
                                  "collabrations": 0,
                                  "acheivements": 0,
                                });

                            

                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                builder: (context) => LoginScreen(),
                              ),
                            );
                            clear();
                          } catch (e) {
                            if(!mounted) return;
                            setState(() {
                              isLoading = false;
                            });
                            debugPrint("sign Up error: $e");
                          }
                        } else {
                         
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              backgroundColor: Colors.redAccent,
                              content: Text(
                                "You must accept the Terms and Privacy Policy",
                                style: Theme.of(context).textTheme.bodyMedium!
                                    .copyWith(color: Colors.white),
                              ),
                            ),
                          );
                        }
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            backgroundColor: Colors.redAccent,
                            content: Text(
                              "Fill all the fields properly",
                              style: Theme.of(context).textTheme.bodyMedium!
                                  .copyWith(color: Colors.white),
                            ),
                          ),
                        );
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                      foregroundColor: Colors.white,
                      padding: EdgeInsets.symmetric(vertical: 12),
                    ),
                    child:
                        isLoading
                            ? SizedBox(
                              width: 20,
                              height: 20,
                              child: CircularProgressIndicator(
                                color: Colors.white,
                                strokeWidth: 2,
                              ),
                            )
                            : Text("Create Account"),
                  ),
                  SizedBox(height: 15),
                  Center(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text("Already Have an Account?"),
                        TextButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => LoginScreen(),
                              ),
                            );
                          },
                          child: Text(
                            "Login",
                            style: TextStyle(color: Colors.blue),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    margin: EdgeInsets.symmetric(horizontal: 20, vertical: 30),
                    padding: EdgeInsets.all(08),
                    width: double.infinity,
                    constraints: BoxConstraints(maxWidth: 400),
                    decoration: BoxDecoration(
                      color: Color.fromARGB(255, 215, 230, 238),
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(
                          color: Color.fromARGB(255, 193, 208, 215),
                          blurRadius: 12,
                          spreadRadius: 0.5,
                        ),
                      ],
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(Icons.safety_check, size: 24),
                        SizedBox(width: 5),
                        Expanded(
                          child: Text(
                            "Your account will be reviewed by our team. Professional accounts are prioritized for faster approval.",
                            style: TextStyle(fontSize: 12, color: Colors.black),
                          ),
                        ),
                      ],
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

  void clear() {
    firstNameCtrl.clear();
    lastNameCtrl.clear();
    companyNameCtrl.clear();
    jobTitleCtrl.clear();
    locationCtrl.clear();
    emailCtrl.clear();
    passwordCtrl.clear();
    confirmPassCtrl.clear();
  }

  String? emailCheck(String val) {
    val = val.trim();
    if (val.isEmpty) {
      return "Fill this field";
    } else if (!val.contains("@")) {
      return "Enter valid email";
    } else if (!val.contains(".")) {
      return "Enter valid email";
    }

    return null;
  }

  String? checkNull(String val) {
    val = val.trim();
    if (val.isEmpty) {
      return "Fill this feild";
    }

    return null;
  }

  String? passCheck(String val) {
    val = val.trim();
    if (val.isEmpty) {
      return "Fill this field";
    } else if (val.length < 8) {
      return "Password must be contain 8 characters";
    }

    return null;
  }

  String? confirmPassCheck(String val) {
    val = val.trim();
    if (val.isEmpty) {
      return "Fill this Field";
    } else if (val != passwordCtrl.text.trim()) {
      return "Passwords do not match";
    }
    return null;
  }
}
