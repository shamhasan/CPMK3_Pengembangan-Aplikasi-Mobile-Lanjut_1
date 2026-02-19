import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:used_book_marketplace_app/controllers/auth_controller.dart';
import 'package:used_book_marketplace_app/routes/app_routes.dart';
import 'package:used_book_marketplace_app/screens/widget/custom_button.dart';
import 'package:used_book_marketplace_app/services/auth/model/app_user.dart';

class ProfileScreen extends StatelessWidget {
  ProfileScreen({super.key});

  final authcontrollers = Get.put(Authcontrollers());

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (authcontrollers.currentUser.value == null) {
        return const Scaffold(body: Center(child: CircularProgressIndicator()));
      } else {
        return SafeArea(child: _buildBody(context));
      }
    });
  }

  Widget _buildBody(BuildContext context) {
    return _buildContent(context);
  }

  Widget _buildContent(BuildContext context) {
    final user = authcontrollers.currentUser.value;

    if (user is Buyer || user is Admin) {
      return _buildGeneralScreen(user: user, authcontrollers: authcontrollers);
    } else if (user is Seller) {
      return _buildSellerScreen(user: user, authcontrollers: authcontrollers);
    }
    return const Scaffold(body: Center(child: Text("No Data")));
  }
}

class _buildSellerScreen extends StatelessWidget {
  const _buildSellerScreen({
    super.key,
    required this.user,
    required this.authcontrollers,
  });

  final Seller? user;
  final Authcontrollers authcontrollers;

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
                    Text("Phone: ${user!.phoneNumber}"),
                    SizedBox(height: 5),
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
                      profileCardWidget(
                        user: user,
                        title: 'Level',
                        value: user!.level.toString(),
                      ),
                      profileCardWidget(
                        user: user,
                        title: 'Rating',
                        value: user!.rating.toString(),
                      ),
                      GestureDetector(
                        onTap: () {
                          Get.toNamed(AppRoutes.listingScreen);
                        },
                        child: profileCardWidget(
                          user: user,
                          title: 'Active \n Listings',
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
                    foregroundColor: Colors.blue,
                    backgroundColor: Colors.white,
                    sideColor: Colors.blue,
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
                      foregroundColor: Colors.green,
                      backgroundColor: Colors.white,
                      sideColor: Colors.green,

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

class profileCardWidget extends StatelessWidget {
  const profileCardWidget({
    super.key,
    required this.user,
    required this.title,
    required this.value,
  });

  final Seller? user;
  final String title;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey),
        borderRadius: BorderRadius.circular(10),
      ),
      width: 80,
      height: 80,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(title, textAlign: TextAlign.center),
          Text(
            value,
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 21),
          ),
        ],
      ),
    );
  }
}

class _buildGeneralScreen extends StatelessWidget {
  const _buildGeneralScreen({
    super.key,
    required this.user,
    required this.authcontrollers,
  });

  final AppUser? user;
  final Authcontrollers authcontrollers;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue,
      appBar: AppBar(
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
                children: [
                  Container(
                    height: 150,
                    width: 150,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.grey[300],
                    ),
                  ),
                  SizedBox(height: 10),
                  Text(
                    user!.name,
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 5),
                  Text(user!.email),
                  Expanded(child: Container()),
                  CustomOutlinedButton(
                    height: 40,
                    width: double.infinity,
                    title: "Logout",
                    foregroundColor: Colors.blue,
                    backgroundColor: Colors.white,
                    sideColor: Colors.blue,
                    onPressed: () {
                      authcontrollers.userLogout();
                    },
                  ),
                  SizedBox(height: 10),
                  CustomOutlinedButton(
                    height: 40,
                    width: double.infinity,
                    title: "Verifikasi Email",
                    foregroundColor: Colors.green,
                    backgroundColor: Colors.white,
                    sideColor: Colors.green,
                    onPressed: () {
                      log("Verifikasi Email button pressed");
                      authcontrollers.sendEmailVerification();
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
