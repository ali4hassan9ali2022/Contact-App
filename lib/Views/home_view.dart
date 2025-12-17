import 'dart:developer';

import 'package:contact/Core/app_color.dart';
import 'package:contact/Core/app_helper.dart';
import 'package:contact/Core/app_images.dart';
import 'package:contact/Model/contact_model.dart';
import 'package:contact/Widgets/add_contact.dart';
import 'package:contact/Widgets/empty_list_widget.dart';
import 'package:contact/Widgets/floating_action_button_widget.dart';
import 'package:contact/Widgets/grid_view_contact.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  XFile? pickedImage;
  TextEditingController nameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController phoneController = TextEditingController();
  Future<void> selectImage() async {
    final ImagePicker picker = ImagePicker();
    final XFile? image = await picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      setState(() {
        pickedImage = image;
      });
    }
  }

  void addNewContact() {
    if (nameController.text.isNotEmpty &&
        emailController.text.isNotEmpty &&
        phoneController.text.isNotEmpty &&
        pickedImage != null) {
      setState(() {
        AppHelper.contacts.add(
          ContactModel(
            name: nameController.text,
            email: emailController.text,
            phone: phoneController.text,
            image: pickedImage!.path,
          ),
        );
        nameController.clear();
        emailController.clear();
        phoneController.clear();
        pickedImage = null;
      });
      Navigator.of(context).pop();
    }
  }

  late Container container;
  @override
  void initState() {
    container = Container();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: AppColor.darkBlue,
        title: Image.asset(AppImages.logo, height: 40),
      ),
      backgroundColor: AppColor.darkBlue,
      body: AppHelper.contacts.isEmpty ? EmptyListWidget() : GridViewContact(),
      floatingActionButton: AppHelper.contacts.isEmpty
          ? FloatingActionButtonWidget(
              addContactWidget: AddContact(
                addNewContact: () {
                  addNewContact();
                  log(AppHelper.contacts.length.toString());
                },
                nameController: nameController,
                emailController: emailController,
                phoneController: phoneController,
                onTap: () async {
                  await selectImage();
                },
                pickedImage: pickedImage,
              ),
            )
          : Column(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                FloatingActionButton(
                  onPressed: () {
                    setState(() {
                      AppHelper.contacts.removeLast();
                    });
                  },
                  backgroundColor: Colors.red,
                  child: Icon(Icons.delete, color: Colors.white),
                ),
                SizedBox(height: 8),
                FloatingActionButtonWidget(
                  addContactWidget: AddContact(
                    addNewContact: () {
                      addNewContact();
                      log(AppHelper.contacts.length.toString());
                    },
                    nameController: nameController,
                    emailController: emailController,
                    phoneController: phoneController,
                    onTap: () async {
                      await selectImage();
                    },
                    pickedImage: pickedImage,
                  ),
                ),
              ],
            ),
    );
  }
}
