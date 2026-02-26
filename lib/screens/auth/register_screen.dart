import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:used_book_marketplace_app/controllers/auth_controller.dart';
import 'package:used_book_marketplace_app/routes/app_routes.dart';
import 'package:used_book_marketplace_app/screens/auth/components/register_form_field.dart';
import 'package:used_book_marketplace_app/screens/widget/custom_button.dart';

class RegisterScreen extends StatelessWidget {
  RegisterScreen({super.key});

  final authController = Get.put(AuthController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: SafeArea(child: _buildBody()));
  }

  Widget _buildBody() {
    return SingleChildScrollView(child: _buildContent());
  }

  Widget _buildContent() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Center(
        child: SizedBox(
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
              RegisterFormField(authController: authController),
              SizedBox(height: 36),
              CustomOutlinedButton(
                title: 'Register',
                height: 40,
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
      ),
    );
  }
}
