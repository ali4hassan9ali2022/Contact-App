import 'package:contact/Widgets/add_new_contact.dart';
import 'package:contact/Widgets/custom_text_field.dart';
import 'package:contact/Widgets/show_contact_info.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class AddContact extends StatelessWidget {
  const AddContact({
    super.key,
    required this.pickedImage,
    required this.onPickImage,
    required this.nameController,
    required this.emailController,
    required this.phoneController,
    this.addNewContact,
  });

  final XFile? pickedImage;
  final VoidCallback onPickImage;
  final TextEditingController nameController;
  final TextEditingController emailController;
  final TextEditingController phoneController;
  final VoidCallback? addNewContact;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: 18),

        ShowContactInfo(
          onTap: onPickImage,
          pickedImage: pickedImage,
          nameController: nameController,
          emailController: emailController,
          phoneController: phoneController,
        ),

        const SizedBox(height: 16),

        CustomTextField(
          hintText: "Enter User Name",
          controller: nameController,
          keyboardType: TextInputType.name,
        ),
        const SizedBox(height: 9),

        CustomTextField(
          hintText: "Enter User Email",
          controller: emailController,
          keyboardType: TextInputType.emailAddress,
        ),
        const SizedBox(height: 9),

        CustomTextField(
          hintText: "Enter User Phone",
          keyboardType: TextInputType.phone,
          controller: phoneController,
        ),

        const SizedBox(height: 16),

        GestureDetector(onTap: addNewContact, child: AddNewContact()),

        const SizedBox(height: 50),
      ],
    );
  }
}
