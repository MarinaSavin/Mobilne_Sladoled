import 'package:flutter/material.dart';
import 'package:mobilnesladoled/services/assets_manager.dart';
import 'package:card_swiper/card_swiper.dart';
import 'package:provider/provider.dart';
import 'package:mobilnesladoled/consts/app_colors.dart';
import 'package:mobilnesladoled/providers/products_provider.dart';
import 'package:mobilnesladoled/screens/search_screen.dart';
import 'package:mobilnesladoled/widgets/products/ctg_rounded_widget.dart';
import 'package:mobilnesladoled/widgets/products/latest_arrival.dart';
import 'package:mobilnesladoled/widgets/title_text.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final productProvider = Provider.of<ProductsProvider>(context);
    final banners = productProvider.getProducts
        .where(
          (product) =>
              product.isAvailable &&
              (product.productId == "strawberry" ||
                  product.productId == "mango"),
        )
        .toList();
    return Scaffold(
      appBar: AppBar(
        leading: Padding(
          padding: const EdgeInsets.all(4),
          child: ClipOval(child: Image.asset(AssetsManager.logo)),
        ),
        title: TitlesTextWidget(label: productProvider.shopName),
        actions: [
          IconButton(
            tooltip: "Pretraga",
            onPressed: () {
              Navigator.pushNamed(context, SearchScreen.routName);
            },
            icon: const Icon(Icons.search),
          ),
        ],
      ),
      body: Align(
        alignment: Alignment.topCenter,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 760),
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (banners.isNotEmpty)
                  SizedBox(
                    height: 180,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(22),
                      child: Swiper(
                        autoplay: banners.length > 1,
                        loop: banners.length > 1,
                        autoplayDelay: 4500,
                        itemCount: banners.length,
                        pagination: const SwiperPagination(
                          builder: DotSwiperPaginationBuilder(
                            activeColor: AppColors.lightPrimary,
                            color: Colors.white,
                          ),
                        ),
                        onTap: (index) {
                          Navigator.pushNamed(
                            context,
                            SearchScreen.routName,
                            arguments: banners[index].productCategory,
                          );
                        },
                        itemBuilder: (context, index) {
                          return ColoredBox(
                            color: index == 0
                                ? AppColors.lightCardColor
                                : const Color(0xFFFFE49C),
                            child: Row(
                              children: [
                                Expanded(
                                  child: Padding(
                                    padding: const EdgeInsets.all(14),
                                    child: Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          banners[index].productCategory
                                              .toUpperCase(),
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          style: const TextStyle(
                                            fontSize: 11,
                                            letterSpacing: 1,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                        const SizedBox(height: 8),
                                        TitlesTextWidget(
                                          label:
                                              banners[index].productTitle ==
                                                  "Jagoda"
                                              ? "Slatka\njagoda"
                                              : banners[index].productTitle ==
                                                    "Mango"
                                              ? "Tropski\nmango"
                                              : banners[index].productTitle,
                                          fontSize: 24,
                                          maxLines: 2,
                                        ),
                                        const SizedBox(height: 8),
                                        const Icon(Icons.arrow_forward_rounded),
                                      ],
                                    ),
                                  ),
                                ),
                                Expanded(
                                  child: Image.asset(
                                    banners[index].productImage,
                                    height: 180,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                const SizedBox(height: 22),
                const TitlesTextWidget(label: "Najnoviji ukusi"),
                const SizedBox(height: 10),
                SizedBox(
                  height: 116,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: productProvider.getProducts.length,
                    itemBuilder: (context, index) {
                      return ChangeNotifierProvider.value(
                        value: productProvider.getProducts[index],
                        child: const LatestArrivalProductsWidget(),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 22),
                const TitlesTextWidget(label: "Kategorije"),
                const SizedBox(height: 14),
                Wrap(
                  runSpacing: 12,
                  children: [
                    for (final category in productProvider.categories)
                      SizedBox(
                        width: 96,
                        child: CategoryRoundedWidget(
                          image: category.image,
                          name: category.name,
                        ),
                      ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
