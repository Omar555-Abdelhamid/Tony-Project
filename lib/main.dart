import 'package:flutter/material.dart';
import 'package:mat_app/presentation/pages/auth/splash_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'UniConnect',
      theme: ThemeData(
        primaryColor: const Color(0xFFC7E8CA), // Mint Green Primary
        colorScheme: ColorScheme.fromSwatch().copyWith(
          secondary: const Color(0xFFF9F9F9), // Off White Secondary
          surface: const Color(0xFFC7E8CA), // Mint Green Background
        ),
        fontFamily: 'Inter',
        textTheme: const TextTheme(
          displayLarge: TextStyle(color: Color(0xFF111111)), // Text Dark
          bodyLarge: TextStyle(color: Color(0xFF111111)), // Text Dark
          bodyMedium: TextStyle(color: Color(0xFF666666)), // Text Light
        ),
      ),
      home: const SplashScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}
