import 'package:mobilnesladoled/widgets/shop_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:card_swiper/card_swiper.dart';
import 'package:provider/provider.dart';
import 'package:mobilnesladoled/consts/app_colors.dart';
import 'package:mobilnesladoled/providers/products_provider.dart';
import 'package:mobilnesladoled/screens/search_screen.dart';
import 'package:mobilnesladoled/widgets/products/ctg_rounded_widget.dart';
import 'package:mobilnesladoled/widgets/products/latest_arrival.dart';
import 'package:mobilnesladoled/widgets/products/product_widget.dart';
import 'package:mobilnesladoled/widgets/title_text.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final productProvider = Provider.of<ProductsProvider>(context);
    final products = productProvider.getProducts;
    final latestProducts = products.take(3).toList();
    final banners = products
        .where(
          (product) =>
              product.isAvailable &&
              (product.productId == "strawberry" ||
                  product.productId == "mango"),
        )
        .toList();
    return Scaffold(
      appBar: shopAppBar(
        context,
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
                    height: 204,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(28),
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
                                        const CircleAvatar(
                                          radius: 18,
                                          backgroundColor: Colors.white,
                                          child: Icon(
                                            Icons.arrow_forward_rounded,
                                            color: AppColors.chocolate,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                                Expanded(
                                  child: Image.asset(
                                    banners[index].productImage,
                                    height: 204,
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
                const Center(child: TitlesTextWidget(label: "Kategorije")),
                const SizedBox(height: 12),
                Center(
                  child: Wrap(
                    alignment: WrapAlignment.center,
                    runSpacing: 12,
                    children: [
                      for (final category in productProvider.categories)
                        SizedBox(
                          width: 92,
                          child: CategoryRoundedWidget(
                            image: category.image,
                            name: category.name,
                          ),
                        ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                const TitlesTextWidget(label: "Svi ukusi"),
                const SizedBox(height: 10),
                LayoutBuilder(
                  builder: (context, constraints) {
                    final columns = constraints.maxWidth >= 600 ? 3 : 2;
                    final width =
                        (constraints.maxWidth - 12 * (columns - 1)) / columns;
                    return Wrap(
                      spacing: 12,
                      runSpacing: 12,
                      children: [
                        for (final product in products)
                          SizedBox(
                            width: width,
                            child: ProductWidget(productId: product.productId),
                          ),
                      ],
                    );
                  },
                ),
                const SizedBox(height: 22),
                const TitlesTextWidget(label: "Najnoviji ukusi"),
                const SizedBox(height: 10),
                SizedBox(
                  height: 148,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: latestProducts.length,
                    itemBuilder: (context, index) {
                      return ChangeNotifierProvider.value(
                        value: latestProducts[index],
                        child: const LatestArrivalProductsWidget(),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
