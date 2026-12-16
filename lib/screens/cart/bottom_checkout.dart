import 'package:flutter/material.dart';
import 'package:mobilnesladoled/screens/cart/checkout_screen.dart';
import 'package:provider/provider.dart';
import 'package:mobilnesladoled/consts/app_colors.dart';
import 'package:mobilnesladoled/providers/cart_provider.dart';
import 'package:mobilnesladoled/widgets/subtitle_text.dart';
import 'package:mobilnesladoled/widgets/title_text.dart';

class CartBottomSheetWidget extends StatelessWidget {
  const CartBottomSheetWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final cartProvider = Provider.of<CartProvider>(context);
    return Container(
      padding: const EdgeInsets.all(16),
      margin: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.lightCardColor,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Wrap(
        alignment: WrapAlignment.spaceBetween,
        spacing: 10,
        runSpacing: 8,
        children: [
          SubtitleTextWidget(label: "Porcija: ${cartProvider.getQty()}"),
          TitlesTextWidget(
            label: "Ukupno: ${cartProvider.getTotal()} RSD",
            color: AppColors.lightPrimary,
            fontSize: 23,
          ),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                Navigator.pushNamed(context, CheckoutScreen.routeName);
              },
              child: const Text("Pregled porudžbine"),
            ),
          ),
        ],
      ),
    );
  }
}
