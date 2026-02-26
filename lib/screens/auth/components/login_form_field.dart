import 'package:flutter/material.dart';
import 'package:used_book_marketplace_app/controllers/auth_controller.dart';
import 'package:used_book_marketplace_app/screens/widget/custom_text_field.dart';

class LoginFormField extends StatelessWidget {
  const LoginFormField({super.key, required this.authController});

  final AuthController authController;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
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
      ],
    );
  }
}
