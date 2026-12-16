import 'package:mobilnesladoled/widgets/shop_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:mobilnesladoled/providers/products_provider.dart';
import 'package:mobilnesladoled/screens/admin/manage_orders_screen.dart';
import 'package:mobilnesladoled/screens/admin/manage_users_screen.dart';
import 'package:mobilnesladoled/screens/admin/offer_form.dart';
import 'package:mobilnesladoled/screens/profile_screen.dart';

class AdminScreen extends StatelessWidget {
  const AdminScreen({super.key});

  Future<void> confirmDelete(
    BuildContext context,
    String name,
    VoidCallback remove,
  ) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text("Ukloni $name?"),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: const Text("Otkaži"),
            ),
            TextButton(
              onPressed: () => Navigator.pop(context, true),
              child: const Text("Ukloni"),
            ),
          ],
        );
      },
    );
    if (confirmed == true) remove();
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ProductsProvider>(context);
    return Scaffold(
      appBar: shopAppBar(context, title: const Text("Administrator")),
      body: ListView(
        padding: const EdgeInsets.all(12),
        children: [
          ListTile(
            title: Text(provider.shopName),
            subtitle: Text(provider.shopInfo),
            trailing: IconButton(
              tooltip: "Izmeni lokal",
              icon: const Icon(Icons.edit_outlined),
              onPressed: () {
                showDialog(
                  context: context,
                  builder: (context) => const OfferForm(shop: true),
                );
              },
            ),
          ),
          const Divider(),
          CustomListTile(
            icon: Icons.receipt_long_outlined,
            text: "Porudžbine",
            function: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const ManageOrdersScreen(),
                ),
              );
            },
          ),
          CustomListTile(
            icon: Icons.people_outline,
            text: "Korisnici",
            function: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const ManageUsersScreen(),
                ),
              );
            },
          ),
          const Divider(),
          ExpansionTile(
            title: const Text("Kategorije"),
            leading: const Icon(Icons.category_outlined),
            children: [
              TextButton.icon(
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (context) => const OfferForm(categoryMode: true),
                  );
                },
                icon: const Icon(Icons.add),
                label: const Text("Dodaj kategoriju"),
              ),
              for (final category in provider.categories)
                ListTile(
                  leading: CircleAvatar(
                    backgroundImage: AssetImage(category.image),
                  ),
                  title: Text(category.name),
                  onTap: () {
                    showDialog(
                      context: context,
                      builder: (context) =>
                          OfferForm(categoryMode: true, category: category),
                    );
                  },
                  trailing: IconButton(
                    tooltip: "Ukloni kategoriju",
                    icon: const Icon(Icons.delete_outline),
                    onPressed: () {
                      if (provider
                          .findByCategory(categoryName: category.name)
                          .isNotEmpty) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text(
                              "Prvo premesti ili ukloni ukuse iz kategorije.",
                            ),
                          ),
                        );
                        return;
                      }
                      confirmDelete(
                        context,
                        category.name,
                        () => provider.removeCategory(category),
                      );
                    },
                  ),
                ),
            ],
          ),
          ExpansionTile(
            title: const Text("Prelivi i dodaci"),
            leading: const Icon(Icons.add_circle_outline),
            children: [
              for (final addon in provider.addons)
                SwitchListTile(
                  title: Text(addon.name),
                  subtitle: Text("${addon.price} RSD"),
                  value: addon.isAvailable,
                  onChanged: (value) {
                    provider.updateAddon(addon, value);
                  },
                ),
            ],
          ),
          const Divider(),
          ElevatedButton.icon(
            onPressed: provider.categories.isEmpty
                ? null
                : () {
                    showDialog(
                      context: context,
                      builder: (context) => const OfferForm(),
                    );
                  },
            icon: const Icon(Icons.add),
            label: const Text("Dodaj ukus"),
          ),
          const SizedBox(height: 10),
          const Text(
            "Dodirni ukus za izmenu. Prekidač menja dostupnost.",
            textAlign: TextAlign.center,
          ),
          for (final product in provider.getProducts)
            Card(
              color: Colors.white,
              child: Column(
                children: [
                  ListTile(
                    leading: CircleAvatar(
                      backgroundImage: AssetImage(product.productImage),
                    ),
                    title: Text(product.productTitle),
                    subtitle: Text(
                      "${product.productCategory} • ${product.productPrice} RSD",
                    ),
                    onTap: () {
                      showDialog(
                        context: context,
                        builder: (context) => OfferForm(product: product),
                      );
                    },
                    trailing: IconButton(
                      tooltip: "Ukloni ukus",
                      icon: const Icon(Icons.delete_outline),
                      onPressed: () {
                        confirmDelete(
                          context,
                          product.productTitle,
                          () => provider.removeProduct(product),
                        );
                      },
                    ),
                  ),
                  SwitchListTile(
                    title: Text(
                      product.isAvailable ? "Dostupno" : "Nedostupno",
                    ),
                    value: product.isAvailable,
                    onChanged: (value) {
                      provider.changeAvailability(product, value);
                    },
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
