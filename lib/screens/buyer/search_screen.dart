import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:used_book_marketplace_app/controllers/auth_controller.dart';
import 'package:used_book_marketplace_app/controllers/book_controller.dart';
import 'package:used_book_marketplace_app/routes/app_routes.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final bookController = Get.find<BookController>();
  final authController = Get.find<AuthController>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Padding(
          padding: const EdgeInsets.only(
            top: 16.0,
            right: 8,
            left: 4,
            bottom: 16,
          ),
          child: TextField(
            controller: bookController.searchController,
            decoration: InputDecoration(
              hintText:
                  "Cari Buku atau Penulis (Pastikan Penulisan Kapital Sesuai)",
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              suffixIcon: IconButton(
                icon: Icon(Icons.search),
                onPressed: () {
                  bookController.searchBooks();
                },
              ),
            ),
          ),
        ),
      ),
      body: Obx(() {
        if (bookController.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        } else {
          if (bookController.searchedBooks.isEmpty) {
            return const Center(child: Text("Buku tidak ditemukan"));
          }
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: ListView.builder(
              itemCount: bookController.searchedBooks.length,
              itemBuilder: (context, index) {
                final book = bookController.searchedBooks[index];
                return GestureDetector(
                  onTap: () async {
                    await authController.getUserById(book!.sellerId);
                    Get.toNamed(
                      AppRoutes.detailBookScreen,
                      arguments: {'book': book},
                    );
                    log("Book id : ${book.id}");
                  },
                  child: Container(
                    margin: const EdgeInsets.symmetric(vertical: 8),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.shade200,
                          spreadRadius: 2,
                          blurRadius: 5,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: ListTile(
                      leading: Image.network(book!.images[0]),
                      title: Text(book.title),
                      subtitle: Text("Penulis : ${book.author}"),
                      trailing: Text("Rp ${book.price}"),
                    ),
                  ),
                );
              },
            ),
          );
        }
      }),
    );
  }
}
