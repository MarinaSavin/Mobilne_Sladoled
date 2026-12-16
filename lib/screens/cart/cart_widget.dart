import 'package:flutter/material.dart';
import 'package:mobilnesladoled/consts/app_colors.dart';
import 'package:provider/provider.dart';
import 'package:mobilnesladoled/models/cart_model.dart';
import 'package:mobilnesladoled/providers/cart_provider.dart';
import 'package:mobilnesladoled/providers/products_provider.dart';
import 'package:mobilnesladoled/screens/cart/quantity_btm_sheet.dart';
import 'package:mobilnesladoled/screens/inner_screen/product_details.dart';
import 'package:mobilnesladoled/widgets/title_text.dart';

class CartWidget extends StatelessWidget {
  const CartWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final cartModel = Provider.of<CartModel>(context);
    final cartProvider = Provider.of<CartProvider>(context);
    final productsProvider = Provider.of<ProductsProvider>(context);
    final getCurrProduct = productsProvider.findByProductId(
      cartModel.productId,
    );
    if (getCurrProduct == null) return const SizedBox.shrink();

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 6, vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
      elevation: 3,
      shadowColor: AppColors.chocolate.withAlpha(65),
      surfaceTintColor: Colors.transparent,
      color: Colors.white,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.asset(
                    getCurrProduct.productImage,
                    width: 64,
                    height: 64,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      TitlesTextWidget(label: cartModel.packaging),
                      Text(cartModel.portionSize),
                    ],
                  ),
                ),
                IconButton(
                  tooltip: "Ukloni stavku",
                  icon: const Icon(Icons.close),
                  onPressed: () {
                    cartProvider.removeOneItem(cartId: cartModel.cartId);
                  },
                ),
              ],
            ),
            const SizedBox(height: 10),
            Text("Ukusi: ${cartModel.flavors.join(', ')}"),
            if (cartModel.addons.isNotEmpty)
              Text(
                "Dodaci: ${cartModel.addons.map((addon) => addon.name).join(', ')}",
              ),
            const Divider(),
            Wrap(
              spacing: 12,
              children: [
                OutlinedButton(
                  onPressed: () {
                    showModalBottomSheet(
                      context: context,
                      builder: (context) {
                        return QuantityBottomSheetWidget(cartModel: cartModel);
                      },
                    );
                  },
                  child: Text("Količina: ${cartModel.quantity}"),
                ),
                TextButton(
                  onPressed: () {
                    Navigator.pushNamed(
                      context,
                      ProductDetailsScreen.routName,
                      arguments: cartModel,
                    );
                  },
                  child: const Text("Izmeni"),
                ),
              ],
            ),
            Text(
              "${cartModel.quantity} × ${cartModel.unitPrice} RSD = ${cartModel.totalPrice} RSD",
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                color: AppColors.lightPrimary,
                fontSize: 16,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
