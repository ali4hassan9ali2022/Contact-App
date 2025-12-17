import 'package:contact/Core/app_color.dart';
import 'package:contact/Core/app_styles.dart';
import 'package:flutter/material.dart';

class CustomTextField extends StatelessWidget {
  const CustomTextField({super.key, required this.hintText});
  final String hintText;
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      style: AppStyles.fontStyleRegular16(),
      decoration: InputDecoration(
        hintText: hintText,
        hintStyle: AppStyles.fontStyleRegular16(),
        border: outlineInputBorder(),
        enabledBorder: outlineInputBorder(),
        focusedBorder: outlineInputBorder(),
      ),
    );
  }

  OutlineInputBorder outlineInputBorder() {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: BorderSide(color: AppColor.gold),
    );
  }
}
