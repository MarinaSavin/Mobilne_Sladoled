import 'package:flutter/material.dart';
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
    final user = ModalRoute.of(context)?.settings.arguments as UserModel?;
    return Scaffold(
      appBar: AppBar(title: const TitlesTextWidget(label: "Profil")),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.account_circle_outlined, size: 72),
            TitlesTextWidget(label: user?.userName ?? "Gost"),
            if (user != null) Text(user.userEmail),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                final cartProvider = Provider.of<CartProvider>(
                  context,
                  listen: false,
                );
                cartProvider.isLoggedIn = false;
                cartProvider.clearLocalCart();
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
    );
  }
}
