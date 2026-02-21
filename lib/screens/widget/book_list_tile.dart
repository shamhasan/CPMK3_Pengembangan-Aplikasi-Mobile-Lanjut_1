import 'package:flutter/material.dart';
import 'package:used_book_marketplace_app/controllers/book_controller.dart';
import 'package:used_book_marketplace_app/screens/widget/approval_indicator.dart';
import 'package:used_book_marketplace_app/services/book/model/book.dart';

class BookListTile extends StatelessWidget {
  const BookListTile({super.key, required this.book});

  final Book book;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: ClipRRect(
        borderRadius: BorderRadius.circular(5),
        child: Image.network(
          book.images[0],
          height: 120,
          width: 60,
          fit: BoxFit.cover,
        ),
      ),
      title: Text(book.title),
      subtitle: Text(book.author),
      trailing: ApprovalIndicator(book: book),
    );
  }
}
