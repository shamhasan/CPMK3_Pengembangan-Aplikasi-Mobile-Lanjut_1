import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:used_book_marketplace_app/controllers/auth_controller.dart';
import 'package:used_book_marketplace_app/controllers/book_controller.dart';
import 'package:used_book_marketplace_app/routes/app_routes.dart';

class WishlistScreen extends StatefulWidget {
  const WishlistScreen({super.key});

  @override
  State<WishlistScreen> createState() => _WishlistScreenState();
}

class _WishlistScreenState extends State<WishlistScreen> {
  final bookController = Get.find<BookController>();

  @override
  void initState() {
    super.initState();
    log("message: ${bookController.wishListBooks.length}");
  }

  @override
  Widget build(BuildContext context) {
    final authController = Get.find<AuthController>();
    return Scaffold(
      appBar: AppBar(title: const Text("Wishlist Saya"), centerTitle: true),
      body: Obx(() {
        if (bookController.wishListBooks.isEmpty) {
          return const Center(child: Text("Belum ada buku di wishlist kamu"));
        }

        return ListView.builder(
          itemCount: bookController.wishListBooks.length,
          itemBuilder: (context, index) {
            final book = bookController.wishListBooks[index];
            if (book == null) return const SizedBox();

            return Card(
              margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              child: ListTile(
                leading: Image.network(
                  book.images.first,
                  width: 50,
                  height: 50,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => const Icon(Icons.book),
                ),
                title: Text(
                  book.title,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Text("${book.author}\nRp ${book.price}"),
                trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                onTap: () async {
                  await authController.getUserById(book.sellerId);
                  Get.toNamed(
                    AppRoutes.detailBookScreen,
                    arguments: {"book": book},
                  );
                },
              ),
            );
          },
        );
      }),
    );
  }
}
