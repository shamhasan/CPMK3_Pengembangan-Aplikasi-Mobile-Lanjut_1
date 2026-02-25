import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:get/get_state_manager/get_state_manager.dart';
import 'package:used_book_marketplace_app/controllers/book_controller.dart';
import 'package:used_book_marketplace_app/services/book/model/book.dart';

class CardTextContent extends StatelessWidget {
  const CardTextContent({
    super.key,
    required this.book,
    required this.bookController,
  });

  final Book? book;
  final BookController bookController;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            book!.title,
            overflow: TextOverflow.fade,
            maxLines: 2,
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
          ),
          Text(book!.author, style: TextStyle(fontSize: 16)),
          Text(
            "Rp. ${book!.price}",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          Container(
            decoration: BoxDecoration(
              border: Border.all(color: Colors.green),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 8.0,
                vertical: 2.0,
              ),
              child: Text(
                "Kondisi: ${book!.conditionLevel}",
                style: TextStyle(fontSize: 12),
              ),
            ),
          ),
          SizedBox(height: 12),
          Obx(() {
            final isFav = bookController.wishlistedIds.contains(book!.id);
            return GestureDetector(
              onTap: () {
                log("${book!.title} clicked");
                bookController.addWishList(book!.id);
              },
              child: Icon(
                isFav ? Icons.favorite : Icons.favorite_border_outlined,
                color: isFav ? Colors.red : Colors.black,
              ),
            );
          }),
        ],
      ),
    );
  }
}
