import 'package:contact/Core/app_color.dart';
import 'package:flutter/material.dart';

abstract final class AppStyles {
  static TextStyle fontStyleMedium20() {
    return TextStyle(
      fontSize: 20,
      fontWeight: FontWeight.w500,
      color: AppColor.gold,
    );
  }
  static TextStyle fontStyleMedium16() {
    return TextStyle(
      fontSize: 16,
      fontWeight: FontWeight.w500,
      color: AppColor.gold,
    );
  }
  static TextStyle fontStyleMedium14() {
    return TextStyle(
      fontSize: 14,
      fontWeight: FontWeight.w500,
      color: AppColor.darkBlue,
    );
  }
  static TextStyle fontStyleMedium10() {
    return TextStyle(
      fontSize: 10,
      fontWeight: FontWeight.w500,
      color: AppColor.darkBlue,
    );
  }
  static TextStyle fontStyleRegular16() {
    return TextStyle(
      fontSize: 16,
      fontWeight: FontWeight.w400,
      color: AppColor.lightBlue,
    );
  }
  static TextStyle fontStyleRegular20() {
    return TextStyle(
      fontSize: 20,
      fontWeight: FontWeight.w400,
      color: AppColor.darkBlue,
    );
  }
}