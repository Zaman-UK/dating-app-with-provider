import 'package:dating_app/widgets/elevated_button_widget.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../core/theme/app_colors.dart';
import '../view_models/avatar_view_model.dart';
import '../view_models/profile_registration_view_model.dart';
import '../widgets/text_field_widget.dart';
import '../app/routes.dart';
import '../core/utils/error_handler.dart';

class ProfileRegisterView extends StatelessWidget {
  const ProfileRegisterView({super.key});

  @override
  Widget build(BuildContext context) {
    final registerVM = context.watch<ProfileRegisterViewModel>();
    final avatarVM = context.watch<AvatarViewModel>();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.darkBlue,
        iconTheme: const IconThemeData(color: Colors.white),
        centerTitle: true,
        title: const Text(
          'Complete Profile',
          style: TextStyle(fontWeight: FontWeight.w500, color: AppColors.white),
        ),
      ),
      body: registerVM.isLoading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  GestureDetector(
                    onTap: () async {
                      final url = await avatarVM.pickAndUploadAvatar();
                      if (url != null) {
                        debugPrint("Avatar Uploaded: $url");
                      }
                    },
                    child: CircleAvatar(
                      radius: 50,
                      backgroundColor: Colors.grey[300],
                      backgroundImage: avatarVM.currentAvatarUrl != null
                          ? NetworkImage(avatarVM.currentAvatarUrl!)
                          : null,
                      child: avatarVM.isUploading
                          ? CircularProgressIndicator()
                          : avatarVM.currentAvatarUrl == null
                          ? Icon(Icons.camera_alt)
                          : null,
                    ),
                  ),

                  const SizedBox(height: 10),
                  TextFieldWidget(
                    labelText: "Name",
                    controller: registerVM.nameController,
                  ),
                  const SizedBox(height: 10),
                  TextFieldWidget(
                    labelText: "Last Name",
                    controller: registerVM.lastNameController,
                  ),
                  const SizedBox(height: 10),
                  TextFieldWidget(
                    labelText: "email",
                    controller: registerVM.emailController,
                  ),

                  const SizedBox(height: 10),
                  TextFieldWidget(
                    labelText: "Gender",
                    controller: registerVM.genderController,
                  ),
                  const SizedBox(height: 10),
                  TextFieldWidget(
                    labelText: "Phone",
                    controller: registerVM.phoneController,
                  ),
                  const SizedBox(height: 10),
                  TextFieldWidget(
                    labelText: "Height",
                    controller: registerVM.heightController,
                  ),
                  const SizedBox(height: 10),
                  TextFieldWidget(
                    labelText: "Country",
                    controller: registerVM.countryController,
                  ),
                  const SizedBox(height: 10),
                  TextFieldWidget(
                    labelText: "Interested",
                    controller: registerVM.interestedController,
                  ),
                  const SizedBox(height: 10),
                  TextFieldWidget(
                    labelText: "Hobbies",
                    controller: registerVM.hobbiesController,
                  ),
                  const SizedBox(height: 10),
                  TextFieldWidget(
                    labelText: "Bio",
                    controller: registerVM.bioController,
                  ),
                  const SizedBox(height: 10),
                  TextFieldWidget(
                    labelText: 'Date of birth',
                    controller: registerVM.dateOfBirthController,
                  ),

                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButtonWidget(
                          onPressed: () async {
                            final success = await registerVM.registerProfile();
                            if (success) {
                              Navigator.pushReplacementNamed(
                                context,
                                AppRoutes.home,
                              );
                            } else {
                              ErrorHandler.showError(
                                context,
                                registerVM.error ?? 'Failed to save profile',
                              );
                            }
                          },
                          text: 'Save Profile',
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
    );
  }
}
