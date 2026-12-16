import 'package:mobilnesladoled/widgets/shop_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:mobilnesladoled/providers/order_provider.dart';
import 'package:mobilnesladoled/providers/user_provider.dart';
import 'package:mobilnesladoled/screens/inner_screen/orders/orders_widget.dart';
import 'package:mobilnesladoled/screens/search_screen.dart';
import 'package:mobilnesladoled/widgets/empty_bag.dart';
import 'package:mobilnesladoled/widgets/title_text.dart';

class OrdersScreen extends StatefulWidget {
  static const routeName = "/OrderScreen";
  const OrdersScreen({super.key});

  @override
  State<OrdersScreen> createState() => _OrdersScreenState();
}

class _OrdersScreenState extends State<OrdersScreen> {
  @override
  Widget build(BuildContext context) {
    final ordersProvider = Provider.of<OrderProvider>(context);
    final user = Provider.of<UserProvider>(context).getUserModel;
    final orders = ordersProvider.findByUserId(user?.userId ?? "");
    return Scaffold(
      appBar: shopAppBar(
        context,
        title: const TitlesTextWidget(label: "Moje porudžbine"),
      ),
      body: orders.isEmpty
          ? EmptyBagWidget(
              title: "Nema porudžbina",
              subtitle: "Ovde ćeš videti status i detalje porudžbina.",
              buttonText: "Pogledaj ponudu",
              onPressed: () {
                Navigator.pushNamed(context, SearchScreen.routName);
              },
            )
          : ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: orders.length,
              itemBuilder: (context, index) {
                return OrdersWidget(ordersModel: orders[index]);
              },
            ),
    );
  }
}
