import 'package:flutter/material.dart';

class BuildSummaryRow extends StatelessWidget {
  const BuildSummaryRow({
    super.key,
    required this.title,
    required this.value,
    required this.isDiscount,
  });

  final String title;
  final String value;
  final bool isDiscount;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: TextStyle(color: Colors.grey[600])),
        Text(
          value,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: isDiscount ? Colors.green : Colors.black87,
          ),
        ),
      ],
    );
  }
}
