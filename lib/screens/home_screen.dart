import 'package:flutter/material.dart';
import 'package:mobilnesladoled/widgets/title_text.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const TitlesTextWidget(label: "Ice Shop")),
    );
  }
}
