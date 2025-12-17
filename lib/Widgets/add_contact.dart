import 'package:contact/Widgets/info_widgets.dart';
import 'package:contact/Widgets/pick_image.dart';
import 'package:flutter/material.dart';


class AddContact extends StatelessWidget {
  const AddContact({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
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
          SizedBox(height: 16,),
          TextFormField(

          ),
        ],
      ),
    );
  }
}




