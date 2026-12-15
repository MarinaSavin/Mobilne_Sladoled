import 'package:flutter/material.dart';

class ProductModel with ChangeNotifier {
  final String productId, productTitle, productDescription, productImage;
  final int productPrice;
  String productCategory;
  bool isAvailable;
  final List<String> allergens;
  final DateTime? createdAt;

  ProductModel({
    required this.productId,
    required this.productTitle,
    required this.productPrice,
    required this.productCategory,
    required this.productDescription,
    required this.productImage,
    this.isAvailable = true,
    this.allergens = const [],
    this.createdAt,
  });
}
