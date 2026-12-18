import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/shared_widgets/common_text.dart';
import 'package:flutter_application_1/core/shared_widgets/cutom_textfield.dart';
import 'package:flutter_application_1/core/shared_widgets/image_picker.dart';
import 'package:flutter_application_1/core/shared_widgets/image_profile.dart';
import 'package:image_picker/image_picker.dart';

class AddUser extends StatefulWidget {
  const AddUser({super.key});

  @override
  State<AddUser> createState() => _AddUserState();
}

class _AddUserState extends State<AddUser> {
  @override
  final TextEditingController nameController = TextEditingController();
  final TextEditingController ageController = TextEditingController();
  File? selectedImage;
  final ImagePicker picker = ImagePicker();

  Future<void> pickImage() async {
    try {
      final XFile? image = await picker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 80,

        maxHeight: 80,
        maxWidth: 85,
      );

      if (image != null) {
        setState(() {
          selectedImage = File(image.path);
          print('Selected image path: ${selectedImage}');
        });
      }
    } catch (e) {
      debugPrint('Image picker error: $e');
    }
  }

  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Add a New User',
          style: TextStyle(fontWeight: FontWeight.w500, fontSize: 18),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ImageProfile(selectedImage: selectedImage, ontap: () => pickImage()),

            CommonText(
              text: "Name",
              tStyle: TextStyle(
                fontWeight: FontWeight.w500,
                color: const Color.fromARGB(255, 217, 209, 209),
              ),
            ),
            const SizedBox(height: 10),
            CustomTextField(controller: nameController, hint: 'Enter Name'),
            const SizedBox(height: 16),
            CommonText(
              text: "Phone number",
              tStyle: TextStyle(
                fontWeight: FontWeight.w500,
                color: const Color.fromARGB(255, 217, 209, 209),
              ),
            ),
            const SizedBox(height: 10),
            CustomTextField(
              controller: ageController,
              hint: 'Enter Phone Number',
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 32),

            Row(
              children: [
                ElevatedButton(onPressed: () {}, child: const Text('Cancel')),
                const SizedBox(width: 16),
                ElevatedButton(onPressed: () {}, child: const Text('Save')),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
