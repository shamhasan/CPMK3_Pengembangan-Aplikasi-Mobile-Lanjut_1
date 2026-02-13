import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:used_book_marketplace_app/controllers/AuthControllers.dart';
import 'package:used_book_marketplace_app/screens/widget/custom_button.dart';
import 'package:used_book_marketplace_app/services/auth/model/app_user.dart';

class ProfileScreen extends StatelessWidget {
  ProfileScreen({super.key});

  final Authcontrollers authcontrollers = Get.find<Authcontrollers>();

  @override
  Widget build(BuildContext context) {
    return Obx(() => _buildBody(context));
  }

  Widget _buildBody(BuildContext context) {
    if (authcontrollers.currentUser.value == null) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }
    return SafeArea(child: _buildContent(context));
  }

  Widget _buildContent(BuildContext context) {
    var screenHeight = MediaQuery.of(context).size.height;
    var screenWidth = MediaQuery.of(context).size.width;
    final user = authcontrollers.currentUser.value;

    if (user is Buyer) {
      return Scaffold(
        appBar: AppBar(title: Text("Profile")),
        body: Center(
          child: Column(
            children: [
              Text("Email: ${user.email}"),
              Text("Name: ${user.name}"),
              ElevatedButton(
                onPressed: () {
                  authcontrollers.userLogout();
                },
                child: Text("Logout"),
              ),
            ],
          ),
        ),
      );
    } else if (user is Seller) {
      if (user.level == 0) {
        return Scaffold(
          appBar: AppBar(title: Text("Profile")),
          body: Center(
            child: Column(
              children: [
                Text("Email: ${user.email ?? 'No Email'}"),
                Text("Name: ${user.name ?? 'No Name'}"),
                Text("Level: ${user.level ?? 'No Level'}"),
                Text("Rating: ${user.rating ?? 'No Rating'}"),
                Text(
                  "Active Listings: ${user.activeListings ?? 'No Active Listings'}",
                ),
                CustomOutlinedButton(
                  onPressed: () {},
                  height: screenHeight * 0.05,
                  width: screenWidth * 0.5,
                  title: 'Verify Email',
                  foregroundColor: Colors.green,
                  backgroundColor: Colors.transparent,
                  sideColor: Colors.green,
                ),
                ElevatedButton(
                  onPressed: () {
                    authcontrollers.userLogout();
                  },
                  child: Text("Logout"),
                ),
              ],
            ),
          ),
        );
      }
      return Scaffold(
        appBar: AppBar(title: Text("Profile")),
        body: Center(
          child: Column(
            children: [
              Text("Email: ${user.email ?? 'No Email'}"),
              Text("Name: ${user.name ?? 'No Name'}"),
              ElevatedButton(
                onPressed: () {
                  authcontrollers.userLogout();
                },
                child: Text("Logout"),
              ),
            ],
          ),
        ),
      );
    }
    return const Scaffold(body: Center(child: Text("No Data")));
  }
}
