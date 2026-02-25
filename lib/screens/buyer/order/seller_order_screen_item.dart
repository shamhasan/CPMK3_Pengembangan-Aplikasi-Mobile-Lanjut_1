import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:used_book_marketplace_app/controllers/book_controller.dart';
import 'package:used_book_marketplace_app/services/book/model/book.dart';

import '../../../controllers/order_controller.dart';
import '../../../controllers/auth_controller.dart';
import '../../../routes/app_routes.dart';

class SellerOrderScreenItem extends StatelessWidget {
  const SellerOrderScreenItem({
    super.key,
    required this.orderController,
    required this.authController,
    required this.bookController,
  });
  final OrderController orderController;
  final AuthController authController;
  final BookController bookController;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: orderController.sellerOrders.length,
      itemBuilder: (context, index) {
        final item = orderController.sellerOrders[index];
        return Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(8.0),
            boxShadow: [
              BoxShadow(
                color: Colors.black26,
                blurRadius: 4.0,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          margin: const EdgeInsets.all(8.0),
          child: GestureDetector(
            onTap: () {
              print("order: ${item.id}");
              Get.toNamed(
                AppRoutes.detailOrder,
                arguments: {'order': item, 'bookId': item.bookId},
              );
            },
            child: ListTile(
              leading: Image.network(item.bookCover),
              title: Text(item.bookTitle + " - " + item.status),
              subtitle: Text(item.bookPrice.toString()),
            ),
          ),
        );
      },
    );
  }
}
