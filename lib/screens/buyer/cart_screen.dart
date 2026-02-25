import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:used_book_marketplace_app/controllers/order_controller.dart';
import 'package:used_book_marketplace_app/routes/app_routes.dart';

class CartScreen extends StatelessWidget {
  final orderController = Get.find<OrderController>();
  CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Cart")),
      body: Obx(() {
        if (orderController.cartItems.isEmpty) {
          return const Center(child: Text("Cart is empty"));
        }
        return ListView.builder(
          itemCount: orderController.cartItems.length,
          itemBuilder: (context, index) {
            final item = orderController.cartItems[index];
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
                  log("Order id: ${item.id}");
                  Get.toNamed(AppRoutes.checkout);
                },
                child: ListTile(
                  leading: Image.network(item.bookCover),
                  title: Text(item.bookTitle),
                  subtitle: Text(item.bookPrice.toString()),
                  trailing: IconButton(
                    icon: const Icon(Icons.cancel),
                    onPressed: () {
                      log("Cancel order with id: ${item.bookId}");
                      orderController.cancelOrder(item.id, item.bookId);
                    },
                  ),
                ),
              ),
            );
          },
        );
      }),
    );
  }
}
