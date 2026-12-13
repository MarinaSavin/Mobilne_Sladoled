import 'package:flutter/material.dart';
import 'package:mobilnesladoled/models/cart_model.dart';

class CartProvider with ChangeNotifier {
  final Map<String, CartModel> _cartItems = {};
  Map<String, CartModel> get getCartitems => _cartItems;

  bool isLoggedIn = false;

  void addProductToCart(CartModel item) {
    if (!isLoggedIn) return;
    _cartItems[item.cartId] = item;
    notifyListeners();
  }

  int getTotal() {
    int total = 0;
    for (final item in _cartItems.values) {
      total += item.totalPrice;
    }
    return total;
  }

  int getQty() {
    int total = 0;
    for (final item in _cartItems.values) {
      total += item.quantity;
    }
    return total;
  }

  void updateQty({required String cartId, required int qty}) {
    final item = _cartItems[cartId];
    if (item == null || qty < 1) return;
    item.quantity = qty;
    notifyListeners();
  }

  void clearLocalCart() {
    _cartItems.clear();
    notifyListeners();
  }

  void removeOneItem({required String cartId}) {
    _cartItems.remove(cartId);
    notifyListeners();
  }
}
