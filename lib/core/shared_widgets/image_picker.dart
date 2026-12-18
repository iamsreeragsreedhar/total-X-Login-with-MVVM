import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class ProfileImagePicker extends StatefulWidget {
  const ProfileImagePicker({super.key});

  @override
  State<ProfileImagePicker> createState() => _ProfileImagePickerState();
}

class _ProfileImagePickerState extends State<ProfileImagePicker> {
  File? selectedImage;
  final ImagePicker picker = ImagePicker();

  Future<void> pickImage() async {
    try {
      final XFile? image = await picker.pickImage(source: ImageSource.gallery, imageQuality: 80);

      if (image != null) {
        setState(() {
          selectedImage = File(image.path);
        });
      }
    } catch (e) {
      debugPrint('Image picker error: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: pickImage,
      child: SizedBox(
        width: 110,
        height: 110,
        child: Stack(
          children: [
            ClipOval(
              child: Container(
                width: 100,
                height: 100,
                decoration: const BoxDecoration(
                  gradient: LinearGradient(colors: [Color(0xFF12C5F2), Color(0xFF1675F5)]),
                ),
                child: selectedImage != null
                    ? Image.file(selectedImage!, width: 100, height: 100, fit: BoxFit.cover)
                    : const Icon(Icons.person, size: 85, color: Colors.white),
              ),
            ),

            // Camera icon
            Positioned(
              bottom: 10,
              left: 0,
              child: Container(
                width: 100,
                height: 30,
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.45),
                  borderRadius: const BorderRadius.vertical(bottom: Radius.circular(50)),
                ),
                child: const Icon(Icons.camera_alt_outlined, color: Colors.white, size: 23),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
