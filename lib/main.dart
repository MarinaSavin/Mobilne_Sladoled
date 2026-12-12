import 'package:flutter/material.dart';
import 'package:mobilnesladoled/consts/app_colors.dart';
import 'package:mobilnesladoled/screens/root_screen.dart';
import 'package:mobilnesladoled/screens/search_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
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
      home: const RootScreen(),
      routes: {
        RootScreen.routeName: (context) => const RootScreen(),
        SearchScreen.routName: (context) => const SearchScreen(),
      },
    );
  }
}
