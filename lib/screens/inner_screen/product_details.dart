import 'package:mobilnesladoled/widgets/shop_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:mobilnesladoled/widgets/products/product_rating.dart';
import 'package:mobilnesladoled/providers/user_provider.dart';
import 'package:mobilnesladoled/widgets/products/heart_btn.dart';
import 'package:mobilnesladoled/providers/viewed_recently_provider.dart';
import 'package:provider/provider.dart';
import 'package:mobilnesladoled/consts/app_colors.dart';

import 'package:mobilnesladoled/models/addon_model.dart';
import 'package:mobilnesladoled/models/cart_model.dart';
import 'package:mobilnesladoled/providers/cart_provider.dart';
import 'package:mobilnesladoled/screens/auth/login.dart';
import 'package:mobilnesladoled/models/product_model.dart';
import 'package:mobilnesladoled/providers/products_provider.dart';
import 'package:mobilnesladoled/widgets/subtitle_text.dart';
import 'package:mobilnesladoled/widgets/title_text.dart';

class ProductDetailsScreen extends StatefulWidget {
  static const routName = "/ProductDetailsScreen";
  const ProductDetailsScreen({super.key});

  @override
  State<ProductDetailsScreen> createState() => _ProductDetailsScreenState();
}

class _ProductDetailsScreenState extends State<ProductDetailsScreen> {
  String packaging = "Čašica";
  final List<ProductModel> extraScoops = [];
  final List<AddonModel> selectedAddons = [];
  CartModel? editedItem;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final arguments = ModalRoute.of(context)!.settings.arguments;
    if (arguments is CartModel && editedItem == null) {
      editedItem = arguments;
      packaging = arguments.packaging;
      selectedAddons.addAll(arguments.addons);
      final products = Provider.of<ProductsProvider>(
        context,
        listen: false,
      ).getProducts;
      for (final name in arguments.flavors.skip(1)) {
        extraScoops.add(
          products.firstWhere((product) => product.productTitle == name),
        );
      }
    }
  }

  void changePortion(int numberOfScoops, ProductModel product) {
    setState(() {
      while (extraScoops.length + 1 < numberOfScoops) {
        extraScoops.add(product);
      }
      while (extraScoops.length + 1 > numberOfScoops) {
        extraScoops.removeLast();
      }
    });
  }

  CartModel createCartItem(ProductModel product) {
    int portionPrice = product.productPrice;
    final flavors = [product.productTitle];
    for (final scoop in extraScoops) {
      portionPrice += scoop.productPrice;
      flavors.add(scoop.productTitle);
    }
    return CartModel(
      cartId:
          editedItem?.cartId ??
          DateTime.now().microsecondsSinceEpoch.toString(),
      productId: product.productId,
      packaging: packaging,
      portionSize: flavors.length == 1 ? "1 kugla" : "${flavors.length} kugle",
      portionPrice: portionPrice,
      quantity: editedItem?.quantity ?? 1,
      flavors: flavors,
      addons: List.of(selectedAddons),
    );
  }

  Widget optionCard(String title, List<Widget> children) {
    return Card(
      elevation: 0,
      color: Colors.white,
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(22),
        side: const BorderSide(color: AppColors.lightCardColor),
      ),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TitlesTextWidget(label: title, fontSize: 18),
            const SizedBox(height: 8),
            ...children,
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    final productsProvider = Provider.of<ProductsProvider>(context);
    final cartProvider = Provider.of<CartProvider>(context);
    final user = Provider.of<UserProvider>(context).getUserModel;
    final productId =
        editedItem?.productId ??
        ModalRoute.of(context)!.settings.arguments as String;
    final getCurrProduct = productsProvider.findByProductId(productId);

    if (getCurrProduct == null) {
      return Scaffold(
        appBar: shopAppBar(context, title: Text(productsProvider.shopName)),
        body: const Center(child: Text("Proizvod nije pronađen")),
      );
    }

    final cartItem = createCartItem(getCurrProduct);
    return Scaffold(
      appBar: shopAppBar(
        context,
        title: Text(productsProvider.shopName),
        actions: [
          HeartButtonWidget(productId: getCurrProduct.productId, size: 26),
        ],
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 540),
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: Image.asset(
                    getCurrProduct.productImage,
                    height: size.height * 0.38,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Flexible(
                      child: TitlesTextWidget(
                        label: getCurrProduct.productTitle,
                      ),
                    ),
                    SubtitleTextWidget(
                      label: "${getCurrProduct.productPrice} RSD / kugla",
                      fontWeight: FontWeight.w700,
                      color: AppColors.lightPrimary,
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                SubtitleTextWidget(
                  label: getCurrProduct.productCategory,
                  fontSize: 15,
                ),
                const SizedBox(height: 8),
                ProductRating(productId: productId, showDetails: true),
                const SizedBox(height: 8),
                SubtitleTextWidget(label: getCurrProduct.productDescription),
                if (getCurrProduct.allergens.isNotEmpty)
                  Text("Alergeni: ${getCurrProduct.allergens.join(', ')}"),
                const SizedBox(height: 20),
                if (!getCurrProduct.isAvailable)
                  const TitlesTextWidget(label: "Trenutno nedostupno")
                else ...[
                  optionCard("Pakovanje", [
                    Wrap(
                      spacing: 8,
                      children: [
                        for (final option in ["Čašica", "Kornet"])
                          ChoiceChip(
                            label: Text(option),
                            selected: packaging == option,
                            onSelected: (value) {
                              setState(() {
                                packaging = option;
                              });
                            },
                          ),
                      ],
                    ),
                  ]),
                  optionCard("Veličina porcije", [
                    Wrap(
                      spacing: 8,
                      children: [
                        for (int number = 1; number <= 3; number++)
                          ChoiceChip(
                            label: Text(
                              number == 1 ? "1 kugla" : "$number kugle",
                            ),
                            selected: extraScoops.length + 1 == number,
                            onSelected: (value) {
                              changePortion(number, getCurrProduct);
                            },
                          ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    SubtitleTextWidget(
                      label: "1. kugla – ${getCurrProduct.productTitle}",
                    ),
                    for (int index = 0; index < extraScoops.length; index++)
                      DropdownButton<ProductModel>(
                        isExpanded: true,
                        value: extraScoops[index],
                        items: [
                          for (final product in productsProvider.getProducts)
                            if (product.isAvailable)
                              DropdownMenuItem(
                                value: product,
                                child: Text(
                                  "${index + 2}. kugla – ${product.productTitle} (${product.productPrice} RSD)",
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                        ],
                        onChanged: (product) {
                          if (product != null) {
                            setState(() {
                              extraScoops[index] = product;
                            });
                          }
                        },
                      ),
                  ]),
                  if (productsProvider.addons.any((addon) => addon.isAvailable))
                    optionCard("Prelivi i dodaci", [
                      for (final addon in productsProvider.addons)
                        if (addon.isAvailable)
                          CheckboxListTile(
                            contentPadding: EdgeInsets.zero,
                            title: Text(addon.name),
                            subtitle: Text("+ ${addon.price} RSD"),
                            value: selectedAddons.contains(addon),
                            onChanged: (value) {
                              setState(() {
                                if (value == true) {
                                  selectedAddons.add(addon);
                                } else {
                                  selectedAddons.remove(addon);
                                }
                              });
                            },
                          ),
                    ]),
                ],
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: getCurrProduct.isAvailable
          ? SafeArea(
              child: Container(
                padding: const EdgeInsets.all(16),
                color: AppColors.lightCardColor,
                child: Wrap(
                  alignment: WrapAlignment.spaceBetween,
                  spacing: 10,
                  runSpacing: 8,
                  children: [
                    SubtitleTextWidget(
                      label: "${cartItem.quantity} × $packaging",
                    ),
                    TitlesTextWidget(
                      fontSize: 18,
                      label: "Ukupno: ${cartItem.totalPrice} RSD",
                    ),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () {
                          if (user == null) {
                            Provider.of<ViewedProdProvider>(
                              context,
                              listen: false,
                            ).clearViewedProds();
                            Navigator.pushNamedAndRemoveUntil(
                              context,
                              LoginScreen.routeName,
                              (route) => false,
                            );
                            return;
                          }
                          cartProvider.addProductToCart(cartItem);
                          Navigator.pop(context);
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                editedItem == null
                                    ? "Dodato u korpu"
                                    : "Izmene su sačuvane",
                              ),
                              duration: const Duration(seconds: 1),
                            ),
                          );
                        },
                        child: Text(
                          user == null
                              ? "Prijavi se za kupovinu"
                              : editedItem == null
                              ? "Dodaj u korpu"
                              : "Sačuvaj izmene",
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            )
          : null,
    );
  }
}
