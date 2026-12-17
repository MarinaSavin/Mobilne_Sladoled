import 'package:image_picker/image_picker.dart';

import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:mobilnesladoled/consts/app_colors.dart';

class PickImageWidget extends StatelessWidget {
  const PickImageWidget({super.key, this.pickedImage, required this.onChanged});

  final Uint8List? pickedImage;
  final ValueChanged<Uint8List> onChanged;

  static Future<void> pickImage(
    BuildContext context,
    ValueChanged<Uint8List> onChanged,
  ) async {
    try {
      final file = await ImagePicker().pickImage(
        source: ImageSource.gallery,
        maxWidth: 600,
        maxHeight: 600,
        requestFullMetadata: false,
      );
      if (file == null) return;
      final bytes = await file.readAsBytes();
      final preview = await decodeImageFromList(bytes);
      preview.dispose();
      if (!context.mounted) return;
      onChanged(bytes);
    } catch (error) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Slika nije učitana. Izaberi drugu fotografiju."),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: "Izaberi profilnu fotografiju",
      child: InkWell(
        onTap: () => pickImage(context, onChanged),
        borderRadius: BorderRadius.circular(24),
        child: Stack(
          children: [
            Padding(
              padding: const EdgeInsets.all(8),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(24),
                child: SizedBox.square(
                  dimension: 104,
                  child: pickedImage == null
                      ? const ColoredBox(
                          color: AppColors.lightCardColor,
                          child: Icon(
                            Icons.person_rounded,
                            size: 72,
                            color: AppColors.lightPrimary,
                          ),
                        )
                      : Image.memory(pickedImage!, fit: BoxFit.cover),
                ),
              ),
            ),
            const Positioned(
              right: 0,
              top: 0,
              child: CircleAvatar(
                backgroundColor: AppColors.lightPrimary,
                radius: 18,
                child: Icon(
                  Icons.add_photo_alternate_outlined,
                  color: Colors.white,
                  size: 20,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
