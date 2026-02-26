import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:used_book_marketplace_app/routes/app_routes.dart';
import 'package:used_book_marketplace_app/services/auth/model/app_user.dart';

class AddressPhoneInfoItem extends StatelessWidget {
  const AddressPhoneInfoItem({super.key, required this.user});

  final Buyer? user;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        if (user!.phoneNumber.isEmpty || user!.address.isEmpty) ...[
          TextButton(
            onPressed: () {
              Get.toNamed(AppRoutes.phone);
            },
            child: Text("Add Phone Number and Address"),
          ),
        ] else if (user!.phoneNumber.isNotEmpty &&
            user!.address.isNotEmpty) ...[
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("+62 ${user!.phoneNumber}"),
              Text(" | "),
              Text(user!.address),
            ],
          ),
        ],
      ],
    );
  }
}
