import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:used_book_marketplace_app/controllers/order_controller.dart';
import 'package:used_book_marketplace_app/screens/buyer/order/detail_order/components/order_status_bar.dart';
import 'package:used_book_marketplace_app/screens/detail_book_screen/components/carousel_preview_item.dart';
import 'package:used_book_marketplace_app/screens/detail_book_screen/components/description_item.dart';
import 'package:used_book_marketplace_app/screens/detail_book_screen/components/detail_book_item.dart';
import 'package:used_book_marketplace_app/screens/detail_book_screen/components/seller_and_title_item.dart';
import 'package:used_book_marketplace_app/services/book/model/book.dart';
import 'package:used_book_marketplace_app/services/order/model/order.dart';
import 'package:used_book_marketplace_app/services/auth/model/app_user.dart';

class DetailOrderScreen extends StatelessWidget {
  const DetailOrderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final orderController = Get.find<OrderController>();

    return FutureBuilder<Map<String, dynamic>>(
      future: orderController.loadDetailData(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }
        if (snapshot.hasError) {
          return Scaffold(
            appBar: AppBar(),
            body: Center(child: Text(snapshot.error.toString())),
          );
        }
        final data = snapshot.data!;
        final Book book = data['book'];
        final Order? order = data['order'];
        final Seller? seller = data['seller'];
        return Scaffold(
          backgroundColor: Colors.white,
          extendBodyBehindAppBar: true,
          appBar: AppBar(
            backgroundColor: Colors.transparent,
            elevation: 0,
            leading: IconButton(
              onPressed: () => Get.back(),
              icon: const Icon(Icons.arrow_back, color: Colors.white),
            ),
          ),
          body: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CarouselPreviewItem(book: book),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SellerAndTitleItem(owner: seller!, book: book),
                      const Divider(color: Colors.grey),
                      const SizedBox(height: 16),
                      DetailBookItem(book: book),
                      const SizedBox(height: 16),
                      const Divider(color: Colors.grey),
                      DescriptionItem(book: book),
                      const SizedBox(height: 16),
                    ],
                  ),
                ),
              ],
            ),
          ),
          bottomNavigationBar: order != null
              ? OrderStatusBar(orderController: orderController, order: order)
              : null,
        );
      },
    );
  }
}
