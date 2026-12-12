
import 'package:flutter/material.dart';
import 'package:mobilnesladoled/consts/app_colors.dart';
import 'package:mobilnesladoled/widgets/subtitle_text.dart';
import 'package:mobilnesladoled/widgets/title_text.dart';

class EmptyBagWidget extends StatelessWidget {
  const EmptyBagWidget({
    super.key,
    required this.title,
    required this.subtitle,
    required this.buttonText,
    required this.onPressed,
    this.imagePath,
  });

  final String title, subtitle, buttonText;
  final String? imagePath;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            if (imagePath == null)
              const CircleAvatar(
                radius: 60,
                backgroundColor: AppColors.lightCardColor,
                child: Icon(
                  Icons.icecream_rounded,
                  size: 72,
                  color: AppColors.lightPrimary,
                ),
              )
            else
              Image.asset(
                imagePath!,
                height: MediaQuery.of(context).size.height * 0.20,
              ),
            const SizedBox(height: 20),
            TitlesTextWidget(
              label: title,
              fontSize: 24,
              color: AppColors.chocolate,
            ),
            const SizedBox(height: 8),
            SubtitleTextWidget(label: subtitle, fontSize: 16),
            const SizedBox(height: 20),
            ElevatedButton(onPressed: onPressed, child: Text(buttonText)),
          ],
        ),
      ),
    );
  }
}
