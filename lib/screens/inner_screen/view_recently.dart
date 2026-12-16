import 'package:mobilnesladoled/widgets/shop_app_bar.dart';
import 'package:dynamic_height_grid_view/dynamic_height_grid_view.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:mobilnesladoled/providers/viewed_recently_provider.dart';
import 'package:mobilnesladoled/screens/search_screen.dart';
import 'package:mobilnesladoled/widgets/empty_bag.dart';
import 'package:mobilnesladoled/widgets/products/product_widget.dart';
import 'package:mobilnesladoled/widgets/title_text.dart';

class ViewedRecentlyScreen extends StatelessWidget {
  static const routName = "/ViewedRecentlyScreen";
  const ViewedRecentlyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final viewedProdProvider = Provider.of<ViewedProdProvider>(context);
    final items = viewedProdProvider.getViewedProds.values
        .toList()
        .reversed
        .toList();
    return Scaffold(
      appBar: shopAppBar(
        context,
        title: TitlesTextWidget(
          label: "Nedavno pregledani (${items.length})",
          fontSize: 18,
        ),
        actions: [
          if (items.isNotEmpty)
            IconButton(
              tooltip: "Obriši listu",
              onPressed: () {
                showDialog<void>(
                  context: context,
                  builder: (context) {
                    return AlertDialog(
                      title: const Text("Obriši istoriju pregleda?"),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.pop(context),
                          child: const Text("Otkaži"),
                        ),
                        TextButton(
                          onPressed: () {
                            viewedProdProvider.clearViewedProds();
                            Navigator.pop(context);
                          },
                          child: const Text("Obriši"),
                        ),
                      ],
                    );
                  },
                );
              },
              icon: const Icon(Icons.delete_forever_rounded),
            ),
        ],
      ),
      body: items.isEmpty
          ? EmptyBagWidget(
              title: "Nema pregleda",
              subtitle: "Otvori detalje nekog ukusa.",
              buttonText: "Pogledaj ponudu",
              onPressed: () {
                Navigator.pushNamed(context, SearchScreen.routName);
              },
            )
          : DynamicHeightGridView(
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              builder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.all(8),
                  child: ProductWidget(productId: items[index].productId),
                );
              },
              itemCount: items.length,
              crossAxisCount: 2,
            ),
    );
  }
}
