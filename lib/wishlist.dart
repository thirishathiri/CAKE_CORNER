import 'package:cakecorner/home.dart';
import 'package:flutter/material.dart';
import 'card.dart'; // global cart & wishlist lists

class WishlistPage extends StatelessWidget {
  const WishlistPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFDEDEE),
      appBar: AppBar(
        //automaticallyImplyLeading: false,
        backgroundColor: const Color(0xFF6B3B2A),
        title: const Text("WishList"),
        titleTextStyle: const TextStyle(
          color: Color(0xFFFBE8D3),
          fontSize: 25,
          fontWeight: FontWeight.bold,
        ),
        centerTitle: true,
      ),
      body: wishlist.isEmpty
          ? const Center(
              child: Text(
                "Your wishlist is empty 💔",
                style: TextStyle(
                  color: Color(0xFF6B3B2A),
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                ),
              ),
            )
          : Padding(
              padding: const EdgeInsets.all(16.0),
              child: GridView.builder(
                itemCount: wishlist.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                  childAspectRatio: 0.7,
                ),
                itemBuilder: (context, index) {
                  final item = wishlist[index];

                  return Container(
                    decoration: BoxDecoration(
                      color: const Color(0xFFFFF0F0),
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
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        ClipRRect(
                          borderRadius: const BorderRadius.vertical(
                              top: Radius.circular(12)),
                          child: Image.asset(
                            item["image"]!,
                            height: 100,
                            width: double.infinity,
                            fit: BoxFit.cover,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          item["title"]!,
                          style: const TextStyle(
                            color: Color(0xFF6B3B2A),
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          "₹${item["price"]!}",
                          style: const TextStyle(
                            color: Color(0xFF6B3B2A),
                            fontSize: 13,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        const Spacer(),

                        // --- ACTION BUTTONS ---
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            // REMOVE FROM WISHLIST
                            IconButton(
                              onPressed: () {
                                wishlist.removeAt(index);

                                // Rebuild page without closing it
                                Navigator.pushReplacement(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) => const WishlistPage()),
                                );
                              },
                              icon: const Icon(
                                Icons.favorite,
                                color: Colors.red,
                              ),
                            ),

                            // ADD TO CART
                            IconButton(
                              onPressed: () {
                                cart.add(item);           // add to cart
                                wishlist.removeAt(index); // remove from wishlist

                                // Refresh page without leaving
                                Navigator.pushReplacement(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) => const WishlistPage()),
                                );
                              },
                              icon: const Icon(
                                Icons.shopping_cart,
                                color: Color(0xFF6B3B2A),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
    );
  }
}
