import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../app/routes.dart';
import '../core/theme/app_colors.dart';
import '../view_models/auth_view_model.dart';
import '../view_models/avatar_view_model.dart';
import '../view_models/profile_view_model.dart';
import '../widgets/profile_read_only.dart';

class ProfileView extends StatefulWidget {
  const ProfileView({super.key});

  @override
  State<ProfileView> createState() => _ProfileViewState();
}

class _ProfileViewState extends State<ProfileView> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final authVM = context.read<AuthViewModel>();
      final profileVM = context.read<ProfileViewModel>();

      // Ensure currentUser is loaded
      if (authVM.currentUser == null) {
        await authVM.tryAutoLogin();
      }

      final userId = authVM.currentUser?.userId;
      final token = authVM.currentUser?.jwtToken;

      // Fetch profile if userId and token are available
      if (userId != null && token != null) {
        await profileVM.fetchProfile();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final profileVM = context.watch<ProfileViewModel>();
    final avatarVM = context.watch<AvatarViewModel>();
    final authVM = context.read<AuthViewModel>();
    final profile = profileVM.profile;

    return Scaffold(
      appBar: AppBar(
        actions: [
          IconButton(
            onPressed: () async {
              await authVM.logout();
              Navigator.pushReplacementNamed(context, AppRoutes.login);
            },
            icon: const Icon(Icons.logout),
          ),
        ],
        backgroundColor: AppColors.darkBlue,
        iconTheme: const IconThemeData(color: Colors.white),
        centerTitle: true,
        title: const Text(
          'Profile',
          style: TextStyle(fontWeight: FontWeight.w500, color: AppColors.white),
        ),
      ),
      body: SafeArea(
        child: profileVM.isLoading
            ? const Center(child: CircularProgressIndicator())
            : profile == null
            ? const Center(child: Text('No profile found'))
            : SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Avatar
                    Center(
                      child: GestureDetector(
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
                    ),

                    const SizedBox(height: 20),

                    // Profile fields (read-only)
                    ReadOnlyRowWidget(title: 'Email', value: profile.email),
                    ReadOnlyRowWidget(title: 'Phone', value: profile.phone),
                    ReadOnlyRowWidget(title: 'Gender', value: profile.gender),
                    ReadOnlyRowWidget(title: 'Height', value: profile.height),
                    ReadOnlyRowWidget(
                      title: 'Country',
                      value: profile.countryCode,
                    ),
                    ReadOnlyRowWidget(
                      title: 'Interested',
                      value: profile.interested,
                    ),
                    ReadOnlyRowWidget(title: 'Hobbies', value: profile.hobbies),
                    ReadOnlyRowWidget(title: 'Bio', value: profile.bio),
                  ],
                ),
              ),
      ),
    );
  }
}
