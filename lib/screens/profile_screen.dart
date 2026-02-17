import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:used_book_marketplace_app/controllers/AuthControllers.dart';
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
        return SafeArea(child: _buildContent(context));
      }
    });
  }

  Widget _buildBody(BuildContext context) {
    return _buildContent(context);
  }

  Widget _buildContent(BuildContext context) {
    var screenHeight = MediaQuery.of(context).size.height;
    var screenWidth = MediaQuery.of(context).size.width;
    final user = authcontrollers.currentUser.value;

    if (user is Buyer || user is Admin) {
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
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 5),
                    Text(user.email),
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
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      );
    } else if (user is Seller) {
      if (user.level == 0) {
        if (!user.isEmailVerified && !user.isPhoneVerified) {
          return Scaffold(
            backgroundColor: Colors.blue,
            appBar: AppBar(
              title: Text(
                "Profile",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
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
                        SizedBox(height: 5),
                        Text(
                          user!.name,
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 5),
                        Text(user.email),
                        SizedBox(height: 5),
                        OutlinedButton(
                          onPressed: () {
                            log("Add phone number button pressed");
                          },
                          child: Text("Add your phone number"),
                        ),
                        SizedBox(height: 30),
                        Text("Level: ${user.level}"),
                        Text("Rating: ${user.rating}"),
                        Text("Active Listings: ${user.activeListings}"),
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
                          title: "Verifikasi email",
                          foregroundColor: Colors.green,
                          backgroundColor: Colors.white,
                          sideColor: Colors.green,
                          onPressed: () {
                            log("Verifikasi Email button pressed");
                          },
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          );
        }else if(user.isEmailVerified && !user.isPhoneVerified){
          return Scaffold(
            backgroundColor: Colors.blue,
            appBar: AppBar(
              title: Text(
                "Profile",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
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
                        SizedBox(height: 5),
                        Text(
                          user!.name,
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 5),
                        Text(user.email),
                        SizedBox(height: 5),
                        OutlinedButton(
                          onPressed: () {
                            log("Add phone number button pressed");
                          },
                          child: Text("Add your phone number"),
                        ),
                        SizedBox(height: 30),
                        Text("Level: ${user.level}"),
                        Text("Rating: ${user.rating}"),
                        Text("Active Listings: ${user.activeListings}"),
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
                      ],
                    ),
                  ),
                ),
              ),
            ),
          );
        }
      } else {
        return Scaffold(
          backgroundColor: Colors.blue,
          appBar: AppBar(
            title: Text(
              "Profile",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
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
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 5),
                      Text(user.email),
                      SizedBox(height: 5),
                      Text("Level: ${user.level}"),
                      Text("Rating: ${user.rating}"),
                      Text("Active Listings: ${user.activeListings}"),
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
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      }
    }
    return const Scaffold(body: Center(child: Text("No Data")));
  }
}
