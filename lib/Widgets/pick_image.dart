import 'package:contact/Core/app_color.dart';
import 'package:contact/Core/app_images.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class PickImage extends StatelessWidget {
  const PickImage({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 143,
      height: 146,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: AppColor.gold),
      ),
      child: Lottie.asset(AppImages.imagePicker, fit: BoxFit.cover),
    );
  }
}