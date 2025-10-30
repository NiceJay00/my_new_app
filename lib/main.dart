import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

// Import all your screen files
import 'screens/auth/splash/splash_screen.dart';
import 'screens/auth/signin/signin_screen.dart';
import 'screens/auth/sign_up/sign_up_screen.dart';
import 'screens/auth/forgot_password/forgot_password_screen.dart';
import 'navigation/app_routes.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'package:my_new_app/screens/home/home_page.dart';


void main() async {
  // ...
  WidgetsFlutterBinding.ensureInitialized();
await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // Define your route names as constants for easy reference
  static const String routeSplash = AppRoutes.splash;
  static const String routeSignIn = AppRoutes.signIn;
  static const String routeSignUp = AppRoutes.signUp;
  static const String routeForgotPassword = AppRoutes.forgotPassword;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CoLab App',
      debugShowCheckedModeBanner: false,

      // Define the theme for the entire app
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF660B05)),
        useMaterial3: true,
        textTheme: GoogleFonts.interTextTheme(),
      ),

      // Initial route when app starts
  initialRoute: routeSplash,

      // Define all routes in one place
      routes: {
  routeSplash: (context) => const SplashScreenWidget(),
  routeSignIn: (context) => const SigninWidget(),
  routeSignUp: (context) => const SignUpWidget(),
  routeForgotPassword: (context) => const ForgotPasswordWidget(),
  AppRoutes.home: (context) => const HomePage(),
      },

      // Optional: handle undefined routes
      onUnknownRoute: (settings) {
        return MaterialPageRoute(
          builder: (context) => const SplashScreenWidget(),
        );
      },
    );
  }
}
