import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:used_book_marketplace_app/controllers/auth_controller.dart';
import 'package:used_book_marketplace_app/controllers/order_controller.dart';
import 'package:used_book_marketplace_app/routes/app_routes.dart';
import 'package:used_book_marketplace_app/services/auth/model/app_user.dart';
import 'package:used_book_marketplace_app/services/book/model/book.dart';

class BuyerOrderNavbar extends StatelessWidget {
  const BuyerOrderNavbar({
    super.key,
    required this.orderController,
    required this.book,
    required this.authController,
  });

  final OrderController orderController;
  final Book book;
  final AuthController authController;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.blue[50],
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(16),
          topRight: Radius.circular(16),
        ),
      ),
      padding: EdgeInsets.all(8),
      child: Row(
        children: [
          Expanded(
            child: ElevatedButton(
              onPressed: () async {
                final result = await orderController.storeOrder(
                  book,
                  authController.currentUser.value! as Buyer,
                );
                result.fold(
                  (l) => Get.snackbar("Gagal", l),
                  (order) => Get.toNamed(AppRoutes.checkout),
                );
              },
              child: Text("Buy Now"),
            ),
          ),
          SizedBox(width: 16),
          Container(
            width: 100,
            child: ElevatedButton(
              onPressed: () {
                orderController.storeOrder(
                  book,
                  authController.currentUser.value! as Buyer,
                );
                log(
                  "${book.title} added to ${authController.currentUser.value!.name} cart",
                );
              },
              child: Icon(Icons.shopping_cart),
            ),
          ),
        ],
      ),
    );
  }
}
