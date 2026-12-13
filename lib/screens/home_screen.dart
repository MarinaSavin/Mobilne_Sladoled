import 'package:flutter/material.dart';
import 'package:card_swiper/card_swiper.dart';
import 'package:provider/provider.dart';
import 'package:mobilnesladoled/consts/app_colors.dart';
import 'package:mobilnesladoled/consts/app_constants.dart';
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
    return Scaffold(
      appBar: AppBar(
        leading: const Icon(
          Icons.icecream_rounded,
          color: AppColors.lightPrimary,
        ),
        title: const TitlesTextWidget(label: "Ice Shop"),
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
                SizedBox(
                  height: 180,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(22),
                    child: Swiper(
                      autoplay: true,
                      autoplayDelay: 4500,
                      itemCount: AppConstants.bannersImages.length,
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
                          arguments: "Voćni",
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
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      const Text(
                                        "VOĆNI UKUSI",
                                        style: TextStyle(
                                          fontSize: 11,
                                          letterSpacing: 1,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      const SizedBox(height: 8),
                                      TitlesTextWidget(
                                        label: index == 0
                                            ? "Slatka\njagoda"
                                            : "Tropski\nmango",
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
                                  AppConstants.bannersImages[index],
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
                Row(
                  children: [
                    for (final category in AppConstants.categoriesList)
                      Expanded(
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
