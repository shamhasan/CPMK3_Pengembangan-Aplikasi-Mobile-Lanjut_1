import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:used_book_marketplace_app/const/app_constant.dart';
import 'package:used_book_marketplace_app/controllers/order_controller.dart';
import 'package:used_book_marketplace_app/services/order/model/order.dart';

class OrderStatusBar extends StatelessWidget {
  const OrderStatusBar({
    super.key,
    required this.orderController,
    required this.order,
  });

  final OrderController orderController;
  final Order? order;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.blue[50],
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(16),
          topRight: Radius.circular(16),
        ),
      ),
      padding: const EdgeInsets.all(8),
      child: Row(
        children: [
          Expanded(
            child: Obx(() {
              return DropdownButton<OrderStatus>(
                value: OrderStatus.values.firstWhere(
                  (e) => e.name == orderController.selectedOrderStatus.value,
                  orElse: () => OrderStatus.pending,
                ),
                items: OrderStatus.values
                    .map((e) => DropdownMenuItem(value: e, child: Text(e.name)))
                    .toList(),
                onChanged: (value) {
                  if (value != null) {
                    orderController.selectedOrderStatus.value = value.name;
                  }
                },
              );
            }),
          ),
          const SizedBox(width: 16),
          SizedBox(
            width: 100,
            child: ElevatedButton(
              onPressed: () {
                orderController.updateOrderStatus(order!.id);
              },
              child: const Text("Update"),
            ),
          ),
        ],
      ),
    );
  }
}
