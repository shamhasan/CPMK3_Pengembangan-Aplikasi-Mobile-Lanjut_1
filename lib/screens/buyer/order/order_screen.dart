import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:used_book_marketplace_app/const/app_constant.dart';
import 'package:used_book_marketplace_app/controllers/auth_controller.dart';
import 'package:used_book_marketplace_app/controllers/book_controller.dart';
import 'package:used_book_marketplace_app/controllers/order_controller.dart';
import 'package:used_book_marketplace_app/screens/buyer/order/buyer_order_screen_item.dart';
import 'package:used_book_marketplace_app/screens/buyer/order/seller_order_screen_item.dart';

class OrderScreen extends StatelessWidget {
  final orderController = Get.find<OrderController>();
  final authController = Get.find<AuthController>();
  OrderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Order"),
        actions: [
          Obx(() {
            return authController.currentUser.value!.role == "seller"
                ? IconButton(
                    onPressed: () {
                      orderController.getSellerOrders(
                        authController.currentUser.value!.id,
                      );
                    },
                    icon: const Icon(Icons.refresh),
                  )
                : const SizedBox.shrink();
          }),
        ],
      ),
      body: Obx(() {
        return authController.currentUser.value!.role == "buyer"
            ? BuyerOrderScreenItem(
                orderController: orderController,
                authController: authController,
              )
            : SellerOrderScreenItem(
                orderController: orderController,
                authController: authController,
                bookController: Get.find<BookController>(),
              );
      }),
    );
  }
}
