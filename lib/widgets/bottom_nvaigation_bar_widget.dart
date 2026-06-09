import 'package:dating_app/app/routes.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:stylish_bottom_bar/stylish_bottom_bar.dart';

import '../view_models/bottom_navigation_bar_view_model.dart';

class BottomNavBarWidget extends StatelessWidget {
  const BottomNavBarWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final bottomVm = context.watch<BottomNavProvider>();

    return StylishBottomBar(
      backgroundColor: Colors.blue,
      option: BubbleBarOptions(
        barStyle: BubbleBarStyle.horizontal,
        bubbleFillStyle: BubbleFillStyle.fill,
        opacity: 0.3,
      ),
      items: [
        BottomBarItem(
          icon: const Icon(Icons.people_outline, color: Colors.white),
          title: const Text('Lobby'),
          backgroundColor: Colors.orange,
          selectedIcon: const Icon(Icons.people),
        ),
        BottomBarItem(
          icon: const Icon(Icons.live_tv, color: Colors.white),
          title: const Text('Live'),
          backgroundColor: Colors.orange,
          selectedIcon: const Icon(Icons.person),
        ),
        BottomBarItem(
          icon: const Icon(Icons.copy_sharp, color: Colors.white),
          title: const Text('Match'),
          backgroundColor: Colors.orange,
          selectedIcon: const Icon(Icons.copy_sharp),
        ),
        BottomBarItem(
          icon: const Icon(
            Icons.chat_bubble_outline_sharp,
            color: Colors.white,
          ),
          title: const Text('Chat'),
          backgroundColor: Colors.orange,
          selectedIcon: const Icon(Icons.chat_bubble),
        ),

        BottomBarItem(
          icon: const Icon(Icons.heart_broken, color: Colors.white),
          title: const Text('My like'),
          backgroundColor: Colors.orange,
          selectedIcon: const Icon(Icons.heart_broken),
        ),
      ],
      fabLocation: StylishBarFabLocation.end,
      hasNotch: true,
      currentIndex: bottomVm.currentIndex,
      onTap: (index) async {
        bottomVm.setIndex(index);

        switch (index) {
          case 0:
            if (ModalRoute.of(context)?.settings.name != AppRoutes.lobbyView) {
              Navigator.pushNamed(context, AppRoutes.lobbyView);
            }
            break;

          case 1:
            if (ModalRoute.of(context)?.settings.name != AppRoutes.liveView) {
              Navigator.pushNamed(context, AppRoutes.liveView);
            }
            break;

          case 2:
            if (ModalRoute.of(context)?.settings.name != AppRoutes.matchView) {
              Navigator.pushNamed(context, AppRoutes.matchView);
            }
            break;

          case 3:
            if (ModalRoute.of(context)?.settings.name != AppRoutes.chat) {
              Navigator.pushNamed(context, AppRoutes.chat);
            }
            break;

          case 4:
            if (ModalRoute.of(context)?.settings.name != AppRoutes.myLike) {
              Navigator.pushNamed(context, AppRoutes.myLike);
            }
            break;

          case 5:
            bottomVm.setIndex(0);

            if (context.mounted) {
              Navigator.pushNamedAndRemoveUntil(
                context,
                AppRoutes.login,
                (route) => false,
              );
            }
            break;
        }
      },
    );
  }
}
