import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/get_state_manager.dart';
import 'package:used_book_marketplace_app/controllers/nav_bar_controller.dart';

class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({super.key});

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  
  
  @override
  Widget build(BuildContext context) {
    final navController = Get.put(NavBarController());

    return Scaffold(
      body: Obx(() => navController.pages[navController.selectedIndex.value]),
      bottomNavigationBar: Obx(
        () => NavigationBar(
          destinations: navController.navItems,
          selectedIndex: navController.selectedIndex.value,
          onDestinationSelected: navController.changeIndex,
        ),
      ),
    );
  }
}
