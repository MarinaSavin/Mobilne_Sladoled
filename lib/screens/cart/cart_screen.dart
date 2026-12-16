import 'package:mobilnesladoled/widgets/shop_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:mobilnesladoled/providers/cart_provider.dart';
import 'package:mobilnesladoled/screens/cart/cart_widget.dart';
import 'package:mobilnesladoled/screens/cart/bottom_checkout.dart';
import 'package:mobilnesladoled/screens/search_screen.dart';
import 'package:mobilnesladoled/widgets/empty_bag.dart';
import 'package:mobilnesladoled/widgets/title_text.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  @override
  Widget build(BuildContext context) {
    final cartProvider = Provider.of<CartProvider>(context);
    final items = cartProvider.getCartitems.values.toList();
    if (items.isNotEmpty) {
      return Scaffold(
        appBar: shopAppBar(
          context,
          title: const TitlesTextWidget(label: "Korpa"),
          actions: [
            IconButton(
              tooltip: "Isprazni korpu",
              icon: const Icon(Icons.delete_outline),
              onPressed: () {
                showDialog<void>(
                  context: context,
                  builder: (context) {
                    return AlertDialog(
                      title: const Text("Isprazni korpu?"),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.pop(context),
                          child: const Text("Otkaži"),
                        ),
                        TextButton(
                          onPressed: () {
                            cartProvider.clearLocalCart();
                            Navigator.pop(context);
                          },
                          child: const Text("Isprazni"),
                        ),
                      ],
                    );
                  },
                );
              },
            ),
          ],
        ),
        body: ListView.builder(
          padding: const EdgeInsets.all(8),
          itemCount: items.length,
          itemBuilder: (context, index) {
            return ChangeNotifierProvider.value(
              value: items[index],
              child: const CartWidget(),
            );
          },
        ),
        bottomNavigationBar: const CartBottomSheetWidget(),
      );
    }
    return Scaffold(
      appBar: shopAppBar(
        context,
        title: const TitlesTextWidget(label: "Korpa"),
      ),
      body: EmptyBagWidget(
        title: "Korpa je prazna",
        subtitle: "Izaberi omiljene ukuse sladoleda.",
        buttonText: "Pogledaj ponudu",
        onPressed: () {
          Navigator.pushNamed(context, SearchScreen.routName);
        },
      ),
    );
  }
}
