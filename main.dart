// main.dart
import 'package:flutter/material.dart';
import 'features/auth/view/splash_screen.dart'; // Assuming you have this file
import 'features/auth/view/login_screen.dart'; // Assuming you have this file
import 'features/auth/view/otp_screen.dart';
import 'features/auth/view/signup_otp_screen.dart'; // Assuming you have this file
import 'features/resume_builder/ view/build_resume_screen.dart';
import 'features/resume_builder/ view/education_screen.dart'; // Assuming you have this file
import 'features/resume_builder/ view/experience_screen.dart'; // Assuming you have this file
import 'features/resume_builder/ view/preference_screen.dart'; // Assuming you have this file
import 'features/resume_builder/ view/see_jobs_screen.dart'; // Assuming you have this file
import 'features/home/view/home_screen.dart'; // Assuming you have this file
import 'features/auth/view/signup_screen.dart'; // Assuming you have this file
import 'features/auth/view/email_login_screen.dart'; // Assuming you have this file
import 'features/kyc/view/registration_confirmed_screen.dart';


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Resume Builder',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      initialRoute: '/splash', // Your initial route
      routes: {
        '/splash': (context) => const SplashScreen(),
        '/login': (context) => const LoginScreen(),
        '/otp': (context) {
          final String identifier = ModalRoute.of(context)!.settings.arguments as String? ?? '';
          return OtpScreen(
            phoneNumber: identifier,
          );
        },
        '/build_resume': (context) => const BuildResumeScreen(), // Defined route for BuildResumeScreen
        '/education': (context) => const EducationScreen(),
        '/experience': (context) => const ExperienceScreen(),
        '/preference': (context) => const PreferenceScreen(),
        '/see_jobs': (context) =>  SeeJobsScreen(),
        '/home': (context) =>  HomeScreen(),
        '/signup': (context) => const SignupScreen(),
        '/email_login': (context) => const EmailLoginScreen(),
        '/registration_confirmed': (context) {
          final String profileType = ModalRoute.of(context)!.settings.arguments as String? ?? 'Individual';
          return RegistrationConfirmedScreen(profileType: profileType);
        },
        '/signup_otp': (context) => SignupOtpScreen(
          phoneNumber: ModalRoute.of(context)!.settings.arguments as String,
        ),
      },
    );
  }
}