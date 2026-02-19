import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class CustomMultiLineTextField extends StatelessWidget {
  final String labelText;
  final String hintText;
  Widget? prefixIcon;
  String? prefixText;
  TextInputType? typeKeyboard;
  TextEditingController? controller;
  bool? isObscure;
  int? minLines;
  int? maxLines;

  CustomMultiLineTextField({
    super.key,
    required this.labelText,
    required this.hintText,
    this.prefixIcon,
    required this.controller,
    this.typeKeyboard = TextInputType.text,
    this.isObscure = false,
    this.prefixText,
    this.minLines,
    this.maxLines,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      keyboardType: typeKeyboard,
      minLines: minLines,
      maxLines: maxLines,
      decoration: InputDecoration(
        prefixText: prefixText,
        labelText: labelText,
        hint: Text(hintText),
        prefixIcon: prefixIcon,
        labelStyle: TextStyle(color: Colors.black),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15.0),
          borderSide: BorderSide(width: 5),
        ),
      ),
      obscureText: isObscure!,
    );
  }
}
