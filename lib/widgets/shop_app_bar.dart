import 'package:flutter/material.dart';
import 'package:mobilnesladoled/services/assets_manager.dart';

AppBar shopAppBar(
  BuildContext context, {
  Widget? title,
  List<Widget>? actions,
}) {
  final canGoBack = Navigator.canPop(context);
  return AppBar(
    leadingWidth: canGoBack ? 104 : 56,
    leading: Row(
      children: [
        Padding(
          padding: const EdgeInsets.all(4),
          child: ClipOval(
            child: Image.asset(AssetsManager.logo, width: 48, height: 48),
          ),
        ),
        if (canGoBack) const BackButton(),
      ],
    ),
    titleSpacing: 4,
    title: title,
    actions: actions,
  );
}
