import 'package:flutter/material.dart';
import 'package:mobilnesladoled/providers/user_provider.dart';
import 'package:mobilnesladoled/providers/order_provider.dart';
import 'package:mobilnesladoled/screens/cart/checkout_screen.dart';
import 'package:mobilnesladoled/screens/inner_screen/orders/orders_screen.dart';
import 'package:mobilnesladoled/providers/wishlist_provider.dart';
import 'package:mobilnesladoled/providers/viewed_recently_provider.dart';
import 'package:mobilnesladoled/screens/inner_screen/wishlist.dart';
import 'package:mobilnesladoled/screens/inner_screen/view_recently.dart';
import 'package:provider/provider.dart';
import 'package:mobilnesladoled/providers/cart_provider.dart';
import 'package:mobilnesladoled/providers/products_provider.dart';
import 'package:mobilnesladoled/consts/app_colors.dart';
import 'package:mobilnesladoled/screens/auth/forgot_password.dart';
import 'package:mobilnesladoled/screens/auth/login.dart';
import 'package:mobilnesladoled/screens/auth/register.dart';
import 'package:mobilnesladoled/screens/root_screen.dart';
import 'package:mobilnesladoled/screens/inner_screen/product_details.dart';
import 'package:mobilnesladoled/screens/search_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => UserProvider()),
        ChangeNotifierProvider(create: (context) => OrderProvider()),
        ChangeNotifierProvider(create: (context) => ProductsProvider()),
        ChangeNotifierProvider(create: (context) => CartProvider()),
        ChangeNotifierProvider(create: (context) => WishlistProvider()),
        ChangeNotifierProvider(create: (context) => ViewedProdProvider()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Ice Shop',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(
            seedColor: AppColors.lightPrimary,
            primary: AppColors.lightPrimary,
            onSurface: AppColors.chocolate,
            secondaryContainer: AppColors.mint,
            onSecondaryContainer: AppColors.chocolate,
          ),
          scaffoldBackgroundColor: AppColors.lightScaffoldColor,
          inputDecorationTheme: InputDecorationTheme(
            filled: true,
            fillColor: Colors.white,
            prefixIconColor: AppColors.lightPrimary,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: BorderSide.none,
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: const BorderSide(color: AppColors.lightPrimary),
            ),
          ),
          appBarTheme: const AppBarTheme(
            backgroundColor: AppColors.lightCardColor,
            foregroundColor: AppColors.chocolate,
            centerTitle: true,
          ),
          elevatedButtonTheme: ElevatedButtonThemeData(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.lightPrimary,
              foregroundColor: Colors.white,
              elevation: 0,
              padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 16),
              textStyle: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          useMaterial3: true,
        ),
        home: const LoginScreen(),
        routes: {
          CheckoutScreen.routeName: (context) => const CheckoutScreen(),
          OrdersScreen.routeName: (context) => const OrdersScreen(),
          WishlistScreen.routName: (context) => const WishlistScreen(),
          ViewedRecentlyScreen.routName: (context) =>
              const ViewedRecentlyScreen(),
          ProductDetailsScreen.routName: (context) =>
              const ProductDetailsScreen(),
          LoginScreen.routeName: (context) => const LoginScreen(),
          RegisterScreen.routName: (context) => const RegisterScreen(),
          ForgotPasswordScreen.routeName: (context) =>
              const ForgotPasswordScreen(),
          RootScreen.routeName: (context) => const RootScreen(),
          SearchScreen.routName: (context) => const SearchScreen(),
        },
      ),
    );
  }
}
