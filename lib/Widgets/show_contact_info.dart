import 'package:contact/Widgets/info_widgets.dart';
import 'package:contact/Widgets/pick_image.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class ShowContactInfo extends StatelessWidget {
  const ShowContactInfo({
    super.key,
    required this.onTap,
    required this.pickedImage,
    required this.nameController,
    required this.emailController,
    required this.phoneController,
  });

  final Function()? onTap;
  final XFile? pickedImage;
  final TextEditingController nameController;
  final TextEditingController emailController;
  final TextEditingController phoneController;

  @override
  Widget build(BuildContext context) {
    return Row(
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
    );
  }
}
