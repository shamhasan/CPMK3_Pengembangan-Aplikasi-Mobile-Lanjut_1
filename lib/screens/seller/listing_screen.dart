import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:used_book_marketplace_app/controllers/auth_controller.dart';
import 'package:used_book_marketplace_app/controllers/book_controller.dart';
import 'package:used_book_marketplace_app/routes/app_routes.dart';
import 'package:used_book_marketplace_app/screens/widget/approval_indicator.dart';

class ListingScreen extends StatefulWidget {
  const ListingScreen({super.key});

  @override
  State<ListingScreen> createState() => _ListingScreenState();
}

class _ListingScreenState extends State<ListingScreen> {
  final bookController = Get.find<BookController>();
  final authController = Get.find<AuthController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Listing"),
        centerTitle: true,
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            onPressed: () {
              bookController.fetchOwnBooks(
                bookController.authRepository.currentUser!.uid,
              );
            },
            icon: Icon(Icons.refresh),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Obx(
          () => ListView.builder(
            itemCount: bookController.ownBooks.length,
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
                        "Book Title pressed: ${bookController.ownBooks[index]!.title}",
                      );
                      await authController.getUserById(
                        bookController.ownBooks[index]!.sellerId,
                      );
                      Get.toNamed(
                        AppRoutes.detailBookScreen,
                        arguments: {"book": bookController.ownBooks[index]},
                      );
                    },
                    child: ListTile(
                      leading: ClipRRect(
                        borderRadius: BorderRadius.circular(5),
                        child: Image.network(
                          bookController.ownBooks[index]!.images[0],
                          height: 120,
                          width: 60,
                          fit: BoxFit.cover,
                        ),
                      ),
                      title: Text(bookController.ownBooks[index]!.title),
                      subtitle: Text(bookController.ownBooks[index]!.author),
                      trailing: ApprovalIndicator(
                        book: bookController.ownBooks[index]!,
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Get.toNamed(AppRoutes.addBookScreen);
        },
        child: Icon(Icons.add),
      ),
    );
  }
}
