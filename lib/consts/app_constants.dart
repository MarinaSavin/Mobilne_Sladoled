import 'package:mobilnesladoled/models/addon_model.dart';
import 'package:mobilnesladoled/models/categories_model.dart';
import 'package:mobilnesladoled/services/assets_manager.dart';

class AppConstants {
  static final List<AddonModel> addonsList = [
    AddonModel(id: "1", name: "Čokoladni preliv", price: 50),
    AddonModel(id: "2", name: "Preliv od jagode", price: 50),
    AddonModel(id: "3", name: "Mleveni keks", price: 40),
    AddonModel(id: "4", name: "Šlag", price: 60),
  ];

  static const List<String> bannersImages = [
    AssetsManager.strawberry,
    AssetsManager.mango,
  ];
  static final List<CategoriesModel> categoriesList = [
    CategoriesModel(id: "1", name: "Voćni", image: AssetsManager.strawberry),
    CategoriesModel(id: "2", name: "Orašasti", image: AssetsManager.pistachio),
    CategoriesModel(id: "3", name: "Čokoladni", image: AssetsManager.chocolate),
  ];
}
