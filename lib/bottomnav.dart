import 'package:flutter/material.dart';
import 'package:cakecorner/home.dart';
import 'package:cakecorner/categorie.dart';
import 'package:cakecorner/profile.dart';
import 'package:cakecorner/card.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;

  // Screens for each tab
  final List<Widget> _screens = [
    const HomePage(),
    const CategoriesPage(),
    const CartPage(),
    const ProfilePage(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  // ===========================
  // EXIT APP DIALOG
  // ===========================
  Future<bool> showExitDialog() async {
    bool exitApp = false;

    await showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        backgroundColor: const Color(0xFFFFF8F0),
        title: const Text(
          "Exit App",
          style: TextStyle(
            color: Color(0xFF6B3B2A),
            fontWeight: FontWeight.bold,
          ),
        ),
        content: const Text(
          "Are you sure you want to exit this app?",
          style: TextStyle(
            color: Colors.black87,
            fontSize: 16,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context); // close dialog
            },
            child: const Text(
              "Cancel",
              style: TextStyle(color: Colors.grey),
            ),
          ),
          TextButton(
            onPressed: () {
              exitApp = true; // allow exit
              Navigator.pop(context);
            },
            child: const Text(
              "Exit",
              style: TextStyle(
                color: Color(0xFF6B3B2A),
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );

    return exitApp;
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: showExitDialog, // handles back-button exit
      child: Scaffold(
        body: _screens[_selectedIndex],
        bottomNavigationBar: BottomNavigationBar(
          backgroundColor: const Color(0xFFFFF8F0),
          selectedItemColor: const Color(0xFF6B3B2A),
          unselectedItemColor: Colors.grey,
          currentIndex: _selectedIndex,
          onTap: _onItemTapped,
          type: BottomNavigationBarType.fixed,
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.home),
              label: "Home",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.category),
              label: "Categories",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.shopping_cart),
              label: "Cart",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person),
              label: "Profile",
            ),
          ],
        ),
      ),
    );
  }
}
