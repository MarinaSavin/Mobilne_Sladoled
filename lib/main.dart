import 'package:flutter/material.dart';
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
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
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
