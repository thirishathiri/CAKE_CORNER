// import 'package:cakecorner/demo.dart';
// import 'package:cakecorner/home.dart';
import 'package:cakecorner/splashscreen.dart';
import 'package:flutter/material.dart';
// import 'package:cakecorner/bottomnav.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: Color(0xFFFBE8D3), // Page BG
        primaryColor: Color(0xFF6B3B2A), // Main color
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Color(0xFFFFF8F0),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: Color(0xFFD9A382), width: 1.5),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: Color(0xFF6B3B2A), width: 2),
          ),
          labelStyle: TextStyle(color: Color(0xFF6B3B2A)),
        ),
      ),
      home: SplashScreen(),
    );
  }
}
