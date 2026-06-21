import 'package:flutter/material.dart';
import 'package:used_book_marketplace_app/services/auth/model/app_user.dart';
import 'package:used_book_marketplace_app/services/book/model/book.dart';

class SellerAndTitleItem extends StatelessWidget {
  const SellerAndTitleItem({
    super.key,
    required this.owner,
    required this.book,
  });

  final AppUser owner;
  final Book book;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Column(
          children: [
            Container(
              height: 40,
              width: 40,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.blue,
                image: DecorationImage(
                  image: NetworkImage(
                    "https://static.vecteezy.com/system/resources/thumbnails/009/292/244/small/default-avatar-icon-of-social-media-user-vector.jpg",
                  ),
                  fit: BoxFit.cover,
                ),
                border: Border.all(color: Colors.grey),
              ),
            ),
            SizedBox(height: 4),
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(4),
                color: Colors.green,
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 4.0,
                  vertical: 1.0,
                ),
                child: Text((owner as Seller).rating.toString() + "⭐"),
              ),
            ),
          ],
        ),
        SizedBox(width: 8),
        Expanded(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                book.title,
                overflow: TextOverflow.ellipsis,
                maxLines: 2,
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              Text(
                (owner as Seller).address.isEmpty
                    ? "Indonesia" + "\n" + (owner as Seller).phoneNumber
                    : (owner as Seller).address +
                          "\n" +
                          (owner as Seller).phoneNumber,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
