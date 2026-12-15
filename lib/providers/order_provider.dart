import 'package:flutter/material.dart';
import 'package:mobilnesladoled/models/cart_model.dart';
import 'package:mobilnesladoled/models/order_model.dart';
import 'package:mobilnesladoled/models/user_model.dart';

class OrderProvider with ChangeNotifier {
  static const statuses = [
    "Primljeno",
    "U pripremi",
    "Spremno za preuzimanje",
    "Preuzeto",
  ];

  void updateStatus(OrdersModel order, String status) {
    order.status = status;
    notifyListeners();
  }

  final List<OrdersModel> orders = [];
  List<OrdersModel> get getOrders => orders;

  List<OrdersModel> findByUserId(String userId) {
    return orders.where((order) => order.userId == userId).toList();
  }

  bool placeOrder({
    required UserModel user,
    required List<CartModel> items,
    required DateTime pickupTime,
  }) {
    final now = DateTime.now();
    if (items.isEmpty || !pickupTime.isAfter(now)) return false;
    orders.insert(
      0,
      OrdersModel(
        orderId: (orders.length + 1).toString(),
        userId: user.userId,
        userName: user.userName,
        items: items,
        orderDate: now,
        pickupTime: pickupTime,
      ),
    );
    notifyListeners();
    return true;
  }
}
