import 'dart:typed_data';

import 'package:flutter/material.dart';

class ProductModel with ChangeNotifier {
  final String productId, productTitle, productDescription, productImage;
  final int productPrice;
  final Uint8List? imageBytes;
  ImageProvider get photo =>
      imageBytes == null ? AssetImage(productImage) : MemoryImage(imageBytes!);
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
    this.imageBytes,
    this.isAvailable = true,
    this.allergens = const [],
    this.createdAt,
  });
}
