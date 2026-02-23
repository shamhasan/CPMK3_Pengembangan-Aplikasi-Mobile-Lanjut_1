import 'package:flutter/material.dart';
import 'package:used_book_marketplace_app/controllers/book_controller.dart';
import 'package:used_book_marketplace_app/services/book/model/book.dart';

class ApprovalIndicator extends StatelessWidget {
  const ApprovalIndicator({super.key, required this.book});

  final Book book;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(
          color: book.isApproved == "approved"
              ? Colors.green
              : book.isApproved == "pending"
              ? Colors.orange
              : Colors.red,
        ),
        borderRadius: BorderRadius.circular(15),
      ),
      child: Padding(
        padding: const EdgeInsets.all(4.0),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              book.isApproved == "approved"
                  ? "Approved"
                  : book.isApproved == "pending"
                  ? "Pending"
                  : "Rejected",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: book.isApproved == "approved"
                    ? Colors.green
                    : book.isApproved == "pending"
                    ? Colors.orange
                    : Colors.red,
              ),
            ),
            SizedBox(width: 5),
            Container(
              height: 5,
              width: 5,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: book.isApproved == "approved"
                    ? Colors.green
                    : book.isApproved == "pending"
                    ? Colors.orangeAccent
                    : Colors.red,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
