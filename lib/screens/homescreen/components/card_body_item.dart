import 'package:flutter/material.dart';
import 'package:used_book_marketplace_app/screens/homescreen/components/card_header_content.dart';
import 'package:used_book_marketplace_app/screens/homescreen/components/card_text_content.dart';
import 'package:used_book_marketplace_app/controllers/auth_controller.dart';
import 'package:used_book_marketplace_app/controllers/book_controller.dart';
import 'package:used_book_marketplace_app/services/book/model/book.dart';

class CardBodyItem extends StatelessWidget {
  const CardBodyItem({
    super.key,
    required this.bookController,
    required this.authController,
    required this.book,
  });

  final BookController bookController;
  final AuthController authController;
  final Book? book;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(color: Colors.black26, blurRadius: 4, offset: Offset(0, 2)),
        ],
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CardHeaderContent(
              bookController: bookController,
              book: book,
              authController: authController,
            ),
            Container(
              height: 300,
              width: double.infinity,
              child: ClipPath(
                child: Image.network(book!.images[0], fit: BoxFit.cover),
              ),
            ),
            CardTextContent(book: book, bookController: bookController),
          ],
        ),
      ),
    );
  }
}
