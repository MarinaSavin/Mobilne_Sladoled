import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:mobilnesladoled/consts/validator.dart';
import 'package:mobilnesladoled/providers/user_provider.dart';
import 'package:mobilnesladoled/screens/admin/admin_screen.dart';
import 'package:mobilnesladoled/widgets/auth/auth_form.dart';

class AdminLoginScreen extends StatefulWidget {
  const AdminLoginScreen({super.key});

  @override
  State<AdminLoginScreen> createState() => _AdminLoginScreenState();
}

class _AdminLoginScreenState extends State<AdminLoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _codeController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _codeController.dispose();
    super.dispose();
  }

  void _submitForm() {
    if (!_formKey.currentState!.validate()) return;
    final email = _emailController.text.trim().toLowerCase();
    final provider = Provider.of<UserProvider>(context, listen: false);
    if (provider.isDeactivated(email)) {
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text("Nalog je deaktiviran.")));
      return;
    }
    if (_passwordController.text != "Admin123!" ||
        _codeController.text.trim() != "ICE2026") {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Pogrešna lozinka ili administratorski kod."),
        ),
      );
      return;
    }
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const AdminScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AuthForm(
      formKey: _formKey,
      title: "Prijava administratora",
      icon: Icons.admin_panel_settings_outlined,
      children: [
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
          obscureText: true,
          textInputAction: TextInputAction.next,
          decoration: const InputDecoration(
            labelText: "Lozinka",
            prefixIcon: Icon(Icons.lock_outline),
          ),
          validator: MyValidators.passwordValidator,
        ),
        const SizedBox(height: 16),
        TextFormField(
          controller: _codeController,
          obscureText: true,
          textInputAction: TextInputAction.done,
          onFieldSubmitted: (_) => _submitForm(),
          decoration: const InputDecoration(
            labelText: "Administratorski kod",
            prefixIcon: Icon(Icons.key),
          ),
          validator: (value) {
            if (value == null || value.trim().isEmpty) {
              return "Unesi administratorski kod";
            }
            return null;
          },
        ),
        const SizedBox(height: 20),
        ElevatedButton(onPressed: _submitForm, child: const Text("Prijavi se")),
      ],
    );
  }
}
