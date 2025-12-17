import 'package:contact/Core/app_color.dart';
import 'package:contact/Core/app_images.dart';
import 'package:contact/Core/app_styles.dart';
import 'package:flutter/material.dart';

class ContactWidget extends StatelessWidget {
  const ContactWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16, vertical: 27),
      width: 177,
      height: 286,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: AppColor.gold,
      ),
      child: Column(
        children: [
          Stack(
            alignment: Alignment.bottomLeft,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
                child: Image.asset(
                  AppImages.textImage,
                  height: 170,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
              Container(
                margin: EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                padding: EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: AppColor.gold,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text("Leo Messi", style: AppStyles.fontStyleMedium14()),
              ),
            ],
          ),
          SizedBox(height: 16),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Column(
              children: [
                Row(
                  children: [
                    Icon(Icons.email),
                    Text(
                      "  leomessi.route@gmail.com",
                      style: AppStyles.fontStyleMedium10(),
                    ),
                  ],
                ),
                SizedBox(height: 8),
                Row(
                  children: [
                    Icon(Icons.phone),
                    SizedBox(width: 2),
                    Text(
                      "    +201666666666",
                      style: AppStyles.fontStyleMedium10(),
                    ),
                  ],
                ),
                SizedBox(height: 16),
                Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.red,
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.delete, color: Colors.white),
                      Text(
                        "  Delete",
                        style: AppStyles.fontStyleMedium10().copyWith(
                          color: AppColor.white,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
