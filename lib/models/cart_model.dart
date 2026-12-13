import 'package:flutter/material.dart';
import 'package:mobilnesladoled/models/addon_model.dart';

class CartModel with ChangeNotifier {
  final String cartId, productId, portionSize;
  final String packaging;
  int quantity;
  final int portionPrice;
  final List<String> flavors;
  final List<AddonModel> addons;

  CartModel({
    required this.cartId,
    required this.productId,
    required this.quantity,
    required this.portionSize,
    required this.packaging,
    required this.portionPrice,
    required this.flavors,
    this.addons = const [],
  });

  int get unitPrice {
    int price = portionPrice;
    for (final addon in addons) {
      price += addon.price;
    }
    return price;
  }

  int get totalPrice => unitPrice * quantity;
}
