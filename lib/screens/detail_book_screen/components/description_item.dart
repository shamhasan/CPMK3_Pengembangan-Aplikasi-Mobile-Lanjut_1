import 'package:flutter/material.dart';
import 'package:used_book_marketplace_app/services/book/model/book.dart';

class DescriptionItem extends StatelessWidget {
  const DescriptionItem({super.key, required this.book});

  final Book book;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Description",
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 4),
        Text(book.description),
      ],
    );
  }
}
