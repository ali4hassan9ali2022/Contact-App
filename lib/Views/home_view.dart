import 'package:contact/Core/app_color.dart';
import 'package:contact/Widgets/add_contact.dart';
import 'package:contact/Widgets/empty_list_widget.dart';
import 'package:flutter/material.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: AppColor.darkBlue,
      ),
      backgroundColor: AppColor.darkBlue,
      body: EmptyListWidget(),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showModalBottomSheet(
            backgroundColor: AppColor.darkBlue,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(40),
                topRight: Radius.circular(40),
              ),
            ),
            context: context,
            builder: (context) {
              return AddContact();
            },
          );
        },
        backgroundColor: AppColor.gold,
        child: Icon(Icons.add),
      ),
    );
  }
}
