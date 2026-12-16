import 'package:flutter/material.dart';
import 'package:mobilnesladoled/consts/app_constants.dart';
import 'package:mobilnesladoled/models/categories_model.dart';
import 'package:mobilnesladoled/models/addon_model.dart';
import 'package:mobilnesladoled/models/product_model.dart';
import 'package:mobilnesladoled/services/assets_manager.dart';

class ProductsProvider with ChangeNotifier {
  final categories = List.of(AppConstants.categoriesList);
  final addons = List.of(AppConstants.addonsList);
  final Map<String, Map<String, int>> _ratings = {};

  Map<String, int> ratingsFor(String productId) {
    return _ratings[productId] ?? {};
  }

  void rateProduct(String productId, String userId, int stars) {
    if (stars < 1 || stars > 5) return;
    final ratings = _ratings.putIfAbsent(productId, () => {});
    ratings[userId] = stars;
    notifyListeners();
  }
  String shopName = "Ice Shop";
  String shopInfo = "Preuzimanje u lokalu";

  void updateShop(String name, String info) {
    shopName = name;
    shopInfo = info;
    notifyListeners();
  }

  void saveProduct(ProductModel product) {
    final index = _products.indexWhere(
      (item) => item.productId == product.productId,
    );
    if (index == -1) {
      _products.insert(0, product);
    } else {
      _products[index] = product;
    }
    notifyListeners();
  }

  void removeProduct(ProductModel product) {
    _products.remove(product);
    _ratings.remove(product.productId);
    notifyListeners();
  }

  void changeAvailability(ProductModel product, bool available) {
    product.isAvailable = available;
    notifyListeners();
  }

  void saveCategory(CategoriesModel category) {
    final index = categories.indexWhere((item) => item.id == category.id);
    if (index == -1) {
      categories.add(category);
    } else {
      final oldName = categories[index].name;
      for (final product in _products) {
        if (product.productCategory == oldName) {
          product.productCategory = category.name;
        }
      }
      categories[index] = category;
    }
    notifyListeners();
  }

  void removeCategory(CategoriesModel category) {
    categories.remove(category);
    notifyListeners();
  }

  void updateAddon(AddonModel addon, bool available) {
    final index = addons.indexOf(addon);
    addons[index] = AddonModel(
      id: addon.id,
      name: addon.name,
      price: addon.price,
      isAvailable: available,
    );
    notifyListeners();
  }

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

  ProductModel? findByProductId(String productId) {
    if (_products.where((element) => element.productId == productId).isEmpty) {
      return null;
    }
    return _products.firstWhere((element) => element.productId == productId);
  }

  List<ProductModel> findByCategory({required String categoryName}) {
    List<ProductModel> categoryList = _products
        .where((element) => element.productCategory == categoryName)
        .toList();
    return categoryList;
  }

  List<ProductModel> searchQuery({
    required String searchText,
    required List<ProductModel> passedList,
  }) {
    List<ProductModel> searchList = passedList
        .where(
          (element) => element.productTitle.toLowerCase().contains(
            searchText.trim().toLowerCase(),
          ),
        )
        .toList();
    return searchList;
  }
}
