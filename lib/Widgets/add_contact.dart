import 'package:contact/Widgets/add_new_contact.dart';
import 'package:contact/Widgets/custom_text_field.dart';
import 'package:contact/Widgets/info_widgets.dart';
import 'package:contact/Widgets/pick_image.dart';
import 'package:flutter/material.dart';

class AddContact extends StatelessWidget {
  const AddContact({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(height: 18),
        Row(
          children: [
            PickImage(),
            SizedBox(width: 10),
            Expanded(
              child: Column(
                children: [
                  InfoWidget(hintText: "User Name"),
                  InfoWidget(hintText: "example@email.com"),
                  InfoWidget(hintText: "+200000000000"),
                ],
              ),
            ),
          ],
        ),
        SizedBox(height: 16),
        CustomTextField(hintText: "Enter User Name"),
        SizedBox(height: 9),
        CustomTextField(hintText: "Enter User Email"),
        SizedBox(height: 9),
        CustomTextField(hintText: "Enter User Phone"),
        SizedBox(height: 16),
        AddNewContact(),
        SizedBox(height: 50),
      ],
    );
  }
}
