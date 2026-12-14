import 'package:flutter/material.dart';
import 'package:mobilnesladoled/consts/app_colors.dart';
import 'package:mobilnesladoled/models/order_model.dart';
import 'package:mobilnesladoled/models/cart_model.dart';
import 'package:mobilnesladoled/widgets/title_text.dart';

class OrdersWidget extends StatelessWidget {
  const OrdersWidget({super.key, required this.ordersModel});
  final OrdersModel ordersModel;

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      child: ExpansionTile(
        title: TitlesTextWidget(
          label: "Porudžbina #${ordersModel.orderId}",
          fontSize: 18,
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 8),
            Chip(
              backgroundColor: AppColors.mint,
              label: Text(ordersModel.status),
            ),
            Text("Preuzimanje: ${formatDate(ordersModel.pickupTime)}"),
            Text(
              "Ukupno: ${ordersModel.totalPrice} RSD",
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ],
        ),
        children: [
          Text("Poručeno: ${formatDate(ordersModel.orderDate)}"),
          for (final item in ordersModel.items) OrderItemWidget(item: item),
        ],
      ),
    );
  }
}

String formatDate(DateTime date) {
  final hour = date.hour.toString().padLeft(2, '0');
  final minute = date.minute.toString().padLeft(2, '0');
  return "${date.day}.${date.month}.${date.year}. $hour:$minute";
}

class OrderItemWidget extends StatelessWidget {
  const OrderItemWidget({super.key, required this.item});
  final CartModel item;
  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text("${item.packaging} • ${item.portionSize}"),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Ukusi: ${item.flavors.join(', ')}"),
          if (item.addons.isNotEmpty)
            Text(
              "Dodaci: ${item.addons.map((addon) => addon.name).join(', ')}",
            ),
          Text(
            "${item.quantity} × ${item.unitPrice} RSD = ${item.totalPrice} RSD",
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}
