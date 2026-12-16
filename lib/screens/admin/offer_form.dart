import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:mobilnesladoled/models/categories_model.dart';
import 'package:mobilnesladoled/models/product_model.dart';
import 'package:mobilnesladoled/providers/products_provider.dart';
import 'package:mobilnesladoled/services/assets_manager.dart';

class OfferForm extends StatefulWidget {
  const OfferForm({
    super.key,
    this.product,
    this.category,
    this.categoryMode = false,
    this.shop = false,
  });
  final ProductModel? product;
  final CategoriesModel? category;
  final bool categoryMode, shop;
  @override
  State<OfferForm> createState() => _OfferFormState();
}

class _OfferFormState extends State<OfferForm> {
  final formKey = GlobalKey<FormState>();
  final images = [
    AssetsManager.logo,
    AssetsManager.strawberry,
    AssetsManager.pistachio,
    AssetsManager.chocolate,
    AssetsManager.mango,
    AssetsManager.blueberry,
    AssetsManager.hazelnut,
    AssetsManager.cookies,
  ];
  late String name, description, image, price, allergens;
  String? categoryName;

  @override
  void initState() {
    super.initState();
    final provider = Provider.of<ProductsProvider>(context, listen: false);
    name = widget.shop
        ? provider.shopName
        : widget.product?.productTitle ?? widget.category?.name ?? "";
    description = widget.shop
        ? provider.shopInfo
        : widget.product?.productDescription ?? "";
    image =
        widget.product?.productImage ?? widget.category?.image ?? images.first;
    price = widget.product?.productPrice.toString() ?? "";
    allergens = widget.product?.allergens.join(", ") ?? "";
    categoryName = widget.product?.productCategory;
  }

  void save() {
    if (!formKey.currentState!.validate()) return;
    final provider = Provider.of<ProductsProvider>(context, listen: false);
    final id = DateTime.now().microsecondsSinceEpoch.toString();
    if (widget.shop) {
      provider.updateShop(name.trim(), description.trim());
    } else if (widget.categoryMode) {
      provider.saveCategory(
        CategoriesModel(
          id: widget.category?.id ?? id,
          name: name.trim(),
          image: image,
        ),
      );
    } else {
      provider.saveProduct(
        ProductModel(
          productId: widget.product?.productId ?? id,
          productTitle: name.trim(),
          productDescription: description.trim(),
          productPrice: int.parse(price.trim()),
          productImage: image,
          productCategory: categoryName!,
          allergens: allergens
              .split(',')
              .map((item) => item.trim())
              .where((item) => item.isNotEmpty)
              .toList(),
          isAvailable: widget.product?.isAvailable ?? true,
          createdAt: widget.product?.createdAt ?? DateTime.now(),
        ),
      );
    }
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ProductsProvider>(context);
    return AlertDialog(
      scrollable: true,
      title: Text(
        widget.shop
            ? "Podaci o lokalu"
            : widget.categoryMode
            ? "Kategorija"
            : "Ukus",
      ),
      content: SizedBox(
        width: 380,
        child: Form(
          key: formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                initialValue: name,
                decoration: const InputDecoration(labelText: "Naziv"),
                onChanged: (value) {
                  name = value;
                },
                validator: (value) {
                  final title = name.trim().toLowerCase();
                  if (title.isEmpty) return "Unesi naziv";
                  if (widget.shop) return null;
                  if (widget.categoryMode) {
                    for (final item in provider.categories) {
                      if (item.id != widget.category?.id &&
                          item.name.toLowerCase() == title) {
                        return "Kategorija već postoji";
                      }
                    }
                  } else {
                    for (final item in provider.getProducts) {
                      if (item.productId != widget.product?.productId &&
                          item.productTitle.toLowerCase() == title) {
                        return "Ukus već postoji";
                      }
                    }
                  }
                  return null;
                },
              ),
              if (!widget.categoryMode) ...[
                const SizedBox(height: 10),
                TextFormField(
                  initialValue: description,
                  maxLines: 2,
                  decoration: InputDecoration(
                    labelText: widget.shop ? "Adresa i radno vreme" : "Opis",
                  ),
                  onChanged: (value) {
                    description = value;
                  },
                  validator: (value) =>
                      description.trim().isEmpty ? "Unesi podatke" : null,
                ),
              ],
              if (!widget.categoryMode && !widget.shop) ...[
                const SizedBox(height: 10),
                TextFormField(
                  initialValue: price,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(labelText: "Cena u RSD"),
                  onChanged: (value) {
                    price = value;
                  },
                  validator: (value) {
                    final amount = int.tryParse(price.trim(), radix: 10);
                    if (amount == null || amount <= 0) {
                      return "Unesi pozitivan ceo broj";
                    }
                    return null;
                  },
                ),
                DropdownButtonFormField<String>(
                  initialValue: categoryName,
                  isExpanded: true,
                  hint: const Text("Izaberi kategoriju"),
                  items: [
                    for (final item in provider.categories)
                      DropdownMenuItem(
                        value: item.name,
                        child: Text(item.name),
                      ),
                  ],
                  onChanged: (value) {
                    categoryName = value;
                  },
                  validator: (value) =>
                      value == null ? "Izaberi kategoriju" : null,
                ),
                TextFormField(
                  initialValue: allergens,
                  decoration: const InputDecoration(
                    labelText: "Alergeni (odvoji zarezom)",
                  ),
                  onChanged: (value) {
                    allergens = value;
                  },
                ),
              ],
              if (!widget.shop) ...[
                const SizedBox(height: 12),
                const Text("Izaberi fotografiju"),
                Wrap(
                  children: [
                    for (final path in images)
                      IconButton(
                        onPressed: () {
                          setState(() {
                            image = path;
                          });
                        },
                        icon: CircleAvatar(
                          backgroundImage: AssetImage(path),
                          child: image == path
                              ? const Icon(
                                  Icons.check_circle,
                                  color: Colors.white,
                                )
                              : null,
                        ),
                      ),
                  ],
                ),
              ],
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text("Otkaži"),
        ),
        TextButton(onPressed: save, child: const Text("Sačuvaj")),
      ],
    );
  }
}
