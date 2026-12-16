import 'package:mobilnesladoled/widgets/shop_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:mobilnesladoled/providers/products_provider.dart';
import 'package:provider/provider.dart';
import 'package:mobilnesladoled/providers/cart_provider.dart';
import 'package:mobilnesladoled/providers/order_provider.dart';
import 'package:mobilnesladoled/providers/user_provider.dart';
import 'package:mobilnesladoled/screens/inner_screen/orders/orders_screen.dart';
import 'package:mobilnesladoled/screens/inner_screen/orders/orders_widget.dart';
import 'package:mobilnesladoled/widgets/title_text.dart';

class CheckoutScreen extends StatefulWidget {
  static const routeName = "/CheckoutScreen";
  const CheckoutScreen({super.key});
  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  DateTime pickupTime = DateTime.now().add(const Duration(minutes: 30));

  Future<void> choosePickupTime() async {
    final now = DateTime.now();
    final date = await showDatePicker(
      context: context,
      initialDate: pickupTime.isBefore(now) ? now : pickupTime,
      firstDate: now,
      lastDate: DateTime(2100),
      helpText: "Datum preuzimanja",
      cancelText: "Otkaži",
      confirmText: "Dalje",
    );
    if (date == null || !mounted) return;
    final time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(pickupTime),
      helpText: "Vreme preuzimanja",
      cancelText: "Otkaži",
      confirmText: "Izaberi",
    );
    if (time == null || !mounted) return;
    setState(() {
      pickupTime = DateTime(
        date.year,
        date.month,
        date.day,
        time.hour,
        time.minute,
      );
    });
  }

  void confirmOrder() {
    final cartProvider = Provider.of<CartProvider>(context, listen: false);
    final ordersProvider = Provider.of<OrderProvider>(context, listen: false);
    final user = Provider.of<UserProvider>(context, listen: false).getUserModel;
    if (user == null || cartProvider.getCartitems.isEmpty) return;
    final success = ordersProvider.placeOrder(
      user: user,
      items: cartProvider.getCartitems.values.toList(),
      pickupTime: pickupTime,
    );
    if (!success) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Izaberi buduće vreme preuzimanja.")),
      );
      return;
    }
    cartProvider.clearLocalCart();
    Navigator.pushReplacementNamed(context, OrdersScreen.routeName);
  }

  @override
  Widget build(BuildContext context) {
    final cartProvider = Provider.of<CartProvider>(context);
    final user = Provider.of<UserProvider>(context).getUserModel;
    return Scaffold(
      appBar: shopAppBar(
        context,
        title: const TitlesTextWidget(label: "Potvrda porudžbine"),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          if (user != null) Text("Kupac: ${user.userName}"),
          const SizedBox(height: 12),
          for (final item in cartProvider.getCartitems.values)
            Card(
              color: Colors.white,
              child: OrderItemWidget(item: item),
            ),
          const SizedBox(height: 16),
          TitlesTextWidget(
            label: Provider.of<ProductsProvider>(context).shopName,
          ),
          Text(Provider.of<ProductsProvider>(context).shopInfo),
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: const Icon(Icons.schedule),
            title: Text(formatDate(pickupTime)),
            trailing: const Icon(Icons.edit_outlined),
            onTap: choosePickupTime,
          ),
          const Divider(),
          TitlesTextWidget(label: "Ukupno: ${cartProvider.getTotal()} RSD"),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: user == null || cartProvider.getCartitems.isEmpty
                ? null
                : confirmOrder,
            child: const Text("Potvrdi porudžbinu"),
          ),
        ],
      ),
    );
  }
}
