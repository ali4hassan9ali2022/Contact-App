import 'dart:io';

import 'package:contact/Core/app_color.dart';
import 'package:contact/Core/app_images.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:lottie/lottie.dart';

class PickImage extends StatelessWidget {
  const PickImage({super.key, this.onTap, this.pickedImage});
  final Function()? onTap;
  final XFile? pickedImage;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 143,
        height: 146,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(28),
          border: Border.all(color: AppColor.gold),
        ),
        child: pickedImage == null
            ? Lottie.asset(AppImages.imagePicker, fit: BoxFit.cover)
            : ClipRRect(
                borderRadius: BorderRadius.circular(28),
                child: Image.file(
                  File(pickedImage!.path),
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Icon(
                      Icons.image_not_supported,
                      size: 50,
                      color: Colors.grey,
                    );
                  },
                ),
              ),
      ),
    );
  }
}
