import 'package:flutter/material.dart';
import 'package:used_book_marketplace_app/const/app_constant.dart';
import 'package:used_book_marketplace_app/controllers/auth_controller.dart';
import 'package:used_book_marketplace_app/controllers/order_controller.dart';

class BuyerOrderScreenItem extends StatelessWidget {
  const BuyerOrderScreenItem({
    super.key,
    required this.orderController,
    required this.authController,
  });

  final OrderController orderController;
  final AuthController authController;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: orderController.buyerOrders.length,
      itemBuilder: (context, index) {
        final item = orderController.buyerOrders[index];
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
          child: ListTile(
            leading: Image.network(item.bookCover),
            title: Text(item.bookTitle + " - " + item.status),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(item.bookPrice.toString()),
                Text("${item.id.toString()} book id: ${item.bookId.toString()}"),
              ],
            ),
            trailing:
                item.status == OrderStatus.pending.name ||
                    item.status == OrderStatus.processing.name
                ? IconButton(
                    icon: const Icon(Icons.cancel),
                    onPressed: () {
                      orderController.cancelOrder(item.id, item.bookId);
                    },
                  )
                : item.status == OrderStatus.completed.name ||
                      item.status == "success" ||
                      item.status == OrderStatus.failed.name ||
                      item.status == OrderStatus.cancelled.name
                ? IconButton(
                    icon: const Icon(Icons.delete),
                    onPressed: () {
                      orderController.deleteOrder(item.id);
                      orderController.getOrders(
                        authController.currentUser.value!.id,
                      );
                    },
                  )
                : null,
          ),
        );
      },
    );
  }
}
