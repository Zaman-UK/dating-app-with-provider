import 'package:dating_app/core/theme/app_colors.dart';
import 'package:flutter/material.dart';

import '../widgets/bottom_nvaigation_bar_widget.dart';



class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      bottomNavigationBar: const BottomNavBarWidget(),
      appBar: AppBar(
        iconTheme: IconThemeData(
          color: Colors.white,
        ),
        backgroundColor: AppColors.darkBlue,
        elevation: 2,
        centerTitle: true,
        title: Text(
          'Home',
          style: TextStyle(color: AppColors.white, fontWeight: FontWeight.w700),
        ),
      ),
      body: const Center(
        child: Text('Welcome to home', style: TextStyle(fontSize: 18)),
      ),
    );
  }
}
