import 'package:contact/Core/app_images.dart';
import 'package:contact/Core/app_styles.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class EmptyListWidget extends StatelessWidget {
  const EmptyListWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Lottie.asset(AppImages.emptyList),
        Text(
          "There is No Contacts Added Here",
          style: AppStyles.fontStyleMedium20(),
        ),
      ],
    );
  }
}
