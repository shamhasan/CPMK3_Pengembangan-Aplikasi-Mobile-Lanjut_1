import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:used_book_marketplace_app/controllers/auth_controller.dart';
import 'package:used_book_marketplace_app/controllers/book_controller.dart';
import 'package:used_book_marketplace_app/routes/app_routes.dart';
import 'package:used_book_marketplace_app/screens/widget/book_list_tile.dart';

class AdminDashboardScreen extends StatefulWidget {
  const AdminDashboardScreen({super.key});

  @override
  State<AdminDashboardScreen> createState() => _AdminDashboardScreenState();
}

class _AdminDashboardScreenState extends State<AdminDashboardScreen> {
  final bookController = Get.find<BookController>();
  final authController = Get.find<AuthController>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Admin Dashboard"),
        actions: [
          IconButton(
            onPressed: () async {
              await bookController.getPendingBooks();
            },
            icon: Icon(Icons.refresh),
          ),
        ],
      ),
      body: SingleChildScrollView(
        physics: BouncingScrollPhysics(),
        child: Obx(
          () => ListView.builder(
            itemCount: bookController.books.length,
            shrinkWrap: true,
            physics: ScrollPhysics(),
            itemBuilder: (context, index) {
              return Padding(
                padding: const EdgeInsets.only(
                  bottom: 8.0,
                  right: 8.0,
                  left: 8.0,
                ),
                child: Container(
                  height: 70,
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey),
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: GestureDetector(
                    onTap: () async {
                      log(
                        "Book Title pressed: ${bookController.books[index]!.title}",
                      );
                      final selectedBook = bookController.books[index]!;

                      await authController.getUserById(selectedBook.sellerId);
                      Get.toNamed(
                        AppRoutes.detailBookScreen,
                        arguments: {"book": selectedBook},
                      );
                    },
                    child: BookListTile(book: bookController.books[index]!),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
