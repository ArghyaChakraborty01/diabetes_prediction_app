import 'package:diabetes_prediction_app/profile_page.dart';
import 'package:diabetes_prediction_app/signup_page.dart';
import 'package:flutter/material.dart';
import 'change_password_page.dart';
import 'history_page.dart';
import 'home_page.dart';
import 'image_prediction_page.dart';
import 'login_page.dart';

void main() {
  runApp(const DiabetesApp());
}

class DiabetesApp extends StatefulWidget {
  const DiabetesApp({super.key});

  @override
  State<DiabetesApp> createState() => _DiabetesAppState();
}

class _DiabetesAppState extends State<DiabetesApp> {
  ThemeMode _themeMode = ThemeMode.light;

  void _toggleTheme(bool isDark) {
    setState(() {
      _themeMode = isDark ? ThemeMode.dark : ThemeMode.light;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Diabetes Prediction",
      theme: ThemeData.light(),
      darkTheme: ThemeData.dark(),
      themeMode: _themeMode,
      debugShowCheckedModeBanner: false,
      initialRoute: '/login',
      routes: {
        '/login': (context) => const LoginPage(),
        '/signup': (context) => const SignupPage(),
        '/home': (context) => HomePage(onThemeChanged: _toggleTheme, themeMode: _themeMode),
        '/history': (context) => const HistoryPage(),
        '/profile': (context) => const ProfilePage(),
        '/change_password': (context) => const ChangePasswordPage(),
        // '/image_prediction': (context) => const ImagePredictionPage(),

      },
    );
  }
}
