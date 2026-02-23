import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:used_book_marketplace_app/components/card/card_body_item.dart';
import 'package:used_book_marketplace_app/controllers/auth_controller.dart';
import 'package:used_book_marketplace_app/controllers/book_controller.dart';
import 'package:used_book_marketplace_app/routes/app_routes.dart';

class HomeScreenCardBuilder extends StatelessWidget {
  const HomeScreenCardBuilder({
    super.key,
    required this.bookController,
    required this.authController,
  });

  final BookController bookController;
  final AuthController authController;

  @override
  Widget build(BuildContext context) {
    var visibleBooks = bookController.visibleBooks;

    if (visibleBooks.isEmpty) {
      return SizedBox(
        height: MediaQuery.of(context).size.height * 0.5,
        child: Center(child: Text("Buku tidak ditemukan")),
      );
    }

    return GridView.builder(
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 1,
        mainAxisSpacing: 8,
        crossAxisSpacing: 8,
        childAspectRatio: 0.65,
      ),
      itemCount: visibleBooks.length,
      itemBuilder: (context, index) {
        final book = visibleBooks[index];
        return GestureDetector(
          onTap: () async {
            await authController.getUserById(book!.sellerId);
            Get.toNamed(AppRoutes.detailBookScreen, arguments: {'book': book});
            log("Get.toNamed(DetailScreen/${book!.id})");
          },
          child: CardBodyItem(
            bookController: bookController,
            book: book,
            authController: authController,
          ),
        );
      },
    );
  }
}
