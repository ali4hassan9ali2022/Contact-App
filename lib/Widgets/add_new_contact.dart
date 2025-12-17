import 'package:contact/Core/app_color.dart';
import 'package:contact/Core/app_styles.dart';
import 'package:flutter/material.dart';

class AddNewContact extends StatelessWidget {
  const AddNewContact({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 60,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: AppColor.gold,
      ),
      child: Center(
        child: Text("Enter user", style: AppStyles.fontStyleRegular20()),
      ),
    );
  }
}
