import 'dart:io';
import 'package:cakecorner/login.dart';
import 'package:cakecorner/wishlist.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

List<Map<String, String>> wishlist = []; // Global wishlist

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  String userName = "Thirisha";
  String phoneNumber = "+91 98765 43210";
  File? profileImage;

  @override
  void initState() {
    super.initState();
    loadUserPhone();
  }

  // Load phone number from SharedPreferences
  void loadUserPhone() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? savedPhone = prefs.getString('userPhone');
    if (savedPhone != null) {
      setState(() {
        phoneNumber = savedPhone;
      });
    }
  }

  void showLogoutDialog() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          backgroundColor: const Color(0xFFFFF8F0),
          title: const Text(
            "Logout",
            style: TextStyle(color: Color(0xFF6B3B2A), fontWeight: FontWeight.bold),
          ),
          content: const Text(
            "Are you sure you want to logout?",
            style: TextStyle(color: Colors.black87, fontSize: 16),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Cancel", style: TextStyle(color: Colors.grey, fontSize: 16)),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (_) => LoginPage()),
                );
              },
              child: const Text(
                "Logout",
                style: TextStyle(color: Color(0xFF6B3B2A), fontWeight: FontWeight.bold, fontSize: 16),
              ),
            ),
          ],
        );
      },
    );
  }

  void openEditSheet() {
    final nameController = TextEditingController(text: userName);
    final phoneController = TextEditingController(text: phoneNumber);

    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFFFBE8D3),
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(25))),
      isScrollControlled: true,
      builder: (context) {
        return Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom,
            left: 20,
            right: 20,
            top: 30,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              GestureDetector(
                child: CircleAvatar(
                  radius: 45,
                  backgroundColor: const Color(0xFF6B3B2A).withOpacity(0.3),
                  backgroundImage: profileImage != null
                      ? FileImage(profileImage!)
                      : const AssetImage("assets/images/profile.webp") as ImageProvider,
                  child: const Align(
                    alignment: Alignment.bottomRight,
                    child: CircleAvatar(
                      radius: 15,
                      backgroundColor: Color(0xFF6B3B2A),
                      child: Icon(Icons.edit, color: Colors.white, size: 16),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              TextField(
                controller: nameController,
                decoration: InputDecoration(
                  labelText: "Name",
                  filled: true,
                  fillColor: const Color(0xFFFFF8F0),
                  enabledBorder: OutlineInputBorder(
                    borderSide: const BorderSide(color: Color(0xFFD9A382), width: 1.5),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: const BorderSide(color: Color(0xFF6B3B2A), width: 2),
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
              const SizedBox(height: 15),
              TextField(
                controller: phoneController,
                keyboardType: TextInputType.phone,
                decoration: InputDecoration(
                  labelText: "Phone Number",
                  filled: true,
                  fillColor: const Color(0xFFFFF8F0),
                  enabledBorder: OutlineInputBorder(
                    borderSide: const BorderSide(color: Color(0xFFD9A382), width: 1.5),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: const BorderSide(color: Color(0xFF6B3B2A), width: 2),
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
              const SizedBox(height: 25),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF6B3B2A),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  onPressed: () async {
                    setState(() {
                      userName = nameController.text;
                      phoneNumber = phoneController.text;
                    });

                    SharedPreferences prefs = await SharedPreferences.getInstance();
                    await prefs.setString('userPhone', phoneNumber);

                    Navigator.pop(context);
                  },
                  child: const Text("Save Changes", style: TextStyle(color: Colors.white, fontSize: 16)),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        );
      },
    );
  }

  void openWishlist() {
    Navigator.push(context, MaterialPageRoute(builder: (_) => const WishlistPage()));
  }

  Widget _buildOption(IconData icon, String title, {VoidCallback? onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 15),
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 15),
        decoration: BoxDecoration(
          color: const Color(0xFFFFF8F0),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: const Color(0xFFD9A382), width: 1.5),
        ),
        child: Row(
          children: [
            Icon(icon, color: const Color(0xFF6B3B2A), size: 28),
            const SizedBox(width: 15),
            Text(
              title,
              style: const TextStyle(color: Color(0xFF6B3B2A), fontSize: 18, fontWeight: FontWeight.w500),
            ),
            const Spacer(),
            const Icon(Icons.arrow_forward_ios, size: 18, color: Color(0xFF6B3B2A)),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFBE8D3),
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: const Color(0xFF6B3B2A),
        centerTitle: true,
        titleTextStyle: const TextStyle(color: Color(0xFFFBE8D3), fontSize: 25, fontWeight: FontWeight.bold),
        title: const Text("Profile"),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            CircleAvatar(
              radius: 55,
              backgroundColor: const Color(0xFF6B3B2A).withOpacity(0.25),
              backgroundImage: profileImage != null
                  ? FileImage(profileImage!)
                  : const AssetImage("assets/images/profile.webp") as ImageProvider,
            ),
            const SizedBox(height: 15),
            Text(userName, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Color(0xFF6B3B2A))),
            const SizedBox(height: 6),
            Text(phoneNumber, style: const TextStyle(fontSize: 16, color: Colors.black54)),
            const SizedBox(height: 20),
            SizedBox(
              width: 150,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF6B3B2A),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                onPressed: openEditSheet,
                child: const Text("Edit Profile", style: TextStyle(color: Colors.white)),
              ),
            ),
            const SizedBox(height: 25),
            _buildOption(Icons.shopping_bag, "My Orders"),
            _buildOption(Icons.favorite, "Wishlist", onTap: openWishlist),
            _buildOption(Icons.location_on, "Saved Addresses"),
            _buildOption(Icons.notifications, "Notifications"),
            _buildOption(Icons.settings, "Settings"),
            const SizedBox(height: 30),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.redAccent,
                padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 12),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              onPressed: showLogoutDialog,
              child: const Text("Logout", style: TextStyle(color: Colors.white, fontSize: 16)),
            ),
          ],
        ),
      ),
    );
  }
}
