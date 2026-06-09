import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/theme/app_colors.dart';
import '../data/models/response_models/profile_response_model.dart';
import '../view_models/lobby_view_model.dart';


class LobbyView extends StatefulWidget {
  const LobbyView({super.key});

  @override
  State<LobbyView> createState() => _LobbyViewState();
}

class _LobbyViewState extends State<LobbyView> {
  @override
  void initState() {
    super.initState();
    final lobbyVM = Provider.of<LobbyViewModel>(context, listen: false);
    lobbyVM.fetchLobbyUsers();
  }

  @override
  Widget build(BuildContext context) {
    final lobbyVM = Provider.of<LobbyViewModel>(context);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.darkBlue,
        iconTheme: const IconThemeData(color: Colors.white),
        centerTitle: true,
        title: const Text(
          'Lobby',
          style: TextStyle(
            fontWeight: FontWeight.w500,
            color: AppColors.white,
          ),
        ),
      ),
      body: SafeArea(
        child: lobbyVM.isLoading
            ? const Center(child: CircularProgressIndicator())
            : SingleChildScrollView(
          child: Column(
            children: [
              // ✅ Online Users
              if (lobbyVM.onlineUsers.isNotEmpty)
                ...lobbyVM.onlineUsers.map((user) {
                  final profile = lobbyVM.getProfile(user.userId!);
                  return _buildLobbyTile(profile, user);
                }),

              // ✅ Offline Users
              if (lobbyVM.offlineUsers.isNotEmpty)
                ...lobbyVM.offlineUsers.map((user) {
                  final profile = lobbyVM.getProfile(user.userId!);
                  return _buildLobbyTile(profile, user);
                }),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLobbyTile(
      ProfileResponseModel? profile, dynamic lobbyUser) {
    return ListTile(
      leading: Stack(
        children: [
          CircleAvatar(
            radius: 26,
            backgroundImage: profile?.avatar != null
                ? NetworkImage(profile!.avatar!)
                : const AssetImage('assets/avatar_placeholder.png')
            as ImageProvider,
          ),
          if (lobbyUser.isOnline == true)
            Positioned(
              bottom: 0,
              right: 0,
              child: Container(
                width: 12,
                height: 12,
                decoration: BoxDecoration(
                  color: Colors.green,
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white, width: 2),
                ),
              ),
            ),
        ],
      ),
      title: Text(profile?.name ?? 'Unknown'),
      subtitle: Text(lobbyUser.isOnline == true ? 'Online' : 'Offline'),
      onTap: () {
        // Navigate to chat or profile
      },
    );
  }
}
