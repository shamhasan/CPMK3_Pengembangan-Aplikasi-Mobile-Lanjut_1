import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:used_book_marketplace_app/controllers/auth_controller.dart';
import 'package:used_book_marketplace_app/screens/widget/custom_button.dart';
import 'package:used_book_marketplace_app/screens/widget/custom_text_field.dart';

class PhoneVerifyScreen extends StatefulWidget {
  const PhoneVerifyScreen({super.key});

  @override
  State<PhoneVerifyScreen> createState() => _PhoneVerifyScreenState();
}

class _PhoneVerifyScreenState extends State<PhoneVerifyScreen> {
  final Authcontrollers _authController = Get.find<Authcontrollers>();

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
              child: Center(
                child: Column(
                  children: [
                    CustomTextField(
                      labelText: "Phone Number",
                      hintText: "Enter yout phone number here..",
                      prefixIcon: Icon(Icons.phone),
                      controller: _authController.phoneNumber,
                      typeKeyboard: TextInputType.phone,
                      prefixText: "+62 ",
                    ),
                    SizedBox(height: 20),
                    CustomOutlinedButton(
                      height: 40,
                      width: double.infinity,
                      title: "Send OTP Code",
                      foregroundColor: Colors.green,
                      backgroundColor: Colors.white,
                      sideColor: Colors.green,
                      onPressed: () {
                        log("Send OTP Code button pressed: ${_authController.phoneNumber.text}"); 

                        _authController.requestOTP(
                          _authController.phoneNumber.text,
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
