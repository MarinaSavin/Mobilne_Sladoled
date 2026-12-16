import 'package:flutter/material.dart';
import 'package:mobilnesladoled/widgets/products/product_rating.dart';
import 'package:mobilnesladoled/providers/viewed_recently_provider.dart';
import 'package:mobilnesladoled/widgets/products/heart_btn.dart';
import 'package:provider/provider.dart';
import 'package:mobilnesladoled/consts/app_colors.dart';
import 'package:mobilnesladoled/models/product_model.dart';
import 'package:mobilnesladoled/widgets/subtitle_text.dart';
import 'package:mobilnesladoled/screens/inner_screen/product_details.dart';

class LatestArrivalProductsWidget extends StatelessWidget {
  const LatestArrivalProductsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    final productModel = Provider.of<ProductModel>(context);
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: GestureDetector(
        onTap: () {
          Provider.of<ViewedProdProvider>(
            context,
            listen: false,
          ).addOrRemoveFromViewedProd(productId: productModel.productId);
          Navigator.pushNamed(
            context,
            ProductDetailsScreen.routName,
            arguments: productModel.productId,
          );
        },
        child: SizedBox(
          width: (size.width * 0.60).clamp(190.0, 240.0),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Flexible(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12.0),
                  child: Image.asset(
                    productModel.productImage,
                    fit: BoxFit.cover,
                    height: 100,
                    width: 100,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Flexible(
                child: Column(
                  children: [
                    Text(
                      productModel.productTitle,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    ProductRating(productId: productModel.productId),
                    HeartButtonWidget(productId: productModel.productId),
                    FittedBox(
                      child: SubtitleTextWidget(
                        label: "${productModel.productPrice} RSD",
                        fontWeight: FontWeight.w600,
                        color: AppColors.lightPrimary,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
