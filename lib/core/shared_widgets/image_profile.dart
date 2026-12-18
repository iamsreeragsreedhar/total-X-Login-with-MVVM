import 'package:flutter/material.dart';
import 'dart:io';

class ImageProfile extends StatelessWidget {
  void Function()? ontap;
  File? selectedImage;

  ImageProfile({super.key, required this.ontap, this.selectedImage});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SizedBox(
          width: 110,
          height: 110,
          child: Stack(
            alignment: Alignment.center,
            children: [
              Container(
                width: 85,
                height: 80,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [Color(0xFF16C5EF), Color(0xFF1678F5)],
                  ),
                ),
                child: selectedImage != null
                    ? Image.file(selectedImage!, width: 85, height: 80, fit: BoxFit.cover)
                    : const Icon(Icons.person, size: 85, color: Color(0xFFEAF5FF)),
              ),

              Positioned(
                bottom: 3,
                child: GestureDetector(
                  onTap: ontap,
                  child: Container(
                    width: 85,
                    height: 30,
                    decoration: BoxDecoration(
                      color: const Color(0xFF164B92).withOpacity(0.85),
                      borderRadius: const BorderRadius.only(
                        bottomLeft: Radius.circular(50),
                        bottomRight: Radius.circular(50),
                      ),
                    ),
                    child: const Icon(Icons.camera_alt_outlined, color: Colors.white, size: 23),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
