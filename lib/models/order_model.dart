import 'package:flutter/material.dart';
import 'package:mobilnesladoled/models/cart_model.dart';

class OrdersModel with ChangeNotifier {
  final String orderId, userId, userName;
  String status;
  final List<CartModel> items;
  final DateTime orderDate, pickupTime;

  OrdersModel({
    required this.orderId,
    required this.userId,
    required this.userName,
    required this.items,
    required this.orderDate,
    required this.pickupTime,
    this.status = "Primljeno",
  });

  int get totalPrice {
    int total = 0;
    for (final item in items) {
      total += item.totalPrice;
    }
    return total;
  }
}
