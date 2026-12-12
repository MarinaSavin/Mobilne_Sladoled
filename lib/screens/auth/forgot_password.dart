import 'package:flutter/material.dart';
import 'package:mobilnesladoled/consts/validator.dart';

import 'package:mobilnesladoled/widgets/auth/auth_form.dart';

class ForgotPasswordScreen extends StatefulWidget {
  static const routeName = "/ForgotPasswordScreen";
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  void _submitForm() {
    if (!_formKey.currentState!.validate()) return;
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Probni režim"),
        content: const Text(
          "Adresa je ispravnog formata. Slanje mejla još nije povezano.",
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("U redu"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AuthForm(
      formKey: _formKey,
      title: "Zaboravljena lozinka",
      icon: Icons.lock_reset_rounded,
      children: [
        const Text(
          "Unesi email adresu za oporavak naloga.",
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 20),
        TextFormField(
          controller: _emailController,
          keyboardType: TextInputType.emailAddress,
          textInputAction: TextInputAction.done,
          onFieldSubmitted: (_) => _submitForm(),
          decoration: const InputDecoration(
            labelText: "Email adresa",
            prefixIcon: Icon(Icons.mail_outline),
          ),
          validator: MyValidators.emailValidator,
        ),

        const SizedBox(height: 20),
        ElevatedButton(
          onPressed: _submitForm,
          child: const Text("Pošalji link"),
        ),
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text("Nazad na prijavu"),
        ),
      ],
    );
  }
}
