import 'package:contact/Widgets/add_new_contact.dart';
import 'package:contact/Widgets/custom_text_field.dart';
import 'package:contact/Widgets/info_widgets.dart';
import 'package:contact/Widgets/pick_image.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class AddContact extends StatelessWidget {
  const AddContact({
    super.key,
    this.onTap,
    this.pickedImage,
    required this.nameController,
    required this.emailController,
    required this.phoneController,
    this.addNewContact,
  });
  final Function()? onTap;
  final TextEditingController nameController;
  final TextEditingController emailController;
  final TextEditingController phoneController;
  final XFile? pickedImage;
  final Function()? addNewContact;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(height: 18),
        Row(
          children: [
            PickImage(onTap: onTap, pickedImage: pickedImage),
            SizedBox(width: 10),
            Expanded(
              child: Column(
                children: [
                  InfoWidget(hintText: "User Name", controller: nameController),
                  InfoWidget(
                    hintText: "example@email.com",
                    controller: emailController,
                  ),
                  InfoWidget(
                    hintText: "+200000000000",
                    controller: phoneController,
                  ),
                ],
              ),
            ),
          ],
        ),
        SizedBox(height: 16),
        CustomTextField(
          hintText: "Enter User Name",
          controller: nameController,
        ),
        SizedBox(height: 9),
        CustomTextField(
          hintText: "Enter User Email",
          controller: emailController,
        ),
        SizedBox(height: 9),
        CustomTextField(
          hintText: "Enter User Phone",
          controller: phoneController,
        ),
        SizedBox(height: 16),
        GestureDetector(onTap: addNewContact, child: AddNewContact()),
        SizedBox(height: 50),
      ],
    );
  }
}
