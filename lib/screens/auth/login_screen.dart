import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:used_book_marketplace_app/controllers/auth_controller.dart';
import 'package:used_book_marketplace_app/routes/app_routes.dart';
import 'package:used_book_marketplace_app/screens/auth/register_screen.dart';
import 'package:used_book_marketplace_app/screens/widget/custom_button.dart';
import 'package:used_book_marketplace_app/screens/widget/custom_text_field.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final authController = Get.put(Authcontrollers());

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: SafeArea(child: _buildContent()));
  }

  Widget _buildBody() {
    return Obx(() => SingleChildScrollView(child: _buildContent()));
  }

  Widget _buildContent() {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: SizedBox(
        width: screenWidth,
        height: screenHeight,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                "Welcome back!",
              ),
            ),
            SizedBox(height: 4),
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.normal),
                "Please fill the form to login",
              ),
            ),
            SizedBox(height: 36),
            CustomTextField(
              labelText: 'Email',
              hintText: 'Enter your email here',
              prefixIcon: Icon(Icons.email),
              controller: authController.email,
            ),
            SizedBox(height: 16),
            CustomTextField(
              labelText: 'Password',
              hintText: 'Enter your password here',
              prefixIcon: Icon(Icons.key),
              controller: authController.password,
              isObscure: true,
            ),
            SizedBox(height: 36),
            CustomOutlinedButton(
              title: 'Login',
              foregroundColor: Colors.white,
              sideColor: Colors.transparent,
              backgroundColor: Colors.blue,
              height: screenHeight * 0.04,
              width: double.infinity,
              onPressed: () {
                authController.userLogin();
              },
            ),
            SizedBox(height: 8),
            TextButton(
              onPressed: () {
                Get.toNamed(AppRoutes.register);
              },
              child: Text(
                'Dont have an Account? Register Here',
                style: TextStyle(color: Colors.black),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
