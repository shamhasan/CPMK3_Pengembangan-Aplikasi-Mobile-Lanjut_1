import 'package:flutter/material.dart';
import 'package:used_book_marketplace_app/services/auth/model/app_user.dart';

class profileCardWidget extends StatelessWidget {
  const profileCardWidget({
    super.key,
    required this.user,
    required this.title,
    required this.value,
  });

  final Seller? user;
  final String title;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey),
        borderRadius: BorderRadius.circular(10),
      ),
      width: 80,
      height: 80,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(title, textAlign: TextAlign.center),
          Text(
            value,
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 21),
          ),
        ],
      ),
    );
  }
}
