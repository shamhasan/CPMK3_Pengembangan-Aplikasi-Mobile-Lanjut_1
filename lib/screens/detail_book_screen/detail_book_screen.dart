import 'package:used_book_marketplace_app/controllers/book_controller.dart';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:used_book_marketplace_app/controllers/admin_controller.dart';
import 'package:used_book_marketplace_app/controllers/auth_controller.dart';
import 'package:used_book_marketplace_app/controllers/order_controller.dart';
import 'package:used_book_marketplace_app/screens/detail_book_screen/components/admin_approve_navbar.dart';
import 'package:used_book_marketplace_app/screens/detail_book_screen/components/body_detail_screen_item.dart';
import 'package:used_book_marketplace_app/screens/detail_book_screen/components/buyer_order_navbar.dart';

import 'package:used_book_marketplace_app/services/auth/model/app_user.dart';
import 'package:used_book_marketplace_app/services/book/model/book.dart';

class DetailBookScreen extends StatelessWidget {
  const DetailBookScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final adminController = Get.find<AdminController>();
    final orderController = Get.find<OrderController>();
    final bookController = Get.find<BookController>();
    if (Get.arguments == null || Get.arguments["book"] == null) {
      return const Scaffold(
        body: Center(child: Text("Data buku tidak ditemukan")),
      );
    }
    final book = Get.arguments["book"] as Book;
    final authController = Get.find<AuthController>();
    final owner = authController.bookOwner.value;

    return Scaffold(
      backgroundColor: Colors.white,
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          onPressed: () => Get.back(),
          icon: Icon(Icons.arrow_back, color: Colors.white),
        ),
        actions: [
          authController.currentUser.value is Buyer
              ? Obx(() {
                  final isFav = bookController.wishlistedIds.contains(book.id);
                  return IconButton(
                    onPressed: () {
                      bookController.addWishList(book.id);
                    },
                    icon: Icon(
                      isFav ? Icons.favorite : Icons.favorite_border,
                      color: isFav ? Colors.red : Colors.white,
                    ),
                  );
                })
              : const SizedBox(),
        ],
      ),
      body: SingleChildScrollView(
        child: BodyDetailScreenItem(book: book, owner: owner!),
      ),
      bottomNavigationBar: authController.currentUser.value is Admin
          ? book.isApproved == "pending"
                ? AdminApproveNavbar(
                    adminController: adminController,
                    book: book,
                  )
                : null
          : authController.currentUser.value is Buyer
          ? BuyerOrderNavbar(
              orderController: orderController,
              book: book,
              authController: authController,
            )
          : authController.currentUser.value is Seller
          ? null
          : null,
    );
  }
}
