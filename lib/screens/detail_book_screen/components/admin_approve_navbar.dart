import 'package:flutter/material.dart';
import 'package:used_book_marketplace_app/controllers/admin_controller.dart';
import 'package:used_book_marketplace_app/services/book/model/book.dart';

class AdminApproveNavbar extends StatelessWidget {
  const AdminApproveNavbar({
    super.key,
    required this.adminController,
    required this.book,
  });

  final AdminController adminController;
  final Book book;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.blue[50],
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(16),
          topRight: Radius.circular(16),
        ),
      ),
      padding: EdgeInsets.all(8),
      child: Row(
        children: [
          Expanded(
            child: ElevatedButton(
              onPressed: () {
                adminController.approvedBook(book.id, book.sellerId);
              },
              child: Text("Approved"),
            ),
          ),
          SizedBox(width: 16),
          Container(
            width: 100,
            child: ElevatedButton(
              onPressed: () {
                adminController.rejectBook(
                  book.id,
                  adminController.reasonController.text,
                );
              },
              child: Text("Reject"),
            ),
          ),
        ],
      ),
    );
  }
}
