import 'package:mobilnesladoled/models/cart_model.dart';
import 'package:mobilnesladoled/models/wishlist_model.dart';
import 'package:flutter/material.dart';

class UserModel with ChangeNotifier {
  final String userId, userImage;
  String userName, userEmail;
  final DateTime createdAt;
  final List<CartModel> userCart;
  final List<WishlistModel> userWish;
  final bool isAdmin;
  bool isActive;
  UserModel({
    required this.userId,
    required this.userName,
    required this.userImage,
    required this.userEmail,
    required this.createdAt,
    required this.userCart,
    required this.userWish,
    this.isAdmin = false,
    this.isActive = true,
  });
}
