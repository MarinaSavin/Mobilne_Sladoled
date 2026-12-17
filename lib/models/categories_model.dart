import 'dart:typed_data';

import 'package:flutter/material.dart';

class CategoriesModel {
  final String id, name, image;
  final Uint8List? imageBytes;
  ImageProvider get photo =>
      imageBytes == null ? AssetImage(image) : MemoryImage(imageBytes!);

  CategoriesModel({
    required this.id,
    required this.name,
    required this.image,
    this.imageBytes,
  });
}
