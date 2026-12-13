import 'package:mobilnesladoled/models/categories_model.dart';
import 'package:mobilnesladoled/services/assets_manager.dart';

class AppConstants {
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
