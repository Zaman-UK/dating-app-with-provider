import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/theme/app_colors.dart';
import '../data/models/response_models/profile_response_model.dart';
import '../view_models/auth_view_model.dart';
import '../view_models/live_view_model.dart';
import '../view_models/profile_view_model.dart';

class LiveView extends StatefulWidget {
  const LiveView({super.key});

  @override
  State<LiveView> createState() => _LiveViewState();
}

class _LiveViewState extends State<LiveView> {
  @override
  void initState() {
    super.initState();
    final liveVM = Provider.of<LiveViewModel>(context, listen: false);
    liveVM.loadLiveUsers();
  }

  @override
  Widget build(BuildContext context) {
    final liveVM = Provider.of<LiveViewModel>(context);
    final profileVM = Provider.of<ProfileViewModel>(context, listen: false);
    final authVM = Provider.of<AuthViewModel>(context, listen: false);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.darkBlue,
        iconTheme: const IconThemeData(color: Colors.white),
        centerTitle: true,
        title: Text(
          'Live',
          style: TextStyle(fontWeight: FontWeight.w500, color: AppColors.white),
        ),
      ),
      body: SafeArea(
        child: liveVM.isLoading
            ? const Center(child: CircularProgressIndicator())
            : ListView.builder(
                itemCount: liveVM.liveUsers.length,
                itemBuilder: (context, index) {
                  final liveUser = liveVM.liveUsers[index];

                  // Get profile info

                  // Use FutureBuilder for the profile
                  return FutureBuilder<ProfileResponseModel?>(
                    future: profileVM.getProfileByUserId(
                      liveUser.userId!,
                      authVM.currentUser!.jwtToken!,
                    ),
                    builder: (context, snapshot) {
                      if (!snapshot.hasData) {
                        return const ListTile(
                          leading: CircleAvatar(
                            radius: 26,
                            backgroundColor: Colors.grey,
                          ),
                          title: Text('Loading...'),
                        );
                      }

                      final profile = snapshot.data!;

                      return ListTile(
                        leading: CircleAvatar(
                          radius: 26,
                          backgroundImage: profile.avatar != null
                              ? NetworkImage(profile.avatar!)
                              : const AssetImage(
                                      'assets/avatar_placeholder.png',
                                    )
                                    as ImageProvider,
                        ),
                        title: Text(profile.name ?? 'Unknown'),
                        subtitle: Text(liveUser.title ?? ''),
                        trailing: liveUser.isOnline == true
                            ? const Icon(
                                Icons.circle,
                                color: Colors.green,
                                size: 12,
                              )
                            : const Icon(
                                Icons.circle,
                                color: Colors.grey,
                                size: 12,
                              ),
                        onTap: () {
                          // Navigate to live stream
                        },
                      );
                    },
                  );
                },
              ),
      ),
    );
  }
}
