import 'package:cakecorner/OTP_page.dart';
import 'package:cakecorner/signup.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController phoneController = TextEditingController();
  bool isButtonEnabled = false;

  @override
  void initState() {
    super.initState();

    phoneController.addListener(() {
      bool enable = phoneController.text.length == 10;
      if (enable != isButtonEnabled) {
        setState(() {
          isButtonEnabled = enable;
        });
      }

      if (phoneController.text.length == 10) {
        FocusScope.of(context).unfocus(); // close keyboard
      }
    });
  }

  // Save phone number in SharedPreferences
  Future<void> _savePhoneNumber() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('userPhone', phoneController.text);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFBE8D3),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(25),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 60),
            Center(
              child: Text(
                "CakeCorner",
                style: GoogleFonts.playfairDisplay(
                  fontSize: 38,
                  color: const Color(0xFF6B3B2A),
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(height: 10),
            Center(
              child: Text(
                "Welcome Back!",
                style: GoogleFonts.poppins(
                  fontSize: 18,
                  color: const Color(0xFF6B3B2A),
                ),
              ),
            ),
            const SizedBox(height: 50),
            Text(
              "Phone Number",
              style: GoogleFonts.poppins(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: const Color(0xFF6B3B2A),
              ),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: phoneController,
              keyboardType: TextInputType.phone,
              maxLength: 10,
              decoration: const InputDecoration(
                hintText: "Enter your mobile number",
                counterText: "",
              ),
            ),
            const SizedBox(height: 25),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  backgroundColor: const Color(0xFF6B3B2A),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ).copyWith(
                  backgroundColor: MaterialStateProperty.resolveWith<Color>(
                    (Set<MaterialState> states) {
                      if (!isButtonEnabled) return Colors.brown.shade200;
                      return const Color(0xFF6B3B2A);
                    },
                  ),
                ),
                onPressed: isButtonEnabled
                    ? () async {
                        await _savePhoneNumber(); // Save phone number
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => const OtpPage()),
                        );
                      }
                    : null,
                child: Text(
                  "Send OTP",
                  style: GoogleFonts.poppins(
                    fontSize: 17,
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 15),
            Center(
              child: GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const SignupPage()),
                  );
                },
                child: RichText(
                  text: TextSpan(
                    text: "Don't have an account? ",
                    style: GoogleFonts.poppins(
                      fontSize: 14,
                      color: Colors.black54,
                    ),
                    children: [
                      TextSpan(
                        text: "Sign Up",
                        style: GoogleFonts.poppins(
                          fontSize: 14,
                          color: const Color(0xFF6B3B2A),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),
            Center(
              child: Text(
                "We will send an OTP for verification",
                style: GoogleFonts.poppins(
                  fontSize: 14,
                  color: Colors.black54,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
