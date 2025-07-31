import 'package:cloudinary_url_gen/cloudinary.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:device_preview/device_preview.dart';
import 'package:problemx/firebase_options.dart';
import 'package:problemx/models/profile_models/user_model.dart';
import 'package:problemx/providers/user_provider.dart';
import 'package:problemx/screens/bottom_navigation_bar/bottom_nav_bar.dart';
import 'package:problemx/screens/login_signup_screens/login_screen.dart';
import 'package:provider/provider.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:problemx/pages/search_screen.dart';

String key =
    "cloudinary://155528471387888:owbIHX2E99MFBQ8Ya903NGG-bls@dlwxxqsgg";
var cloudinary = Cloudinary.fromStringUrl(key);

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  cloudinary.config.urlConfig.secure = true;
  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);

  runApp(kIsWeb ? DevicePreview(builder: (_) => const MyApp()) : const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [ChangeNotifierProvider(create: (_) => UserProvider())],
      child: MaterialApp(
        theme: _buildLightTheme(),
        darkTheme: _buildDarkTheme(),
        debugShowCheckedModeBanner: false,
        home: AuthGateWrapper(),
      ),
    );
  }
}

class AuthGateWrapper extends StatelessWidget {
  const AuthGateWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          // here we have to add splash screen
          return Scaffold(body: Center(child: CircularProgressIndicator()));
        }

        if (!snapshot.hasData) {
          return LoginScreen();
        } else {
          final uid = snapshot.data!.uid;
          return FutureBuilder<DocumentSnapshot>(
            future:
                FirebaseFirestore.instance.collection('user').doc(uid).get(),
            builder: (context, userSnapshot) {
              if (userSnapshot.connectionState == ConnectionState.waiting) {
                return Scaffold(
                  body: Center(child: CircularProgressIndicator()),
                );
              }

              if (!userSnapshot.hasData || !userSnapshot.data!.exists) {
                if (!userSnapshot.hasData || !userSnapshot.data!.exists) {
                  FirebaseAuth.instance.signOut();

                  return LoginScreen(); 
                }
              }

              final userModel = UserModel.fromMap(
                userSnapshot.data!.data()! as Map<String, dynamic>,
              );

              // Set to provider
              Provider.of<UserProvider>(
                context,
                listen: false,
              ).setUser(userModel);

              return BottomNavBar();
            },
          );
        }
      },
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
    ),
    colorScheme: ColorScheme.dark(
      primary: Colors.blue.shade300,
      secondary: Colors.pinkAccent.shade200,
    ),
  );
}
