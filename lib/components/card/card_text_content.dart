import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:used_book_marketplace_app/services/book/model/book.dart';

class CardTextContent extends StatelessWidget {
  const CardTextContent({super.key, required this.book});

  final Book? book;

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
          GestureDetector(
            onTap: () {
              log("${book!.title} clicked");
            },
            child: Icon(Icons.favorite_border_outlined),
          ),
        ],
      ),
    );
  }
}
