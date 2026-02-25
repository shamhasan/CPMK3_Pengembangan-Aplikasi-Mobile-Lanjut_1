import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:used_book_marketplace_app/controllers/auth_controller.dart';
import 'package:used_book_marketplace_app/controllers/notification_controller.dart';
import 'package:used_book_marketplace_app/screens/admin/admin_profile_screen.dart';
import 'package:used_book_marketplace_app/screens/buyer/buyer_profile_screen.dart';
import 'package:used_book_marketplace_app/screens/seller/seller_profile_screen.dart';
import 'package:used_book_marketplace_app/services/auth/model/app_user.dart';

class ProfileScreen extends StatelessWidget {
  ProfileScreen({super.key});

  final authController = Get.put(AuthController());
  final notificationController = Get.put(NotificationController());

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (authController.currentUser.value == null) {
        return const Scaffold(body: Center(child: CircularProgressIndicator()));
      } else {
        return SafeArea(child: _buildContent(context));
      }
    });
  }

  Widget _buildBody(BuildContext context) {
    return _buildContent(context);
  }

  Widget _buildContent(BuildContext context) {
    final user = authController.currentUser.value;

    if (user is Buyer) {
      return BuyerProfileScreen(user: user, authcontrollers: authController);
    } else if (user is Seller) {
      return SellerProfileScreen(
        user: user,
        authcontrollers: authController,
        notificationController: notificationController,
      );
    } else if (user is Admin) {
      return AdminProfileScreen();
    }
    return const Scaffold(body: Center(child: Text("No Data")));
  }
}
