import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:used_book_marketplace_app/components/card/card_body_item.dart';
import 'package:used_book_marketplace_app/controllers/auth_controller.dart';
import 'package:used_book_marketplace_app/controllers/book_controller.dart';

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
    return GridView.builder(
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 1,
        mainAxisSpacing: 8,
        crossAxisSpacing: 8,
        childAspectRatio: 0.65,
      ),
      itemCount: bookController.books.length,
      itemBuilder: (context, index) {
        final book = bookController.books[index];
        if (book == null) return const SizedBox();
        return GestureDetector(
          onTap: () {
            log("Get.toNamed(DetailScreen/${book.id})");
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
