import 'package:cakecorner/cartcontroller.dart';
import 'package:flutter/material.dart';

class ProductDetailsPage extends StatefulWidget {
  final Map<String, String> product;

  const ProductDetailsPage({super.key, required this.product});

  @override
  State<ProductDetailsPage> createState() => _ProductDetailsPageState();
}

class _ProductDetailsPageState extends State<ProductDetailsPage> {
  @override
  Widget build(BuildContext context) {
    final product = widget.product;

    return Scaffold(
      backgroundColor: const Color(0xFFFBE8D3),
      appBar: AppBar(
        //automaticallyImplyLeading: false,
        backgroundColor: const Color(0xFF6B3B2A),
        centerTitle: true,
        elevation: 0,
        title: Text(
          product["title"]!,
        ),
        titleTextStyle: const TextStyle(
          color: Color(0xFFFBE8D3),
          fontSize: 22,
          fontWeight: FontWeight.bold,
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // PRODUCT IMAGE
            Center(
              child: Container(
                height: 250,
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  color: const Color(0xFFFFF8F0),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: Image.asset(
                    product["image"]!,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),

            // TITLE + HEART ICON
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  product["title"]!,
                  style: const TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF6B3B2A),
                  ),
                ),

                // ❤️ Wishlist button
                IconButton(
                  icon: Icon(
                    cartController.wishlist.contains(product["title"])
                        ? Icons.favorite
                        : Icons.favorite_border,
                    color: const Color(0xFF6B3B2A),
                    size: 30,
                  ),
                  onPressed: () {
                    setState(() {
                      cartController.toggleWishlist(product["title"]!);
                    });
                  },
                ),
              ],
            ),

            Text(
              "₹ ${product["price"]}",
              style: const TextStyle(
                fontSize: 22,
                color: Colors.black87,
                fontWeight: FontWeight.w500,
              ),
            ),

            const SizedBox(height: 20),

            // DESCRIPTION
            const Text(
              "Product Description",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Color(0xFF6B3B2A),
              ),
            ),

            const SizedBox(height: 10),

            const Text(
              "A delicious bakery product made with premium quality ingredients. "
              "Freshly baked and perfect for celebrations or personal treats!",
              style: TextStyle(fontSize: 16, color: Colors.black87),
            ),

            const SizedBox(height: 30),

            // ⭐ ADD TO CART BUTTON (only one button, no + or -)
            Center(
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF6B3B2A),
                  padding: const EdgeInsets.symmetric(
                      horizontal: 50, vertical: 15),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
                onPressed: () {
                  cartController.addToCart(product);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text("Added to Cart"),
                      duration: Duration(seconds: 1),
                    ),
                  );
                },
                child: const Text(
                  "Add to Cart",
                  style: TextStyle(color: Colors.white, fontSize: 18),
                ),
              ),
            ),

          ],
        ),
      ),
    );
  }
}
