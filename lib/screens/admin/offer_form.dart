import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:mobilnesladoled/consts/app_colors.dart';
import 'package:mobilnesladoled/widgets/auth/image_picker_widget.dart';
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
  Uint8List? imageBytes;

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
    imageBytes = widget.product?.imageBytes ?? widget.category?.imageBytes;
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
          imageBytes: imageBytes,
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
          imageBytes: imageBytes,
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
      backgroundColor: AppColors.lightScaffoldColor,
      insetPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
      titlePadding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
      contentPadding: const EdgeInsets.fromLTRB(20, 22, 20, 12),
      actionsPadding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
      title: Text(
        widget.shop
            ? "Podaci o lokalu"
            : widget.categoryMode
            ? (widget.category == null
                  ? "Dodaj kategoriju"
                  : "Izmeni kategoriju")
            : (widget.product == null ? "Dodaj ukus" : "Izmeni ukus"),
      ),
      content: SizedBox(
        width: 430,
        child: Form(
          key: formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: 18,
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
                  decoration: const InputDecoration(labelText: "Kategorija"),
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
                const Text(
                  "Fotografija",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                Row(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(14),
                      child: Image(
                        image: imageBytes == null
                            ? AssetImage(image)
                            : MemoryImage(imageBytes!),
                        width: 72,
                        height: 72,
                        fit: BoxFit.cover,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: () {
                          PickImageWidget.pickImage(context, (bytes) {
                            setState(() => imageBytes = bytes);
                          });
                        },
                        icon: const Icon(Icons.photo_library_outlined),
                        label: const Text("Izaberi iz galerije"),
                      ),
                    ),
                  ],
                ),
                Wrap(
                  alignment: WrapAlignment.center,
                  runSpacing: 4,
                  children: [
                    for (final path in images)
                      IconButton(
                        padding: const EdgeInsets.all(4),
                        onPressed: () {
                          setState(() {
                            imageBytes = null;
                            image = path;
                          });
                        },
                        icon: CircleAvatar(
                          backgroundImage: AssetImage(path),
                          child: imageBytes == null && image == path
                              ? const Icon(
                                  Icons.check_circle,
                                  color: AppColors.lightPrimary,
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
        ElevatedButton(onPressed: save, child: const Text("Sačuvaj")),
      ],
    );
  }
}
