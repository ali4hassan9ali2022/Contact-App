import 'package:contact/Core/app_color.dart';
import 'package:flutter/material.dart';

class FloatingActionButtonWidget extends StatelessWidget {
  const FloatingActionButtonWidget({super.key, required this.addContactWidget});
  final Widget addContactWidget;
  @override
  Widget build(BuildContext context) {
    return FloatingActionButton(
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
              child: SingleChildScrollView(child: addContactWidget),
            );
          },
        );
      },
      backgroundColor: AppColor.gold,
      child: Icon(Icons.add),
    );
  }
}
