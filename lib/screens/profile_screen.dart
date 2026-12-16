import 'package:mobilnesladoled/widgets/auth/image_picker_widget.dart';
import 'package:mobilnesladoled/widgets/shop_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:mobilnesladoled/consts/app_colors.dart';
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
  @override
  Widget build(BuildContext context) {
    final userProvider = Provider.of<UserProvider>(context);
    final user = userProvider.getUserModel;
    final image = user?.profileImageBytes;
    return Scaffold(
      appBar: shopAppBar(
        context,
        title: const TitlesTextWidget(label: "Profil"),
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 460),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (user != null)
                  PickImageWidget(
                    pickedImage: image,
                    onChanged: userProvider.updatePhoto,
                  )
                else
                  const CircleAvatar(
                    radius: 52,
                    backgroundColor: AppColors.lightCardColor,
                    child: Icon(
                      Icons.person_rounded,
                      size: 82,
                      color: AppColors.lightPrimary,
                    ),
                  ),
                const SizedBox(height: 12),
                TitlesTextWidget(label: user?.userName ?? "Gost"),
                if (user != null) Text(user.userEmail),
                if (user != null) ...[
                  TextButton.icon(
                    onPressed: () => editProfile(context, user),
                    icon: const Icon(Icons.edit_outlined),
                    label: const Text("Izmeni profil"),
                  ),
                  CustomListTile(
                    color: AppColors.mint,
                    icon: Icons.receipt_long_outlined,
                    text: "Moje porudžbine",
                    function: () {
                      Navigator.pushNamed(context, OrdersScreen.routeName);
                    },
                  ),
                ],
                const SizedBox(height: 10),
                if (user != null)
                  CustomListTile(
                    color: AppColors.lightCardColor,
                    icon: Icons.favorite_outline,
                    text: "Omiljeni proizvodi",
                    function: () {
                      Navigator.pushNamed(context, WishlistScreen.routName);
                    },
                  ),
                if (user != null) const SizedBox(height: 10),
                CustomListTile(
                  color: const Color(0xFFFFE9BC),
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
    this.color = Colors.transparent,
  });
  final IconData icon;
  final String text;
  final VoidCallback function;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: color,
      borderRadius: BorderRadius.circular(18),
      clipBehavior: Clip.antiAlias,
      child: ListTile(
        onTap: function,
        title: SubtitleTextWidget(label: text),
        leading: Icon(icon),
        trailing: const Icon(Icons.arrow_forward_ios_rounded, size: 16),
      ),
    );
  }
}

void editProfile(BuildContext context, UserModel user) {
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
                userProvider.updateProfile(name, email, account: user);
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
