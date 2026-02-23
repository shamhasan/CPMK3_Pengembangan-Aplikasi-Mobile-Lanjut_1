import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class CustomOutlinedButton extends StatelessWidget {
  final double height;
  final double width;
  final String title;
  final VoidCallback? onPressed;

  const CustomOutlinedButton({
    super.key,
    this.height = 45,
    this.width = double.infinity,
    required this.title,
    this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      height: height,
      child: OutlinedButton(
        onPressed: onPressed,
        child: Text(title),
        style: OutlinedButton.styleFrom(
          foregroundColor: Colors.white,
          backgroundColor: Colors.blueAccent,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12.0),
          ),
          side: BorderSide(color: Colors.blueAccent),
        ),
      ),
    );
  }
}
