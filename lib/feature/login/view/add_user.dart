import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/shared_widgets/common_text.dart';
import 'package:flutter_application_1/core/shared_widgets/cutom_textfield.dart';
import 'package:flutter_application_1/core/shared_widgets/image_profile.dart';
import 'package:flutter_application_1/core/shared_widgets/snackbar.dart';
import 'package:flutter_application_1/feature/login/viewmodel/auth_bloc/auth/auth_bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';

class AddUser extends StatefulWidget {
  const AddUser({super.key});

  @override
  State<AddUser> createState() => _AddUserState();
}

class _AddUserState extends State<AddUser> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController ageController = TextEditingController();
  final TextEditingController phoneNumberController = TextEditingController();
  File? selectedImage;
  final ImagePicker picker = ImagePicker();

  @override
  void dispose() {
    nameController.dispose();
    ageController.dispose();
    phoneNumberController.dispose();
    super.dispose();
  }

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
          debugPrint('Selected image path: $selectedImage');
        });
      }
    } catch (e) {
      debugPrint('Image picker error: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthBloc, AuthState>(
      listener: (context, state) {
        if (state.loadingStatus == AuthLoadingStatus.success) {
          AppSnackbar.success(context, 'User details saved successfully');
          context.go('/home');
        } else if (state.loadingStatus == AuthLoadingStatus.error) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(const SnackBar(content: Text('Failed to save user details')));
        }
      },
      builder: (context, state) {
        final isLoading = state.loadingStatus == AuthLoadingStatus.loading;

        return Stack(
          children: [
            Scaffold(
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
                    ImageProfile(
                      selectedImage: selectedImage,
                      ontap: isLoading ? () {} : () => pickImage(),
                    ),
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
                      controller: phoneNumberController,
                      hint: 'Enter Phone Number',
                      keyboardType: TextInputType.number,
                    ),
                    const SizedBox(height: 10),
                    CommonText(
                      text: "Age",
                      tStyle: TextStyle(
                        fontWeight: FontWeight.w500,
                        color: const Color.fromARGB(255, 217, 209, 209),
                      ),
                    ),
                    CustomTextField(
                      controller: ageController,
                      hint: 'Enter Age',
                      keyboardType: TextInputType.number,
                    ),
                    const SizedBox(height: 32),
                    Row(
                      children: [
                        ElevatedButton(
                          onPressed: isLoading ? null : () => context.pop(),
                          child: const Text('Cancel'),
                        ),
                        const SizedBox(width: 16),
                        ElevatedButton(
                          onPressed: isLoading
                              ? null
                              : () {
                                  context.read<AuthBloc>().add(
                                    AuthEvent.addUserdetails(
                                      nameController.text,
                                      phoneNumberController.text,
                                      ageController.text.isNotEmpty
                                          ? int.parse(ageController.text)
                                          : 0,
                                      selectedImage,
                                    ),
                                  );
                                },
                          child: const Text('Save'),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            if (isLoading)
              Positioned.fill(
                child: ColoredBox(
                  color: Colors.black.withValues(alpha: 0.45),
                  child: Center(
                    child: LoadingAnimationWidget.twistingDots(
                      leftDotColor: const Color.fromARGB(255, 12, 12, 12),
                      rightDotColor: const Color.fromARGB(255, 88, 79, 190),
                      size: 50,
                    ),
                  ),
                ),
              ),
          ],
        );
      },
    );
  }
}
