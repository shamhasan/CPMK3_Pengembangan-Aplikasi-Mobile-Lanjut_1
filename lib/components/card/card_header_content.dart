import 'package:flutter/material.dart';
import 'package:used_book_marketplace_app/controllers/auth_controller.dart';
import 'package:used_book_marketplace_app/controllers/book_controller.dart';
import 'package:used_book_marketplace_app/services/auth/model/app_user.dart';
import 'package:used_book_marketplace_app/services/book/model/book.dart';
import 'package:used_book_marketplace_app/utils/time_utils.dart';

class CardHeaderContent extends StatelessWidget {
  const CardHeaderContent({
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
      height: 60,
      color: Colors.white,
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Row(
          children: [
            Container(
              height: double.infinity,
              width: 50,
              decoration: BoxDecoration(
                color: Colors.blue,
                shape: BoxShape.circle,
              ),
            ),
            SizedBox(width: 8),
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      bookController.sellerNames[book!.sellerId] ??
                          "Loading...",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    SizedBox(width: 4),
                    if (authController.currentUser.value?.role is Seller)
                      if ((authController.currentUser.value?.role as Seller)
                              .level >=
                          2)
                        Icon(Icons.verified, color: Colors.blue),
                  ],
                ),
                Text(
                  TimeUtils.getTimeAgo(book!.createdAt),
                  style: TextStyle(fontSize: 12),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
