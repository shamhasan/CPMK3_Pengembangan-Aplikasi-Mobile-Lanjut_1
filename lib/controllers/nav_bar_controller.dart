import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:used_book_marketplace_app/screens/buyer/order/order_screen.dart';
import 'package:used_book_marketplace_app/screens/buyer/wishlist_screen.dart';
import 'package:used_book_marketplace_app/screens/homescreen/home_screen.dart';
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
  }

  final List<Widget> pages = [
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
