import 'package:mobilnesladoled/widgets/shop_app_bar.dart';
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
      appBar: shopAppBar(context),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(12),
            child: Container(
              constraints: const BoxConstraints(maxWidth: 440),
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 24),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(30),
                boxShadow: const [
                  BoxShadow(
                    color: Color(0x15492A34),
                    blurRadius: 24,
                    offset: Offset(0, 8),
                  ),
                ],
              ),
              child: Theme(
                data: Theme.of(context).copyWith(
                  inputDecorationTheme: Theme.of(context).inputDecorationTheme
                      .copyWith(fillColor: AppColors.lightScaffoldColor),
                ),
                child: Form(
                  key: formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Center(
                        child: CircleAvatar(
                          radius: 48,
                          backgroundColor: AppColors.lightCardColor,
                          backgroundImage: icon == null
                              ? const AssetImage(AssetsManager.logo)
                              : null,
                          child: icon == null
                              ? null
                              : Icon(
                                  icon,
                                  size: 52,
                                  color: AppColors.lightPrimary,
                                ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      Center(
                        child: TitlesTextWidget(label: title, fontSize: 26),
                      ),
                      const SizedBox(height: 24),
                      ...children,
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
