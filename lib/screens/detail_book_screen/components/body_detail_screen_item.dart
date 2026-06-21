import 'package:flutter/material.dart';
import 'package:used_book_marketplace_app/screens/detail_book_screen/components/carousel_preview_item.dart';
import 'package:used_book_marketplace_app/screens/detail_book_screen/components/description_item.dart';
import 'package:used_book_marketplace_app/screens/detail_book_screen/components/detail_book_item.dart';
import 'package:used_book_marketplace_app/screens/detail_book_screen/components/seller_and_title_item.dart';
import 'package:used_book_marketplace_app/services/auth/model/app_user.dart';
import 'package:used_book_marketplace_app/services/book/model/book.dart';

class BodyDetailScreenItem extends StatelessWidget {
  const BodyDetailScreenItem({
    super.key,
    required this.book,
    required this.owner,
  });

  final Book book;
  final AppUser owner;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CarouselPreviewItem(book: book),
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SellerAndTitleItem(owner: owner, book: book),
              Divider(color: Colors.grey),
              SizedBox(height: 16),
              DetailBookItem(book: book),
              SizedBox(height: 16),
              Divider(color: Colors.grey),
              DescriptionItem(book: book),
              SizedBox(height: 16),
            ],
          ),
        ),
      ],
    );
  }
}
