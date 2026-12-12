import 'package:flutter/material.dart';
import 'package:mobilnesladoled/screens/search_screen.dart';
import 'package:mobilnesladoled/widgets/empty_bag.dart';
import 'package:mobilnesladoled/widgets/title_text.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const TitlesTextWidget(label: "Korpa")),
      body: EmptyBagWidget(
        title: "Korpa je prazna",
        subtitle: "Izaberi omiljene ukuse sladoleda.",
        buttonText: "Pogledaj ponudu",
        onPressed: () {
          Navigator.pushNamed(context, SearchScreen.routName);
        },
      ),
    );
  }
}
