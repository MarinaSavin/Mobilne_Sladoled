import 'package:mobilnesladoled/widgets/shop_app_bar.dart';
import 'package:dynamic_height_grid_view/dynamic_height_grid_view.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:mobilnesladoled/consts/app_colors.dart';
import 'package:mobilnesladoled/models/product_model.dart';
import 'package:mobilnesladoled/providers/products_provider.dart';
import 'package:mobilnesladoled/widgets/products/product_widget.dart';
import 'package:mobilnesladoled/widgets/title_text.dart';

class SearchScreen extends StatefulWidget {
  static const routName = "/SearchScreen";
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  late TextEditingController searchTextController;
  @override
  void initState() {
    searchTextController = TextEditingController();
    super.initState();
  }

  @override
  void dispose() {
    searchTextController.dispose();
    super.dispose();
  }

  List<ProductModel> productListSearch = [];
  @override
  Widget build(BuildContext context) {
    final productsProvider = Provider.of<ProductsProvider>(
      context,
      listen: false,
    );
    final arguments = ModalRoute.of(context)?.settings.arguments;
    String? passedCategory = arguments is String ? arguments : null;
    List<ProductModel> productList = passedCategory == null
        ? productsProvider.getProducts
        : productsProvider.findByCategory(categoryName: passedCategory);
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
      },
      child: Scaffold(
        appBar: shopAppBar(context, title: Text(passedCategory ?? "Pretraga")),
        body: productList.isEmpty
            ? const Center(
                child: TitlesTextWidget(label: "Nema pronađenih ukusa"),
              )
            : Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  children: [
                    const SizedBox(height: 15.0),
                    TextField(
                      controller: searchTextController,
                      decoration: InputDecoration(
                        hintText: "Pretraži ukuse",
                        prefixIcon: const Icon(Icons.search),
                        suffixIcon: GestureDetector(
                          onTap: () {
                            FocusScope.of(context).unfocus();
                            setState(() {
                              searchTextController.clear();
                              productListSearch.clear();
                            });
                          },
                          child: const Icon(
                            Icons.clear,
                            color: AppColors.lightPrimary,
                          ),
                        ),
                      ),
                      onChanged: (value) {
                        setState(() {
                          productListSearch = productsProvider.searchQuery(
                            searchText: searchTextController.text,
                            passedList: productList,
                          );
                        });
                      },
                      onSubmitted: (value) {
                        setState(() {
                          productListSearch = productsProvider.searchQuery(
                            searchText: searchTextController.text,
                            passedList: productList,
                          );
                        });
                      },
                    ),
                    const SizedBox(height: 15.0),
                    if (searchTextController.text.isNotEmpty &&
                        productListSearch.isEmpty) ...[
                      const Center(
                        child: TitlesTextWidget(label: "Nema pronađenih ukusa"),
                      ),
                    ],
                    Expanded(
                      child: DynamicHeightGridView(
                        mainAxisSpacing: 12,
                        crossAxisSpacing: 12,
                        builder: (context, index) {
                          return ProductWidget(
                            productId: searchTextController.text.isNotEmpty
                                ? productListSearch[index].productId
                                : productList[index].productId,
                          );
                        },
                        itemCount: searchTextController.text.isNotEmpty
                            ? productListSearch.length
                            : productList.length,
                        crossAxisCount: 2,
                      ),
                    ),
                  ],
                ),
              ),
      ),
    );
  }
}
