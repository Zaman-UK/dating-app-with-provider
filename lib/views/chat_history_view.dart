import 'package:dating_app/widgets/app_loader_indicator_widget.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../core/theme/app_colors.dart';
import '../view_models/chat_history_view_model.dart';
import '../view_models/profile_view_model.dart';

class ChatHistoryView extends StatelessWidget {
  const ChatHistoryView({super.key});

  @override
  Widget build(BuildContext context) {
    final chatVm = Provider.of<ChatHistoryViewModel>(context, listen: false);
    final profileVm = Provider.of<ProfileViewModel>(context, listen: false);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.darkBlue,
        iconTheme: const IconThemeData(color: Colors.white),
        centerTitle: true,
        title: const Text(
          'Chat',
          style: TextStyle(fontWeight: FontWeight.w500, color: AppColors.white),
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: Consumer<ChatHistoryViewModel>(
                builder: (context, vm, _) {
                  if (vm.isLoading) {
                    return Center(
                      child: AppSpinKitLoader(type: AppLoaderType.squareCircle),
                    );
                  }

                  if (vm.chatList.isEmpty) {
                    return const Center(child: Text("No chats yet"));
                  }

                  return ListView.separated(
                    padding: const EdgeInsets.all(12),
                    itemCount: vm.chatList.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 12),
                    itemBuilder: (context, index) {
                      final chat = vm.chatList[index];
                      final isOnline = chat.isOnline;
                      final avatarUrl = chat.avatar ?? '';
                      final name = chat.name;

                      return ListTile(
                        leading: Stack(
                          children: [
                            CircleAvatar(
                              radius: 26,
                              backgroundImage: avatarUrl.isNotEmpty
                                  ? NetworkImage(avatarUrl)
                                  : const AssetImage(
                                          'assets/avatar_placeholder.png',
                                        )
                                        as ImageProvider,
                            ),
                            Positioned(
                              bottom: 0,
                              right: 0,
                              child: Container(
                                width: 12,
                                height: 12,
                                decoration: BoxDecoration(
                                  color: isOnline ? Colors.green : Colors.grey,
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: Colors.white,
                                    width: 2,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                        title: Text(
                          name,
                          style: const TextStyle(fontWeight: FontWeight.w600),
                        ),
                        subtitle: Text(
                          chat.lastMessage ?? '',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        onTap: () {
                          // TODO: Navigate to chat screen
                        },
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
