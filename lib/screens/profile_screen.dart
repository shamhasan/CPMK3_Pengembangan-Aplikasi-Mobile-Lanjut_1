import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:used_book_marketplace_app/controllers/auth_controller.dart';
import 'package:used_book_marketplace_app/screens/buyer/build_general_screen.dart';
import 'package:used_book_marketplace_app/screens/seller/build_seller_screen.dart';
import 'package:used_book_marketplace_app/services/auth/model/app_user.dart';

class ProfileScreen extends StatelessWidget {
  ProfileScreen({super.key});

  final authController = Get.put(AuthController());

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

    if (user is Buyer || user is Admin) {
      return BuildGeneralScreen(user: user, authcontrollers: authController);
    } else if (user is Seller) {
      return BuildSellerScreen(user: user, authcontrollers: authController);
    }
    return const Scaffold(body: Center(child: Text("No Data")));
  }
}
