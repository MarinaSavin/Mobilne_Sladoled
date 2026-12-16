import 'package:provider/provider.dart';
import 'package:mobilnesladoled/providers/user_provider.dart';
import 'package:flutter/material.dart';
import 'package:mobilnesladoled/screens/auth/admin_login.dart';
import 'package:mobilnesladoled/consts/validator.dart';
import 'package:mobilnesladoled/models/user_model.dart';
import 'package:mobilnesladoled/screens/root_screen.dart';
import 'package:mobilnesladoled/screens/auth/forgot_password.dart';
import 'package:mobilnesladoled/screens/auth/register.dart';
import 'package:mobilnesladoled/widgets/auth/auth_form.dart';

class LoginScreen extends StatefulWidget {
  static const routeName = "/LoginScreen";
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool obscureText = true;
  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _submitForm() {
    if (!_formKey.currentState!.validate()) return;
    final email = _emailController.text.trim();
    final user = UserModel(
      userId: DateTime.now().microsecondsSinceEpoch.toString(),
      userName: email.split('@').first,
      userEmail: email,
      userImage: "",
      createdAt: DateTime.now(),
      userCart: [],
      userWish: [],
    );
    final loggedIn = Provider.of<UserProvider>(
      context,
      listen: false,
    ).login(user);
    if (!loggedIn) {
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text("Nalog je deaktiviran.")));
      return;
    }
    Navigator.pushNamedAndRemoveUntil(
      context,
      RootScreen.routeName,
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return AuthForm(
      formKey: _formKey,
      title: "Ice Shop",

      children: [
        const Text(
          "Dobro došli! Prijavite se za poručivanje.",
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 20),
        TextFormField(
          controller: _emailController,
          keyboardType: TextInputType.emailAddress,
          textInputAction: TextInputAction.next,

          decoration: const InputDecoration(
            labelText: "Email adresa",
            prefixIcon: Icon(Icons.mail_outline),
          ),
          validator: MyValidators.emailValidator,
        ),
        const SizedBox(height: 16),
        TextFormField(
          controller: _passwordController,
          obscureText: obscureText,
          textInputAction: TextInputAction.done,
          onFieldSubmitted: (_) => _submitForm(),
          decoration: InputDecoration(
            labelText: "Lozinka",
            prefixIcon: const Icon(Icons.lock_outline),
            suffixIcon: IconButton(
              tooltip: obscureText ? "Prikaži lozinku" : "Sakrij lozinku",
              icon: Icon(
                obscureText
                    ? Icons.visibility_outlined
                    : Icons.visibility_off_outlined,
              ),
              onPressed: () {
                setState(() {
                  obscureText = !obscureText;
                });
              },
            ),
          ),
          validator: MyValidators.passwordValidator,
        ),

        Align(
          alignment: Alignment.centerRight,
          child: TextButton(
            onPressed: () =>
                Navigator.pushNamed(context, ForgotPasswordScreen.routeName),
            child: const Text("Zaboravljena lozinka?"),
          ),
        ),
        ElevatedButton(onPressed: _submitForm, child: const Text("Prijavi se")),
        const SizedBox(height: 12),
        OutlinedButton(
          onPressed: () =>
              Navigator.pushReplacementNamed(context, RootScreen.routeName),
          child: const Text("Nastavi kao gost"),
        ),
        TextButton(
          onPressed: () =>
              Navigator.pushNamed(context, RegisterScreen.routName),
          child: const Text("Nemaš nalog? Registruj se"),
        ),
        TextButton.icon(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const AdminLoginScreen()),
            );
          },
          icon: const Icon(Icons.admin_panel_settings_outlined),
          label: const Text("Administrator"),
        ),
      ],
    );
  }
}
