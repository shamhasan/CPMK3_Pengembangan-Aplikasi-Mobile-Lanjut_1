import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class CustomOutlinedButton extends StatelessWidget {
  final double height;
  final double width;
  final String title;
  final Color foregroundColor;
  final Color backgroundColor;
  final Color sideColor;
  final VoidCallback? onPressed;

  const CustomOutlinedButton({
    super.key,
    required this.height,
    required this.width,
    required this.title,
    required this.foregroundColor,
    required this.backgroundColor,
    required this.sideColor,
    this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      child: OutlinedButton(
        onPressed: onPressed,
        child: Text(
          title,
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
        style: OutlinedButton.styleFrom(
          foregroundColor: foregroundColor,
          backgroundColor: backgroundColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12.0),
          ),
          side: BorderSide(color: sideColor),
        ),
      ),
    );
  }
}
