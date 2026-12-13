import 'package:flutter/material.dart';
import 'package:mobilnesladoled/models/product_model.dart';
import 'package:mobilnesladoled/services/assets_manager.dart';

class ProductsProvider with ChangeNotifier {
  final List<ProductModel> _products = [
    ProductModel(
      productId: "blueberry",
      productTitle: "Borovnica",
      productCategory: "Voćni",
      productPrice: 260,
      productDescription: "Kremasti sladoled sa šumskim borovnicama.",
      productImage: AssetsManager.blueberry,
    ),
    ProductModel(
      productId: "hazelnut",
      productTitle: "Lešnik",
      productCategory: "Orašasti",
      productPrice: 280,
      productDescription: "Sladoled sa komadićima pečenog lešnika.",
      productImage: AssetsManager.hazelnut,
    ),
    ProductModel(
      productId: "cookies",
      productTitle: "Čoko keks",
      productCategory: "Čokoladni",
      productPrice: 290,
      productDescription: "Čokoladni sladoled sa hrskavim komadićima keksa.",
      productImage: AssetsManager.cookies,
    ),
    ProductModel(
      productId: "strawberry",
      productTitle: "Jagoda",
      productCategory: "Voćni",
      productPrice: 240,
      productDescription: "Kremasti sladoled sa komadićima jagode.",
      productImage: AssetsManager.strawberry,
    ),
    ProductModel(
      productId: "pistachio",
      productTitle: "Pistać",
      productCategory: "Orašasti",
      productPrice: 300,
      productDescription: "Pečeni pistaći i kremasta mlečna osnova.",
      productImage: AssetsManager.pistachio,
    ),
    ProductModel(
      productId: "chocolate",
      productTitle: "Čokolada",
      productCategory: "Čokoladni",
      productPrice: 260,
      productDescription: "Bogata tamna čokolada sa čokoladnim listićima.",
      productImage: AssetsManager.chocolate,
    ),
    ProductModel(
      productId: "mango",
      productTitle: "Mango",
      productCategory: "Voćni",
      productPrice: 250,
      productDescription: "Osvežavajući sorbet od manga.",
      productImage: AssetsManager.mango,
    ),
  ];
  List<ProductModel> get getProducts => _products;

  List<ProductModel> findByCategory(String category) {
    return _products
        .where((product) => product.productCategory == category)
        .toList();
  }
}
