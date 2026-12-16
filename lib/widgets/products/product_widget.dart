import 'package:mobilnesladoled/widgets/title_text.dart';
import 'package:mobilnesladoled/widgets/products/product_rating.dart';
import 'package:flutter/material.dart';
import 'package:mobilnesladoled/providers/viewed_recently_provider.dart';
import 'package:mobilnesladoled/widgets/products/heart_btn.dart';
import 'package:provider/provider.dart';
import 'package:mobilnesladoled/consts/app_colors.dart';
import 'package:mobilnesladoled/providers/products_provider.dart';
import 'package:mobilnesladoled/widgets/subtitle_text.dart';
import 'package:mobilnesladoled/screens/inner_screen/product_details.dart';

class ProductWidget extends StatefulWidget {
  const ProductWidget({super.key, required this.productId});

  final String productId;
  @override
  State<ProductWidget> createState() => _ProductWidgetState();
}

class _ProductWidgetState extends State<ProductWidget> {
  @override
  Widget build(BuildContext context) {
    final productsProvider = Provider.of<ProductsProvider>(context);
    final getCurrProduct = productsProvider.findByProductId(widget.productId);
    return getCurrProduct == null
        ? const SizedBox.shrink()
        : Card(
            margin: EdgeInsets.zero,
            color: Colors.white,
            surfaceTintColor: Colors.transparent,
            shadowColor: AppColors.chocolate.withAlpha(65),
            elevation: 4,
            clipBehavior: Clip.antiAlias,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(22),
            ),
            child: GestureDetector(
              onTap: () {
                Provider.of<ViewedProdProvider>(
                  context,
                  listen: false,
                ).addOrRemoveFromViewedProd(productId: widget.productId);
                Navigator.pushNamed(
                  context,
                  ProductDetailsScreen.routName,
                  arguments: widget.productId,
                );
              },
              child: Column(
                children: [
                  Stack(
                    children: [
                      AspectRatio(
                        aspectRatio: 1.15,
                        child: Image.asset(
                          getCurrProduct.productImage,
                          fit: BoxFit.cover,
                        ),
                      ),
                      if (productsProvider.getProducts
                          .take(3)
                          .contains(getCurrProduct))
                        Positioned(
                          left: 8,
                          top: 12,
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.lightPrimary,
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: const Text(
                              "NOVO",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 11,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      Positioned(
                        right: 6,
                        top: 6,
                        child: HeartButtonWidget(
                          productId: widget.productId,
                          bkgColor: Colors.white,
                        ),
                      ),
                    ],
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(12, 10, 12, 0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        TitlesTextWidget(
                          label: getCurrProduct.productTitle,
                          fontSize: 18,
                          maxLines: 1,
                        ),
                        const SizedBox(height: 4),
                        Align(
                          alignment: Alignment.centerLeft,
                          child: ProductRating(productId: widget.productId),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 6.0),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Flexible(
                          flex: 1,
                          child: SubtitleTextWidget(
                            label: "${getCurrProduct.productPrice} RSD",
                            fontWeight: FontWeight.w600,
                            color: AppColors.lightPrimary,
                          ),
                        ),
                        Tooltip(
                          message: getCurrProduct.isAvailable
                              ? "Dostupno"
                              : "Nedostupno",
                          child: Icon(
                            getCurrProduct.isAvailable
                                ? Icons.check_circle_outline
                                : Icons.cancel_outlined,
                            color: getCurrProduct.isAvailable
                                ? Colors.teal
                                : AppColors.lightPrimary,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12.0),
                ],
              ),
            ),
          );
  }
}
