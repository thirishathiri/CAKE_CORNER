import 'package:cakecorner/login.dart';
import 'package:flutter/material.dart';
// import 'package:cakecorner/home.dart';
import 'package:google_fonts/google_fonts.dart'; // change to your page


class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();

    // Auto navigate after 2 seconds
    Future.delayed(const Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const LoginPage()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFBE8D3), // your theme background

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // APP LOGO
            Icon(
              Icons.cake,
              size: 70,
              color: Color(0xFF6B3B2A), // theme brown
            ),

            const SizedBox(height: 25),

            // APP TITLE
            Text(
              "CakeCorner",
              style: GoogleFonts.poppins(
                color: Color(0xFF6B3B2A),
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
