import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:used_book_marketplace_app/controllers/book_controller.dart';

class CategoryOptionsBar extends StatelessWidget {
  const CategoryOptionsBar({super.key, required this.bookController});

  final BookController bookController;

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Kategori",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          Container(
            height: 25,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: bookController.categoryOptions.length,
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.only(right: 4.0),
                  child: OutlinedButton(
                    onPressed: () {
                      log("Kategori: ${bookController.categoryOptions[index]}");
                    },
                    child: Text(bookController.categoryOptions[index]),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
