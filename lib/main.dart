import 'package:cloudinary_url_gen/cloudinary.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:device_preview/device_preview.dart';
import 'package:problemx/firebase_options.dart';
import 'package:problemx/models/profile_models/user_model.dart';
import 'package:problemx/pages/profile_page/profile_screen.dart';
import 'package:problemx/providers/user_provider.dart';
import 'package:problemx/screens/login_signup_screens/login_screen.dart';
import 'package:provider/provider.dart';

String key =
    "cloudinary://155528471387888:owbIHX2E99MFBQ8Ya903NGG-bls@dlwxxqsgg";
var cloudinary = Cloudinary.fromStringUrl(key);


void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform
  );
  cloudinary.config.urlConfig.secure = true;
  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  
  if (kIsWeb) {
    runApp(
      DevicePreview(
        builder:
            (context) => ChangeNotifierProvider(
              create:
                  (context) => UserProvider(
                    UserModel(
                      imgUrl:
                          "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSsb_V_Ha4XAl47doWf_2lF-actuld60ssYew&s",
                      name: "Alex Rivera",
                      jobTitle: "Senior Software Engineer & Innovation Lead",
                      address: "San Francisco, CA",
                      company: "TechCorp Solutions",
                      joinDate: "January 2022",
                      email: "alex.rivera@techcorp.com",
                      mobile: "6307653242",
                      profileLink: "http://localhost:62312/",
                      githubProfile: "https://github.com/aravindpunyamantula",
                      hackerRankProfile:
                          "https://www.hackerrank.com/profile/aravindpunyaman1",
                      codechefProfile:
                          "https://www.codechef.com/users/yoke_hint_20",
                      leetcodeProfile: "https://leetcode.com/u/23MH1A1252/",
                      level: 0,
                      points: 50,
                      claimedBadges: [],
                      collabrations: 2,
                      acheivements: 1,
                      bio:
                          "Passionate about solving complex problems through innovative technology solutions. Experienced in AI/ML, distributed systems, and product development.",
                    ),
                  ),
              child: MainApp(),
            ),
      ),
    );
  } else {
    runApp(
      ChangeNotifierProvider(
        create:
            (context) => UserProvider(
              UserModel(
                imgUrl:
                    "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSsb_V_Ha4XAl47doWf_2lF-actuld60ssYew&s",
                name: "Alex Rivera",
                jobTitle: "Senior Software Engineer & Innovation Lead",
                address: "San Francisco, CA",
                company: "TechCorp Solutions",
                joinDate: "January 2022",
                email: "alex.rivera@techcorp.com",
                mobile: "6307653242",
                profileLink: "http://localhost:62312/",
                githubProfile: "https://github.com/aravindpunyamantula",
                hackerRankProfile:
                    "https://www.hackerrank.com/profile/aravindpunyaman1",
                codechefProfile: "https://www.codechef.com/users/yoke_hint_20",
                leetcodeProfile: "https://leetcode.com/u/23MH1A1252/",
                points: 600,
                bio:
                    "Passionate about solving complex problems through innovative technology solutions. Experienced in AI/ML, distributed systems, and product development.",
                claimedBadges: [],
              ),
            ),
        child: MainApp(),
      ),
    );
  }
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      themeMode: ThemeMode.system,
      theme: _buildLightTheme(),
      darkTheme: _buildDarkTheme(),
      home: ProfileScreen(),
    );
  }
}

ThemeData _buildLightTheme() {
  final baseTextTheme = GoogleFonts.poppinsTextTheme();

  return ThemeData(
    brightness: Brightness.light,
    scaffoldBackgroundColor: Colors.white,
    textTheme: baseTextTheme.copyWith(
      headlineLarge: GoogleFonts.poppins(
        fontSize: 26,
        fontWeight: FontWeight.w700,
        color: Colors.black,
      ),
      headlineMedium: GoogleFonts.poppins(
        fontSize: 22,
        fontWeight: FontWeight.w600,
        color: Colors.black,
      ),
      headlineSmall: GoogleFonts.poppins(
        fontSize: 16,
        fontWeight: FontWeight.w500,
        color: Colors.black87,
      ),
      bodyLarge: GoogleFonts.inter(
        fontSize: 16,
        fontWeight: FontWeight.w500,
        color: Colors.black87,
      ),
      bodyMedium: GoogleFonts.inter(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        color: Colors.black87,
      ),
      labelMedium: GoogleFonts.inter(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        color: Colors.black54,
      ),
      labelSmall: GoogleFonts.inter(
        fontSize: 13,
        fontWeight: FontWeight.w400,
        color: Colors.black87,
      ),
    ),
    colorScheme: ColorScheme.light(
      primary: Colors.blue.shade800,
      secondary: Colors.pinkAccent,
    ),
  );
}

ThemeData _buildDarkTheme() {
  final baseTextTheme = GoogleFonts.poppinsTextTheme();

  return ThemeData(
    brightness: Brightness.dark,
    scaffoldBackgroundColor: Colors.grey.shade900,
    textTheme: baseTextTheme.copyWith(
      headlineLarge: GoogleFonts.poppins(
        fontSize: 26,
        fontWeight: FontWeight.w700,
        color: Colors.white,
      ),
      headlineMedium: GoogleFonts.poppins(
        fontSize: 22,
        fontWeight: FontWeight.w600,
        color: Colors.white,
      ),
      bodyLarge: GoogleFonts.inter(
        fontSize: 16,
        fontWeight: FontWeight.w500,
        color: Colors.white,
      ),
      bodyMedium: GoogleFonts.inter(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        color: Colors.white70,
      ),
      labelMedium: GoogleFonts.inter(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        color: Colors.grey.shade400,
      ),
      labelSmall: GoogleFonts.inter(
        fontSize: 13,
        fontWeight: FontWeight.w400,
        color: Colors.grey.shade300,
      ),
    ),
    colorScheme: ColorScheme.dark(
      primary: Colors.blue.shade300,
      secondary: Colors.pinkAccent.shade200,
    ),
  );
}
