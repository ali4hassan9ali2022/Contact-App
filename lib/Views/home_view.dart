import 'package:contact/Core/app_color.dart';
import 'package:contact/Core/app_images.dart';
import 'package:contact/Widgets/add_contact.dart';
import 'package:contact/Widgets/grid_view_contact.dart';
import 'package:flutter/material.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: AppColor.darkBlue,
        title: Image.asset(AppImages.logo, height: 40),
      ),
      backgroundColor: AppColor.darkBlue,
      body: GridViewContact(),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showModalBottomSheet(
            isScrollControlled: true,
            backgroundColor: AppColor.darkBlue,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(40),
                topRight: Radius.circular(40),
              ),
            ),
            context: context,
            builder: (context) {
              return Padding(
                padding: EdgeInsets.only(
                  right: 18,
                  left: 18,
                  bottom: MediaQuery.of(context).viewInsets.bottom,
                ),
                child: SingleChildScrollView(child: AddContact()),
              );
            },
          );
        },
        backgroundColor: AppColor.gold,
        child: Icon(Icons.add),
      ),
    );
  }
}
