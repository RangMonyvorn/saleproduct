import 'package:flutter/material.dart';

class CartItem {
  final String name;
  final String imageUrl;
  final double price;
  int quantity;

  CartItem({
    required this.name,
    required this.imageUrl,
    required this.price,
    this.quantity = 1,
  });
}



class CartProvider extends ChangeNotifier {
  List<CartItem> items = [];

  List<CartItem> lastOrder = [];
  double lastOrderTotal = 0;

  void addToCart(CartItem item) {
    // check if exists
    final index = items.indexWhere((e) => e.name == item.name);
    if (index >= 0) {
      items[index].quantity++;
    } else {
      items.add(item);
    }
    notifyListeners();
  }

  void decreaseQuantity(CartItem item) {
    if (item.quantity > 1) {
      item.quantity--;
    } else {
      items.remove(item);
    }
    notifyListeners();
  }

  void increaseQuantity(CartItem item) {
    item.quantity++;
    notifyListeners();
  }

  double get totalPrice {
    double total = 0;
    for (var item in items) {
      total += item.price * item.quantity;
    }
    return total;
  }

  int get totalItemsCount {
    int total = 0;
    for (var item in items) {
      total += item.quantity;
    }
    return total;
  }

  /// ✅ Checkout: save items and clear cart
  void checkout() {
    lastOrder = List.from(items); // copy current cart
    lastOrderTotal = totalPrice;
    items.clear();
    notifyListeners();
  }

}
