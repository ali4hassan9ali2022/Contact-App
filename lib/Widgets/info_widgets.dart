import 'package:contact/Core/app_color.dart';
import 'package:contact/Core/app_styles.dart';
import 'package:flutter/material.dart';

class InfoWidget extends StatelessWidget {
  const InfoWidget({super.key, required this.hintText, this.controller});
  final String hintText;
  final TextEditingController? controller;
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      style: AppStyles.fontStyleMedium16(),
      readOnly: true,
      decoration: InputDecoration(
        hintText: hintText,
        hintStyle: AppStyles.fontStyleMedium16(),
        border: UnderlineInputBorder(
          borderSide: BorderSide(color: AppColor.gold),
        ),
        focusedBorder: UnderlineInputBorder(
          borderSide: BorderSide(color: AppColor.gold),
        ),
        enabledBorder: UnderlineInputBorder(
          borderSide: BorderSide(color: AppColor.gold),
        ),
      ),
    );
  }
}
