import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:used_book_marketplace_app/controllers/order_controller.dart';

class CartScreen extends StatelessWidget {
  final orderController = Get.find<OrderController>();
  CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Cart")),
      body: Obx(() {
        if (orderController.orders.isEmpty) {
          return const Center(child: Text("Cart is empty"));
        }
        return ListView.builder(
          itemCount: orderController.orders.length,
          itemBuilder: (context, index) {
            final item = orderController.orders[index];
            return ListTile(
              leading: Image.network(item.bookCover),
              title: Text(item.bookTitle),
              subtitle: Text(item.bookPrice.toString()),
            );
          },
        );
      }),
    );
  }
}
