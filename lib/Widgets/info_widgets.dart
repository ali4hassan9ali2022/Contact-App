import 'package:contact/Core/app_color.dart';
import 'package:contact/Core/app_styles.dart';
import 'package:flutter/material.dart';

class InfoWidget extends StatelessWidget {
  const InfoWidget({super.key, required this.hintText});
  final String hintText;
  @override
  Widget build(BuildContext context) {
    return TextFormField(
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
