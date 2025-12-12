import 'package:cakecorner/home.dart';
import 'package:cakecorner/productdetail.dart';
import 'package:flutter/material.dart';
import 'package:cakecorner/globels.dart' hide wishlist;

class CategoriesPage extends StatefulWidget {
  const CategoriesPage({super.key});

  @override
  State<CategoriesPage> createState() => _CategoriesPageState();
}

class _CategoriesPageState extends State<CategoriesPage> {
  final List<Map<String, String>> categoriesWithImages = [
    {"name": "Brownies", "image": "assets/images/bro1.jpg"},
    {"name": "Cookies", "image": "assets/images/cook1.jpg"},
    {"name": "Cupcakes", "image": "assets/images/cup1.jpg"},
    {"name": "Donuts", "image": "assets/images/dow1.jpg"},
    {"name": "Gift Hampers", "image": "assets/images/gf1.jpg"},
  ];

  final Map<String, List<Map<String, String>>> productsByCategory = {
    "Brownies": [
      {"title": "Brownie Classic", "image": "assets/images/bro1.jpg", "price": "120"},
      {"title": "Walnut Brownie", "image": "assets/images/bro2.jpg", "price": "150"},
      {"title": "Fudge Brownie", "image": "assets/images/bro3.jpg", "price": "180"},
      {"title": "Choco Fudge", "image": "assets/images/bro4.jpg", "price": "200"},
    ],
    "Cookies": [
      {"title": "Choco Cookie", "image": "assets/images/cook1.jpg", "price": "35"},
      {"title": "Butter Crunch", "image": "assets/images/cook2.jpg", "price": "40"},
      {"title": "Oats Cookie", "image": "assets/images/cook3.jpg", "price": "45"},
      {"title": "Double Choco", "image": "assets/images/cook4.jpg", "price": "50"},
      {"title": "Cashew Cookie", "image": "assets/images/cook5.jpg", "price": "55"},
    ],
    "Cupcakes": [
      {"title": "Vanilla Cupcake", "image": "assets/images/cup1.jpg", "price": "70"},
      {"title": "Choco Swirl", "image": "assets/images/cup2.jpg", "price": "80"},
      {"title": "Strawb Cupcake", "image": "assets/images/cup3.jpg", "price": "75"},
      {"title": "Berry Cupcake", "image": "assets/images/cup4.jpg", "price": "85"},
    ],
    "Donuts": [
      {"title": "Classic Donut", "image": "assets/images/dow1.jpg", "price": "50"},
      {"title": "Choco Donut", "image": "assets/images/dow2.jpg", "price": "60"},
      {"title": "Berry Donut", "image": "assets/images/dow3.jpg", "price": "55"},
      {"title": "Sprinkle Donut", "image": "assets/images/dow4.jpg", "price": "65"},
    ],
    "Gift Hampers": [
      {"title": "Cele Hamper", "image": "assets/images/gf1.jpg", "price": "1200"},
      {"title": "Chocol Hamper", "image": "assets/images/gf2.jpg", "price": "1500"},
      {"title": "Festive Hamper", "image": "assets/images/gf3.webp", "price": "1800"},
    ],
  };

  String selectedCategory = "Brownies";

  @override
  Widget build(BuildContext context) {
    List<Map<String, String>> displayedProducts = productsByCategory[selectedCategory]!;

    return Scaffold(
      backgroundColor: const Color(0xFFFBE8D3),
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: const Color(0xFF6B3B2A),
        title: const Text("Categories"),
        titleTextStyle: const TextStyle(
          color: Color(0xFFFBE8D3),
          fontSize: 25,
          fontWeight: FontWeight.bold,
        ),
        centerTitle: true,
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [

            /// ------------------ CATEGORY SELECTOR ------------------
            Container(
              height: 140,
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
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: categoriesWithImages.length,
                padding: const EdgeInsets.symmetric(horizontal: 10),
                itemBuilder: (context, index) {
                  final category = categoriesWithImages[index];
                  bool isSelected = category["name"] == selectedCategory;

                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedCategory = category["name"]!;
                      });
                    },
                    child: Container(
                      width: 90,
                      margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
                      decoration: BoxDecoration(
                        color: isSelected ? const Color(0xFF6B3B2A) : const Color(0xFFFFF8F0),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: const Color(0xFFD9A382), width: 1.5),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Image.asset(category["image"]!, height: 80, width: 80, fit: BoxFit.cover),
                          const SizedBox(height: 5),
                          Text(
                            category["name"]!,
                            style: TextStyle(
                              color: isSelected ? Colors.white : const Color(0xFF6B3B2A),
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 20),

            /// ------------------ PRODUCT GRID ------------------
            Expanded(
              child: SingleChildScrollView(
                child: Wrap(
                  spacing: 16,
                  runSpacing: 16,
                  children: displayedProducts.map((product) {
                    bool isWishlisted = wishlist.any((item) => item["title"] == product["title"]);

                    return GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => ProductDetailsPage(product: product),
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
                            
                            /// IMAGE + WISHLIST ICON
                            Stack(
                              children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(12),
                                  child: Image.asset(
                                    product["image"]!,
                                    height: 120,
                                    width: double.infinity,
                                    fit: BoxFit.cover,
                                  ),
                                ),

                                Positioned(
                                  right: 8,
                                  top: 8,
                                  child: InkWell(
                                    onTap: () {
                                      setState(() {
                                        if (isWishlisted) {
                                          wishlist.removeWhere((item) => item["title"] == product["title"]);
                                        } else {
                                          wishlist.add(product);
                                        }
                                      });
                                    },
                                    child: Icon(
                                      isWishlisted ? Icons.favorite : Icons.favorite_border,
                                      color: isWishlisted ? Colors.red : Colors.white,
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
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF6B3B2A),
                              ),
                            ),

                            const SizedBox(height: 4),

                            Text(
                              "₹${product["price"]}",
                              style: const TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w600,
                                color: Color(0xFF6B3B2A),
                              ),
                            ),

                            const SizedBox(height: 8),

                            ElevatedButton(
                              onPressed: () {
                                setState(() {
                                  cart.add(product);
                                });
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFF6B3B2A),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                              ),
                              child: const Text(
                                "Add",
                                style: TextStyle(color: Colors.white),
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
