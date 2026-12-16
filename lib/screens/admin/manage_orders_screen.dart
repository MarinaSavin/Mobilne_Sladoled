import 'package:mobilnesladoled/widgets/shop_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:mobilnesladoled/providers/order_provider.dart';
import 'package:mobilnesladoled/screens/inner_screen/orders/orders_widget.dart';

class ManageOrdersScreen extends StatelessWidget {
  const ManageOrdersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<OrderProvider>(context);
    final orders = provider.getOrders;
    return Scaffold(
      appBar: shopAppBar(context, title: const Text("Porudžbine")),
      body: orders.isEmpty
          ? const Center(child: Text("Nema pristiglih porudžbina."))
          : ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: orders.length,
              itemBuilder: (context, index) {
                final order = orders[index];
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Kupac: ${order.userName}",
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    OrdersWidget(ordersModel: order),
                    DropdownButton<String>(
                      isExpanded: true,
                      value: order.status,
                      items: [
                        for (final status in OrderProvider.statuses)
                          DropdownMenuItem(value: status, child: Text(status)),
                      ],
                      onChanged: (status) {
                        if (status != null) {
                          provider.updateStatus(order, status);
                        }
                      },
                    ),
                    const Divider(height: 28),
                  ],
                );
              },
            ),
    );
  }
}
