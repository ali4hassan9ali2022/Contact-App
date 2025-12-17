import 'package:contact/Core/app_helper.dart';
import 'package:contact/Widgets/contact_widget.dart';
import 'package:flutter/material.dart';

class GridViewContact extends StatelessWidget {
  const GridViewContact({super.key, required this.onDelete});
  final Function(int index) onDelete;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 16, left: 16, right: 16),
      child: GridView.builder(
        itemCount: AppHelper.contacts.length,
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 16,
          crossAxisSpacing: 16,
          childAspectRatio: 177 / 286,
        ),
        itemBuilder: (context, index) {
          return ContactWidget(
            deleteOnTap: () {
              onDelete(index);
            },
            contactModel: AppHelper.contacts[index],
          );
        },
      ),
    );
  }
}
