import 'package:cakecorner/productdetail.dart';
import 'package:flutter/material.dart';
import 'package:cakecorner/globels.dart';

// Global cart list
List<Map<String, String>> cart = [];
// Global wishlist
List<Map<String, String>> wishlist = [];

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // Product list
  List<Map<String, String>> allProducts = [
    {"title": "Brownie Classic", "image": "assets/images/bro1.jpg", "price": "120"},
    {"title": "Walnut Brownie", "image": "assets/images/bro2.jpg", "price": "150"},
    {"title": "Fudge Brownie", "image": "assets/images/bro3.jpg", "price": "180"},
    {"title": "Choco Fudge", "image": "assets/images/bro4.jpg", "price": "200"},
    {"title": "Choco Cookie", "image": "assets/images/cook1.jpg", "price": "35"},
    {"title": "Butter Crunch", "image": "assets/images/cook2.jpg", "price": "40"},
    {"title": "Oats Cookie", "image": "assets/images/cook3.jpg", "price": "45"},
    {"title": "Double Choco", "image": "assets/images/cook4.jpg", "price": "50"},
    {"title": "Cashew Cookie", "image": "assets/images/cook5.jpg", "price": "55"},
    {"title": "Vanilla Cupcake", "image": "assets/images/cup1.jpg", "price": "70"},
    {"title": "Choco Swirl", "image": "assets/images/cup2.jpg", "price": "80"},
    {"title": "Strawb Cupcake", "image": "assets/images/cup3.jpg", "price": "75"},
    {"title": "berry Cupcake", "image": "assets/images/cup4.jpg", "price": "85"},
    {"title": "Classic Donut", "image": "assets/images/dow1.jpg", "price": "50"},
    {"title": "Choco Donut", "image": "assets/images/dow2.jpg", "price": "60"},
    {"title": "berry Donut", "image": "assets/images/dow3.jpg", "price": "55"},
    {"title": "Sprinkle Donut", "image": "assets/images/dow4.jpg", "price": "65"},
    {"title": "Cele Hamper", "image": "assets/images/gf1.jpg", "price": "1200"},
    {"title": "Chocol Hamper", "image": "assets/images/gf2.jpg", "price": "1500"},
    {"title": "Festive Hamper", "image": "assets/images/gf3.webp", "price": "1800"},
  ];

  String searchQuery = "";

  @override
  Widget build(BuildContext context) {
    List<Map<String, String>> displayedProducts = allProducts
        .where((product) => product["title"]!.toLowerCase().contains(searchQuery.toLowerCase()))
        .toList();

    return Scaffold(
      backgroundColor: const Color(0xFFFBE8D3),
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: const Color(0xFF6B3B2A),
        title: const Text(
          "Home Page",
          style: TextStyle(color: Color(0xFFFBE8D3), fontSize: 25, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),

      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // 🔍 SEARCH BAR
            TextField(
              decoration: InputDecoration(
                filled: true,
                fillColor: const Color(0xFFFFF8F0),
                hintText: "Search products...",
                prefixIcon: const Icon(Icons.search, color: Color(0xFF6B3B2A)),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: Color(0xFFD9A382), width: 1.5),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: Color(0xFF6B3B2A), width: 2),
                ),
              ),
              onChanged: (value) {
                setState(() => searchQuery = value);
              },
            ),

            const SizedBox(height: 20),

            // PRODUCTS
            Expanded(
              child: SingleChildScrollView(
                child: displayedProducts.isEmpty
                    ? const Center(
                        child: Padding(
                          padding: EdgeInsets.all(20),
                          child: Text(
                            "No products found",
                            style: TextStyle(
                                color: Color(0xFF6B3B2A),
                                fontSize: 18),
                          ),
                        ),
                      )
                    : Wrap(
                        spacing: 16,
                        runSpacing: 16,
                        children: displayedProducts.map((product) {
                          bool isWishlisted = wishlist.any(
                            (item) => item["title"] == product["title"],
                          );

                          return InkWell(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) =>
                                      ProductDetailsPage(product: product),
                                ),
                              );
                            },
                            child: Container(
                              width: (MediaQuery.of(context).size.width - 48) / 2,
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: const Color(0xFFFFF8F0),
                                borderRadius: BorderRadius.circular(12),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.grey.withOpacity(0.2),
                                    blurRadius: 5,
                                    offset: const Offset(0, 3),
                                  ),
                                ],
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  // ⭐ WISHLIST ON IMAGE
                                  Stack(
                                    children: [
                                      ClipRRect(
                                        borderRadius: BorderRadius.circular(10),
                                        child: Image.asset(
                                          product["image"]!,
                                          height: 120,
                                          width: double.infinity,
                                          fit: BoxFit.cover,
                                        ),
                                      ),

                                      // ❤️ HEART ICON
                                      Positioned(
                                        top: 6,
                                        right: 6,
                                        child: GestureDetector(
                                          onTap: () {
                                            setState(() {
                                              if (isWishlisted) {
                                                wishlist.removeWhere((item) =>
                                                    item["title"] ==
                                                    product["title"]);
                                              } else {
                                                wishlist.add(product);
                                              }
                                            });
                                          },
                                          child: Icon(
                                            isWishlisted
                                                ? Icons.favorite
                                                : Icons.favorite_border,
                                            color: Colors.red,
                                            size: 26,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),

                                  const SizedBox(height: 8),

                                  Text(
                                    product["title"]!,
                                    style: const TextStyle(
                                      color: Color(0xFF6B3B2A),
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),

                                  const SizedBox(height: 4),

                                  Text(
                                    "₹${product["price"]!}",
                                    style: const TextStyle(
                                      color: Color(0xFF6B3B2A),
                                      fontSize: 15,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),

                                  const SizedBox(height: 8),

                                  // ADD BUTTON
                                  ElevatedButton(
                                    onPressed: () {
                                      setState(() => cart.add(product));
                                    },
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: const Color(0xFF6B3B2A),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                    ),
                                    child: const Text(
                                      "Add",
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 14,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        }).toList(),
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
