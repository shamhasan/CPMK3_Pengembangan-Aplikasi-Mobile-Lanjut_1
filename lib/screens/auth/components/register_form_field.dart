import 'package:flutter/material.dart';
import 'package:used_book_marketplace_app/const/app_constant.dart';
import 'package:used_book_marketplace_app/controllers/auth_controller.dart';
import 'package:used_book_marketplace_app/screens/widget/custom_text_field.dart';

class RegisterFormField extends StatelessWidget {
  const RegisterFormField({super.key, required this.authController});

  final AuthController authController;

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Column(
        children: [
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
              authController.selectedRole.value = value!.name;
            },
          ),
        ],
      ),
    );
  }
}
