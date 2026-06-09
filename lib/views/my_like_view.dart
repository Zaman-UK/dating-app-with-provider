import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../core/theme/app_colors.dart';
import '../view_models/my_like_view_model.dart';

class MyLikesView extends StatelessWidget {
  const MyLikesView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.darkBlue,
        iconTheme: const IconThemeData(color: Colors.white),
        centerTitle: true,
        title: const Text(
          'My Likes',
          style: TextStyle(fontWeight: FontWeight.w500, color: AppColors.white),
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: Consumer<MyLikesViewModel>(
                builder: (context, vm, _) {
                  if (vm.isLoading) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  if (vm.likesList.isEmpty) {
                    return const Center(child: Text("No likes yet"));
                  }

                  return ListView.separated(
                    padding: const EdgeInsets.all(12),
                    itemCount: vm.likesList.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 12),
                    itemBuilder: (context, index) {
                      final user = vm.likesList[index];

                      return ListTile(
                        leading: CircleAvatar(
                          radius: 26,
                          backgroundImage: user.avatar != null
                              ? NetworkImage(user.avatar!)
                              : const AssetImage(
                                      'assets/avatar_placeholder.png',
                                    )
                                    as ImageProvider,
                        ),
                        title: Text(
                          user.name ?? 'User',
                          style: const TextStyle(fontWeight: FontWeight.w600),
                        ),
                        onTap: () {
                          // TODO: Navigate to profile or chat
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
