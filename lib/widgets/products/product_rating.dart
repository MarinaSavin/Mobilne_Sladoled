import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:mobilnesladoled/providers/products_provider.dart';
import 'package:mobilnesladoled/providers/user_provider.dart';

class ProductRating extends StatelessWidget {
  const ProductRating({
    super.key,
    required this.productId,
    this.showDetails = false,
  });

  final String productId;
  final bool showDetails;

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ProductsProvider>(context);
    final ratings = provider.ratingsFor(productId);
    final total = ratings.values.fold<int>(0, (sum, stars) => sum + stars);
    final average = ratings.isEmpty ? 0.0 : total / ratings.length;
    final summary = ratings.isEmpty
        ? "Bez ocena"
        : "${average.toStringAsFixed(1)} / 5 (${ratings.length})";
    if (!showDetails) {
      return Tooltip(
        message: summary,
        child: FittedBox(
          fit: BoxFit.scaleDown,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              for (int i = 1; i <= 5; i++)
                Icon(
                  average >= i
                      ? Icons.star
                      : average >= i - 0.5
                      ? Icons.star_half
                      : Icons.star_border,
                  color: Colors.amber.shade800,
                  size: 17,
                ),
              if (ratings.isNotEmpty) Text(" ${average.toStringAsFixed(1)}"),
            ],
          ),
        ),
      );
    }
    final user = Provider.of<UserProvider>(context).getUserModel;
    final myRating = ratings[user?.userId] ?? 0;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("Ocene korisnika · $summary"),
        if (user == null)
          const Text("Prijavi se da oceniš ukus.")
        else ...[
          Text(myRating == 0 ? "Oceni ukus" : "Tvoja ocena · $myRating / 5"),
          Wrap(
            children: [
              for (int i = 1; i <= 5; i++)
                IconButton(
                  tooltip: "Oceni $i od 5",
                  onPressed: () =>
                      provider.rateProduct(productId, user.userId, i),
                  icon: Icon(i <= myRating ? Icons.star : Icons.star_border),
                  color: Colors.amber.shade800,
                ),
            ],
          ),
        ],
      ],
    );
  }
}
