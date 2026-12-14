import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:mobilnesladoled/consts/app_colors.dart';
import 'package:mobilnesladoled/providers/user_provider.dart';
import 'package:mobilnesladoled/providers/wishlist_provider.dart';

class HeartButtonWidget extends StatefulWidget {
  const HeartButtonWidget({
    super.key,
    this.bkgColor = Colors.transparent,
    this.size = 20,
    required this.productId,
  });
  final Color bkgColor;
  final double size;
  final String productId;

  @override
  State<HeartButtonWidget> createState() => _HeartButtonWidgetState();
}

class _HeartButtonWidgetState extends State<HeartButtonWidget> {
  @override
  Widget build(BuildContext context) {
    final wishlistsProvider = Provider.of<WishlistProvider>(context);
    final isFavorite = wishlistsProvider.isProdinWishlist(
      productId: widget.productId,
    );
    return Container(
      decoration: BoxDecoration(color: widget.bkgColor, shape: BoxShape.circle),
      child: IconButton(
        tooltip: isFavorite ? "Ukloni iz omiljenih" : "Dodaj u omiljene",
        onPressed: () {
          if (Provider.of<UserProvider>(context, listen: false).getUserModel ==
              null) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text(
                  "Prijavi se preko profila da sačuvaš omiljene ukuse.",
                ),
              ),
            );
            return;
          }
          wishlistsProvider.addOrRemoveFromWishlist(
            productId: widget.productId,
          );
        },
        icon: Icon(
          isFavorite ? Icons.favorite : Icons.favorite_border_outlined,
          size: widget.size,
          color: isFavorite ? AppColors.lightPrimary : AppColors.chocolate,
        ),
      ),
    );
  }
}
