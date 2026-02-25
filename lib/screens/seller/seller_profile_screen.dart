import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:used_book_marketplace_app/controllers/auth_controller.dart';
import 'package:used_book_marketplace_app/controllers/notification_controller.dart';
import 'package:used_book_marketplace_app/routes/app_routes.dart';
import 'package:used_book_marketplace_app/screens/widget/custom_button.dart';
import 'package:used_book_marketplace_app/screens/widget/profile_card_widget.dart';
import 'package:used_book_marketplace_app/services/auth/model/app_user.dart';

class SellerProfileScreen extends StatelessWidget {
  const SellerProfileScreen({
    super.key,
    required this.user,
    required this.authcontrollers,
    required this.notificationController,
  });

  final Seller? user;
  final AuthController authcontrollers;
  final NotificationController notificationController;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue,
      appBar: AppBar(
        actions: [
          IconButton(
            onPressed: () {
              authcontrollers.refreshUserData();
              log("Refresh");
            },
            icon: Icon(Icons.refresh),
          ),
          IconButton(
            onPressed: () {
              Get.toNamed(AppRoutes.notificationScreen);
              notificationController.getNotifications(user!.id);
            },
            icon: Icon(Icons.notifications),
          ),
        ],
        title: Text("Profile", style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
        backgroundColor: Colors.transparent,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(15),
            ),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Container(
                    height: 150,
                    width: 150,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.grey[300],
                    ),
                  ),
                  SizedBox(height: 5),
                  if (user!.level == 0) ...[
                    Text(
                      user!.name,
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ] else if (user!.level == 1) ...[
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          user!.name,
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(width: 8),
                        Icon(Icons.verified, color: Colors.yellow, size: 20),
                      ],
                    ),
                  ] else if (user!.level == 2) ...[
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          user!.name,
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(width: 8),
                        Icon(Icons.verified, color: Colors.green, size: 20),
                      ],
                    ),
                  ],
                  Text(
                    user!.badgeName,
                    style: TextStyle(fontSize: 12, color: Colors.grey),
                  ),
                  SizedBox(height: 5),
                  Text(user!.email),
                  SizedBox(height: 5),
                  if (user!.isPhoneVerified) ...[
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(user!.phoneNumber),
                        Text(user!.address, overflow: TextOverflow.fade),
                      ],
                    ),
                  ] else ...[
                    OutlinedButton(
                      onPressed: () {
                        Get.toNamed(AppRoutes.phone);
                        log("Add phone number button pressed");
                      },
                      child: Text("Add your phone number"),
                    ),
                  ],
                  SizedBox(height: 30),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      ProfileCardWidget(
                        user: user,
                        title: 'Level',
                        value: user!.level.toString(),
                      ),
                      ProfileCardWidget(
                        user: user,
                        title: 'Rating',
                        value: user!.rating.toString(),
                      ),
                      GestureDetector(
                        onTap: () {
                          Get.toNamed(AppRoutes.listingScreen);
                        },
                        child: ProfileCardWidget(
                          user: user,
                          title: 'Active \nListings',
                          value: user!.activeListings.toString(),
                        ),
                      ),
                    ],
                  ),
                  Expanded(child: Container()),
                  CustomOutlinedButton(
                    height: 40,
                    width: double.infinity,
                    title: "Logout",
                    onPressed: () {
                      authcontrollers.userLogout();
                    },
                  ),
                  SizedBox(height: 10),
                  if (!user!.isEmailVerified) ...[
                    CustomOutlinedButton(
                      height: 40,
                      width: double.infinity,
                      title: "Verifikasi email",
                      onPressed: () {
                        log("Verifikasi Email button pressed");
                        authcontrollers.sendEmailVerification();
                      },
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
