import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:mobilnesladoled/providers/products_provider.dart';
import 'package:mobilnesladoled/widgets/products/latest_arrival.dart';
import 'package:mobilnesladoled/widgets/title_text.dart';

class SearchScreen extends StatefulWidget {
  static const routName = "/SearchScreen";
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  @override
  Widget build(BuildContext context) {
    final arguments = ModalRoute.of(context)?.settings.arguments;
    final provider = Provider.of<ProductsProvider>(context);
    final products = arguments is String
        ? provider.findByCategory(arguments)
        : provider.getProducts;
    return Scaffold(
      appBar: AppBar(
        title: TitlesTextWidget(
          label: arguments is String ? arguments : "Pretraga",
        ),
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(12),
        gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
          maxCrossAxisExtent: 360,
          mainAxisExtent: 116,
        ),
        itemCount: products.length,
        itemBuilder: (context, index) {
          return ChangeNotifierProvider.value(
            value: products[index],
            child: const LatestArrivalProductsWidget(),
          );
        },
      ),
    );
  }
}
