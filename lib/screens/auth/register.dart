import 'dart:typed_data';

import 'package:mobilnesladoled/widgets/auth/image_picker_widget.dart';
import 'package:provider/provider.dart';
import 'package:mobilnesladoled/providers/user_provider.dart';
import 'package:flutter/material.dart';
import 'package:mobilnesladoled/consts/validator.dart';
import 'package:mobilnesladoled/models/user_model.dart';
import 'package:mobilnesladoled/screens/root_screen.dart';

import 'package:mobilnesladoled/widgets/auth/auth_form.dart';

class RegisterScreen extends StatefulWidget {
  static const routName = "/RegisterScreen";
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _repeatPasswordController = TextEditingController();
  bool obscureText = true;
  Uint8List? pickedImage;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _repeatPasswordController.dispose();
    super.dispose();
  }

  void _submitForm() {
    if (!_formKey.currentState!.validate()) return;
    final email = _emailController.text.trim();
    if (Provider.of<UserProvider>(context, listen: false).emailInUse(email)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Ova email adresa je već registrovana.")),
      );
      return;
    }
    final user = UserModel(
      userId: DateTime.now().microsecondsSinceEpoch.toString(),
      userName: _nameController.text.trim(),
      userEmail: email,
      profileImageBytes: pickedImage,
      createdAt: DateTime.now(),
      userCart: [],
      userWish: [],
    );
    Provider.of<UserProvider>(context, listen: false).login(user);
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
      title: "Napravi nalog",

      children: [
        const Text(
          "Registruj se za poručivanje sladoleda.",
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 12),
        Center(
          child: PickImageWidget(
            pickedImage: pickedImage,
            onChanged: (image) => setState(() => pickedImage = image),
          ),
        ),
        if (pickedImage == null)
          const Text("Dodaj fotografiju (opciono)", textAlign: TextAlign.center)
        else
          TextButton(
            onPressed: () => setState(() => pickedImage = null),
            child: const Text("Ukloni fotografiju"),
          ),
        const SizedBox(height: 20),
        TextFormField(
          controller: _nameController,
          textCapitalization: TextCapitalization.words,
          textInputAction: TextInputAction.next,

          decoration: const InputDecoration(
            labelText: "Ime i prezime",
            prefixIcon: Icon(Icons.person_outline),
          ),
          validator: MyValidators.displayNamevalidator,
        ),
        const SizedBox(height: 16),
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
          textInputAction: TextInputAction.next,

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
        const SizedBox(height: 16),
        TextFormField(
          controller: _repeatPasswordController,
          obscureText: obscureText,
          textInputAction: TextInputAction.done,
          onFieldSubmitted: (_) => _submitForm(),
          decoration: const InputDecoration(
            labelText: "Ponovi lozinku",
            prefixIcon: Icon(Icons.lock_outline),
          ),
          validator: (value) => MyValidators.repeatPasswordValidator(
            value: value,
            password: _passwordController.text,
          ),
        ),

        const SizedBox(height: 20),
        ElevatedButton(
          onPressed: _submitForm,
          child: const Text("Registruj se"),
        ),
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text("Nazad na prijavu"),
        ),
        const Text(
          "Probni režim • Koristi izmišljene podatke",
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 12),
        ),
      ],
    );
  }
}
