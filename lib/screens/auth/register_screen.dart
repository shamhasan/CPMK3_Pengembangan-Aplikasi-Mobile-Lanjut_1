import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:used_book_marketplace_app/controllers/AuthControllers.dart';
import 'package:used_book_marketplace_app/routes/app_routes.dart';
import 'package:used_book_marketplace_app/screens/widget/custom_button.dart';
import 'package:used_book_marketplace_app/screens/widget/custom_text_field.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

enum Role { Buyer, Seller }

class _RegisterScreenState extends State<RegisterScreen> {
  final authController = Get.put(Authcontrollers());
  String _selectedRole = Role.Buyer.name;

  @override
  void initState() {
    super.initState();
    authController.role = _selectedRole;
  }

  @override
  void dispose() {
    authController.email.clear();
    authController.name.clear();
    authController.password.clear();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: SafeArea(child: _buildBody()));
  }

  Widget _buildBody() {
    return SingleChildScrollView(child: _buildContent());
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
                "Welcome!",
              ),
            ),
            SizedBox(height: 4),
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.normal),
                "Please make your account",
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
              labelText: 'Name',
              hintText: 'Enter your name here',
              prefixIcon: Icon(Icons.person),
              controller: authController.name,
            ),
            SizedBox(height: 16),
            CustomTextField(
              labelText: 'Password',
              hintText: 'Enter your password here',
              prefixIcon: Icon(Icons.key),
              controller: authController.password,
              isObscure: true,
            ),
            SizedBox(height: 16),
            DropdownButtonFormField(
              initialValue: Role.Buyer,
              decoration: InputDecoration(
                labelText: 'Select Role',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15.0),
                  borderSide: BorderSide(width: 5),
                ),
              ),
              items: Role.values
                  .map((e) => DropdownMenuItem(value: e, child: Text(e.name)))
                  .toList(),
              onChanged: (value) {
                _selectedRole = value!.name;
                authController.role = _selectedRole;
              },
            ),
            SizedBox(height: 36),
            CustomOutlinedButton(
              title: 'Register',
              foregroundColor: Colors.white,
              sideColor: Colors.transparent,
              backgroundColor: Colors.blue,
              height: screenHeight * 0.04,
              width: double.infinity,
              onPressed: () {
                authController.userRegister();
              },
            ),
            SizedBox(height: 8),
            TextButton(
              onPressed: () {
                Get.toNamed(AppRoutes.login);
              },
              child: Text(
                'Have an Account? Login Here',
                style: TextStyle(color: Colors.black),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
