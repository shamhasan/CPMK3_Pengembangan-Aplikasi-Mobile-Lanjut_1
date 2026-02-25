import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:used_book_marketplace_app/controllers/auth_controller.dart';
import 'package:used_book_marketplace_app/screens/widget/custom_button.dart';
import 'package:used_book_marketplace_app/screens/widget/custom_text_field.dart';

class PhoneAndAddressVerifyScreen extends StatelessWidget {
  PhoneAndAddressVerifyScreen({super.key});

  final AuthController _authController = Get.find<AuthController>();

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
                    CustomTextField(
                      labelText: "Address",
                      hintText: "Enter yout address here..",
                      prefixIcon: Icon(Icons.home),
                      controller: _authController.address,
                      typeKeyboard: TextInputType.text,
                    ),
                    SizedBox(height: 20),
                    CustomOutlinedButton(
                      height: 40,
                      width: double.infinity,
                      title: "Submit",
                      onPressed: () async {
                        log(
                          "Submit button pressed: ${_authController.phoneNumber.text}",
                        );

                        await _authController.phoneAndAddressVerify(
                          _authController.phoneNumber.text,
                          _authController.address.text,
                        );
                        log(
                          "Phone and address verified ${_authController.phoneNumber.text}, ${_authController.address.text}",
                        );
                        await _authController.getBuyerPhoneAndAddres();
                        Get.back();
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
