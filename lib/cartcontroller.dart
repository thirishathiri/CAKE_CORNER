import 'package:flutter/material.dart';

class CartController extends ChangeNotifier {
  List<Map<String, dynamic>> cartItems = [];
  List<String> wishlist = [];

  // ADD or INCREASE QUANTITY
  void addToCart(Map<String, String> product) {
    int index = cartItems.indexWhere((item) => item["title"] == product["title"]);

    if (index == -1) {
      cartItems.add({
        "title": product["title"],
        "image": product["image"],
        "price": product["price"],
        "qty": 1
      });
    } else {
      cartItems[index]["qty"] += 1;
    }

    notifyListeners();
  }

  // DECREASE QUANTITY
  void decreaseQty(int index) {
    if (cartItems[index]["qty"] > 1) {
      cartItems[index]["qty"] -= 1;
    } else {
      cartItems.removeAt(index);
    }
    notifyListeners();
  }

  // REMOVE ITEM
  void removeItem(int index) {
    cartItems.removeAt(index);
    notifyListeners();
  }

  // WISHLIST TOGGLE
  void toggleWishlist(String title) {
    if (wishlist.contains(title)) {
      wishlist.remove(title);
    } else {
      wishlist.add(title);
    }
    notifyListeners();
  }
}

CartController cartController = CartController(); // GLOBAL
