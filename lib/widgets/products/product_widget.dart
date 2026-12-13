import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:mobilnesladoled/consts/app_colors.dart';
import 'package:mobilnesladoled/providers/products_provider.dart';
import 'package:mobilnesladoled/widgets/subtitle_text.dart';
import 'package:mobilnesladoled/widgets/title_text.dart';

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
    Size size = MediaQuery.of(context).size;
    return getCurrProduct == null
        ? const SizedBox.shrink()
        : Padding(
            padding: const EdgeInsets.all(0.0),
            child: GestureDetector(
              onTap: () {
                showModalBottomSheet(
                  context: context,
                  showDragHandle: true,
                  builder: (context) {
                    return SafeArea(
                      child: ListTile(
                        title: TitlesTextWidget(
                          label: getCurrProduct.productTitle,
                        ),
                        subtitle: Text(getCurrProduct.productDescription),
                        trailing: Text("${getCurrProduct.productPrice} RSD"),
                      ),
                    );
                  },
                );
              },
              child: Column(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12.0),
                    child: Image.asset(
                      getCurrProduct.productImage,
                      fit: BoxFit.cover,
                      height: size.height * 0.22,
                      width: double.infinity,
                    ),
                  ),
                  const SizedBox(height: 12.0),
                  Padding(
                    padding: const EdgeInsets.all(2.0),
                    child: Row(
                      children: [
                        Flexible(
                          flex: 5,
                          child: TitlesTextWidget(
                            label: getCurrProduct.productTitle,
                            fontSize: 18,
                            maxLines: 2,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 6.0),
                  Padding(
                    padding: const EdgeInsets.all(2.0),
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
