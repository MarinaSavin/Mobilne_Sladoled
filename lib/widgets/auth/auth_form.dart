import 'package:flutter/material.dart';
import 'package:mobilnesladoled/services/assets_manager.dart';
import 'package:mobilnesladoled/consts/app_colors.dart';
import 'package:mobilnesladoled/widgets/title_text.dart';

class AuthForm extends StatelessWidget {
  const AuthForm({
    super.key,
    required this.title,
    required this.formKey,
    required this.children,
    this.icon,
  });

  final String title;
  final IconData? icon;
  final GlobalKey<FormState> formKey;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: Navigator.canPop(context)
          ? AppBar(backgroundColor: Colors.transparent)
          : null,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 400),
              child: Form(
                key: formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Center(
                      child: CircleAvatar(
                        radius: 44,
                        backgroundColor: AppColors.lightCardColor,
                        backgroundImage: icon == null
                            ? const AssetImage(AssetsManager.logo)
                            : null,
                        child: icon == null
                            ? null
                            : Icon(icon, size: 52, color: AppColors.lightPrimary),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Center(child: TitlesTextWidget(label: title, fontSize: 26)),
                    const SizedBox(height: 24),
                    ...children,
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
