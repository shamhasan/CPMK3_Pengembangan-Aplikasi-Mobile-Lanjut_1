import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:used_book_marketplace_app/const/app_constant.dart';
import 'package:used_book_marketplace_app/controllers/book_controller.dart';
import 'package:used_book_marketplace_app/controllers/order_controller.dart';
import 'package:used_book_marketplace_app/screens/buyer/checkout_screen/components/build_address_card.dart';
import 'package:used_book_marketplace_app/screens/buyer/checkout_screen/components/build_book_detail_card.dart';
import 'package:used_book_marketplace_app/screens/buyer/checkout_screen/components/build_bottom_checkout_bar.dart';
import 'package:used_book_marketplace_app/screens/buyer/checkout_screen/components/build_payment_method.dart';
import 'package:used_book_marketplace_app/screens/buyer/checkout_screen/components/build_summary_card.dart';

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  final orderController = Get.find<OrderController>();
  final bookController = Get.find<BookController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            orderController.deleteOrder(orderController.currentOrder.value!.id);
            Get.back();
          },
        ),
        title: const Text(
          "Checkout",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 1,
      ),
      backgroundColor: Colors.grey[100],
      body: Obx(() {
        final order = orderController.currentOrder.value;
        if (order == null) {
          return const Center(child: CircularProgressIndicator());
        }
        return SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              BuildAddressCard(
                buyerName: order.buyerName,
                phone: order.buyerPhone,
                address: order.buyerAddress,
              ),
              const SizedBox(height: 16),
              const Text(
                "Order Summary",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
              ),
              const SizedBox(height: 16),
              BuildBookDetailCard(
                bookImage: order.bookCover,
                bookTitle: order.bookTitle,
                bookPrice: order.bookPrice,
              ),
              const SizedBox(height: 8),
              BuildPaymentMethod(
                onChanged: (value) {
                  orderController.paymentMethod.text =
                      PaymentMethodHelper.getName(value);
                },
              ),
              const SizedBox(height: 16),
              Card(
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: BuildSummaryCard(
                    bookPrice: order.bookPrice,
                    discountPercent: order.discountPercentage,
                    discountNominal: 0,
                    adminFee: order.adminFee,
                    totalPrice: order.totalPrice,
                  ),
                ),
              ),
              const SizedBox(height: 100),
            ],
          ),
        );
      }),
      bottomNavigationBar: Obx(() {
        final order = orderController.currentOrder.value;
        if (order == null) return const SizedBox.shrink();
        return BuildBottomCheckoutBar(
          totalPrice: order.totalPrice,
          onPressed: () async {
            await orderController.checkoutOrder(order.id);
            await bookController.getVisibleBooks();
          },
        );
      }),
    );
  }
}
