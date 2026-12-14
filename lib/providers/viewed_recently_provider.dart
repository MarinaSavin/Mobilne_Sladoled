import 'package:flutter/material.dart';
import 'package:mobilnesladoled/models/viewed_products.dart';

class ViewedProdProvider with ChangeNotifier {
  final Map<String, ViewedProdModel> _viewedProdItems = {};
  Map<String, ViewedProdModel> get getViewedProds {
    return _viewedProdItems;
  }

  void addOrRemoveFromViewedProd({required String productId}) {
    _viewedProdItems.remove(productId);
    _viewedProdItems[productId] = ViewedProdModel(
      viewedProdId: "view-$productId",
      productId: productId,
    );
    notifyListeners();
  }

  void clearViewedProds() {
    _viewedProdItems.clear();
    notifyListeners();
  }
}
