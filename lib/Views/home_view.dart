import 'dart:developer';

import 'package:contact/Core/app_color.dart';
import 'package:contact/Core/app_helper.dart';
import 'package:contact/Core/app_images.dart';
import 'package:contact/Model/contact_model.dart';
import 'package:contact/Widgets/add_contact.dart';
import 'package:contact/Widgets/empty_list_widget.dart';
import 'package:contact/Widgets/grid_view_contact.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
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

  //! Function Add New Contact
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
      GoRouter.of(context).pop();
    } else {
      GoRouter.of(context).pop();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Please fill all fields and select an image")),
      );
    }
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
      body: AppHelper.contacts.isEmpty
          ? EmptyListWidget()
          : GridViewContact(
              onDelete: (index) {
                setState(() {
                  AppHelper.contacts.removeAt(index);
                });
              },
            ),
      floatingActionButton: AppHelper.contacts.isEmpty
          ? buildFloatingAction()
          : Column(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                FloatingActionButton(
                  //! Delete Last Contact
                  onPressed: () {
                    setState(() {
                      AppHelper.contacts.removeLast();
                    });
                  },
                  backgroundColor: Colors.red,
                  child: Icon(Icons.delete, color: Colors.white),
                ),
                SizedBox(height: 8),
                AppHelper.contacts.length <= 5
                    ? buildFloatingAction()
                    : SizedBox(),
              ],
            ),
    );
  }

  buildFloatingAction() {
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
            return StatefulBuilder(
              builder: (context, setStateSheet) {
                return Padding(
                  padding: EdgeInsets.only(
                    right: 18,
                    left: 18,
                    bottom: MediaQuery.of(context).viewInsets.bottom,
                  ),
                  child: SingleChildScrollView(
                    child: AddContact(
                      addNewContact: () {
                        addNewContact();
                        log(AppHelper.contacts.length.toString());
                      },
                      nameController: nameController,
                      emailController: emailController,
                      phoneController: phoneController,
                      onPickImage: () async {
                        await selectImage();
                        setStateSheet(() {});
                      },
                      pickedImage: pickedImage,
                    ),
                  ),
                );
              },
            );
          },
        );
      },
      backgroundColor: AppColor.gold,
      child: Icon(Icons.add),
    );
  }
}
