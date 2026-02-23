import 'dart:developer';
import 'package:dartz/dartz.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:used_book_marketplace_app/controllers/auth_controller.dart';
import 'package:used_book_marketplace_app/screens/widget/custom_button.dart';
import 'package:used_book_marketplace_app/services/auth/model/app_user.dart';

import '../../routes/app_routes.dart';

class BuyerProfileScreen extends StatelessWidget {
  const BuyerProfileScreen({
    super.key,
    required this.user,
    required this.authcontrollers,
  });

  final Buyer? user;
  final AuthController authcontrollers;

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
                  SizedBox(height: 5),
                  if (user!.phoneNumber.isEmpty || user!.address.isEmpty) ...[
                    TextButton(
                      onPressed: () {
                        Get.toNamed(AppRoutes.phone);
                      },
                      child: Text("Add Phone Number and Address"),
                    ),
                  ] else if (user!.phoneNumber.isNotEmpty &&
                      user!.address.isNotEmpty) ...[
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text("+62 ${user!.phoneNumber}"),
                        Text(" | "),
                        Text(user!.address),
                      ],
                    ),
                  ],
                  Expanded(child: Container()),
                  CustomOutlinedButton(
                    title: "Logout",
                    onPressed: () {
                      authcontrollers.userLogout();
                    },
                  ),
                  SizedBox(height: 10),
                  CustomOutlinedButton(
                    title: "Verifikasi Email",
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
