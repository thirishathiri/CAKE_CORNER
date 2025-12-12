import 'package:cakecorner/home.dart';
import 'package:flutter/material.dart';

class CartPage extends StatefulWidget {
  const CartPage({super.key});

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFBE8D3),
      appBar:AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: const Color(0xFF6B3B2A),
        title: const Text("Cart"),
        titleTextStyle: const TextStyle(
          color: Color(0xFFFBE8D3),
          fontSize: 25,
          fontWeight: FontWeight.bold,
        ),
        centerTitle: true,
      ),
      body: cart.isEmpty
          ? const Center(
              child: Text(
                "Your cart is empty",
                style: TextStyle(color: Color(0xFF6B3B2A), fontSize: 18),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: cart.length,
              itemBuilder: (context, index) {
                final item = cart[index];
                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  child: ListTile(
                    leading: Image.asset(
                      item["image"] as String,
                      width: 50,
                      fit: BoxFit.cover,
                    ),
                    title: Text(item["title"] as String),
                    subtitle: Text("₹${item["price"] as String}"),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete, color: Colors.red),
                      onPressed: () {
                        setState(() {
                          if (index < cart.length) {
                            cart.removeAt(index);
                          }
                        });
                      },
                    ),
                  ),
                );
              },
            ),
    );
  }
}
