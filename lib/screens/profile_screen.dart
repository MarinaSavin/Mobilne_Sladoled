import 'package:flutter/material.dart';
import 'package:mobilnesladoled/providers/user_provider.dart';
import 'package:mobilnesladoled/consts/validator.dart';
import 'package:mobilnesladoled/screens/inner_screen/orders/orders_screen.dart';
import 'package:mobilnesladoled/providers/wishlist_provider.dart';
import 'package:mobilnesladoled/providers/viewed_recently_provider.dart';
import 'package:mobilnesladoled/screens/inner_screen/wishlist.dart';
import 'package:mobilnesladoled/screens/inner_screen/view_recently.dart';
import 'package:mobilnesladoled/widgets/subtitle_text.dart';
import 'package:provider/provider.dart';
import 'package:mobilnesladoled/providers/cart_provider.dart';
import 'package:mobilnesladoled/models/user_model.dart';
import 'package:mobilnesladoled/screens/auth/login.dart';
import 'package:mobilnesladoled/widgets/title_text.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  void editProfile(UserModel user) {
    final formKey = GlobalKey<FormState>();
    final userProvider = Provider.of<UserProvider>(context, listen: false);
    String name = user.userName;
    String email = user.userEmail;
    showDialog<void>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("Izmeni profil"),
          scrollable: true,
          content: Form(
            key: formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextFormField(
                  initialValue: name,
                  decoration: const InputDecoration(labelText: "Ime i prezime"),
                  validator: MyValidators.displayNamevalidator,
                  onChanged: (value) {
                    name = value;
                  },
                ),
                const SizedBox(height: 12),
                TextFormField(
                  initialValue: email,
                  keyboardType: TextInputType.emailAddress,
                  decoration: const InputDecoration(labelText: "Email adresa"),
                  validator: (value) {
                    if (email.trim().toLowerCase() !=
                            user.userEmail.toLowerCase() &&
                        userProvider.emailInUse(email)) {
                      return "Adresa je zauzeta";
                    }
                    return MyValidators.emailValidator(value);
                  },
                  onChanged: (value) {
                    email = value;
                  },
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Otkaži"),
            ),
            TextButton(
              onPressed: () {
                if (formKey.currentState!.validate()) {
                  userProvider.updateProfile(name, email);
                  Navigator.pop(context);
                }
              },
              child: const Text("Sačuvaj"),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final userProvider = Provider.of<UserProvider>(context);
    final user = userProvider.getUserModel;
    return Scaffold(
      appBar: AppBar(title: const TitlesTextWidget(label: "Profil")),
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.account_circle_outlined, size: 72),
              TitlesTextWidget(label: user?.userName ?? "Gost"),
              if (user != null) Text(user.userEmail),
              if (user != null) ...[
                TextButton.icon(
                  onPressed: () => editProfile(user),
                  icon: const Icon(Icons.edit_outlined),
                  label: const Text("Izmeni profil"),
                ),
                CustomListTile(
                  icon: Icons.receipt_long_outlined,
                  text: "Moje porudžbine",
                  function: () {
                    Navigator.pushNamed(context, OrdersScreen.routeName);
                  },
                ),
              ],
              const SizedBox(height: 20),
              if (user != null)
                CustomListTile(
                  icon: Icons.favorite_outline,
                  text: "Omiljeni proizvodi",
                  function: () {
                    Navigator.pushNamed(context, WishlistScreen.routName);
                  },
                ),
              CustomListTile(
                icon: Icons.history,
                text: "Nedavno pregledani",
                function: () {
                  Navigator.pushNamed(context, ViewedRecentlyScreen.routName);
                },
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  final cartProvider = Provider.of<CartProvider>(
                    context,
                    listen: false,
                  );
                  userProvider.logout();
                  cartProvider.clearLocalCart();
                  Provider.of<WishlistProvider>(
                    context,
                    listen: false,
                  ).clearLocalWishlist();
                  Provider.of<ViewedProdProvider>(
                    context,
                    listen: false,
                  ).clearViewedProds();
                  Navigator.pushNamedAndRemoveUntil(
                    context,
                    LoginScreen.routeName,
                    (route) => false,
                  );
                },
                child: Text(user == null ? "Prijavi se" : "Odjavi se"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class CustomListTile extends StatelessWidget {
  const CustomListTile({
    super.key,
    required this.icon,
    required this.text,
    required this.function,
  });
  final IconData icon;
  final String text;
  final VoidCallback function;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: function,
      title: SubtitleTextWidget(label: text),
      leading: Icon(icon),
      trailing: const Icon(Icons.arrow_forward_ios_rounded),
    );
  }
}
