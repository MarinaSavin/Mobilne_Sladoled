import 'package:flutter/material.dart';
import 'package:mobilnesladoled/consts/app_colors.dart';
import 'package:provider/provider.dart';
import 'package:mobilnesladoled/providers/cart_provider.dart';
import 'package:mobilnesladoled/screens/cart/cart_screen.dart';
import 'package:mobilnesladoled/screens/home_screen.dart';
import 'package:mobilnesladoled/screens/profile_screen.dart';
import 'package:mobilnesladoled/screens/search_screen.dart';

class RootScreen extends StatefulWidget {
  static const routeName = "/RootScreen";
  const RootScreen({super.key});

  @override
  State<RootScreen> createState() => _RootScreenState();
}

class _RootScreenState extends State<RootScreen> {
  late List<Widget> screens;
  int currentScreen = 0;
  late PageController controller;
  @override
  void initState() {
    super.initState();
    screens = const [
      HomeScreen(),
      SearchScreen(),
      CartScreen(),
      ProfileScreen(),
    ];
    controller = PageController(initialPage: currentScreen);
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final cartProvider = Provider.of<CartProvider>(context);
    return Scaffold(
      body: PageView(
        physics: const NeverScrollableScrollPhysics(),
        controller: controller,
        children: screens,
      ),
      bottomNavigationBar: Material(
        elevation: 10,
        shadowColor: const Color(0x55492A34),
        borderRadius: const BorderRadius.vertical(top: Radius.circular(26)),
        clipBehavior: Clip.antiAlias,
        child: NavigationBar(
          selectedIndex: currentScreen,
          backgroundColor: AppColors.lightCardColor,
          indicatorColor: AppColors.mint,
          elevation: 0,
          height: 72,
          onDestinationSelected: (index) {
            setState(() {
              currentScreen = index;
            });
            controller.jumpToPage(currentScreen);
          },
          destinations: [
            const NavigationDestination(
              selectedIcon: Icon(Icons.home),
              icon: Icon(Icons.home_outlined),
              label: "Početna",
            ),
            const NavigationDestination(
              selectedIcon: Icon(Icons.search),
              icon: Icon(Icons.search_outlined),
              label: "Pretraga",
            ),
            NavigationDestination(
              icon: Badge.count(
                count: cartProvider.getQty(),
                isLabelVisible: cartProvider.getQty() > 0,
                child: Icon(
                  currentScreen == 2
                      ? Icons.shopping_bag
                      : Icons.shopping_bag_outlined,
                ),
              ),
              label: "Korpa",
            ),
            const NavigationDestination(
              selectedIcon: Icon(Icons.person),
              icon: Icon(Icons.person_outlined),
              label: "Profil",
            ),
          ],
        ),
      ),
    );
  }
}
