import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:used_book_marketplace_app/controllers/auth_controller.dart';
import 'package:used_book_marketplace_app/routes/app_routes.dart';
import 'package:used_book_marketplace_app/screens/buyer/home_screen.dart';
import 'package:used_book_marketplace_app/screens/buyer/order_screen.dart';
import 'package:used_book_marketplace_app/screens/buyer/wishlist_screen.dart';
import 'package:used_book_marketplace_app/screens/profile_screen.dart';

class NavBarController extends GetxController {
  var selectedIndex = 0.obs;

  void changeIndex(int index) {
    selectedIndex.value = index;
  }

  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
    // String role = Get.find<Authcontrollers>().getUserRole();
  }

  final List<Widget> pages = [
    // Get.toNamed(AppRoutes.home),
    // Get.toNamed(AppRoutes.wishlist),
    // Get.toNamed(AppRoutes.order),
    // Get.toNamed(AppRoutes.profile),
    HomeScreen(),
    WishlistScreen(),
    OrderScreen(),
    ProfileScreen(),
  ];

  List<NavigationDestination> navItems = [
    NavigationDestination(icon: Icon(Icons.home), label: 'Home'),
    NavigationDestination(icon: Icon(Icons.favorite), label: 'Favorite'),
    NavigationDestination(icon: Icon(Icons.list), label: 'Order'),
    NavigationDestination(icon: Icon(Icons.person), label: 'Profile'),
  ];
}
