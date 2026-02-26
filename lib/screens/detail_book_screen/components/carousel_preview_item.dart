import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:used_book_marketplace_app/services/book/model/book.dart';

class CarouselPreviewItem extends StatelessWidget {
  const CarouselPreviewItem({super.key, required this.book});

  final Book book;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.all(Radius.circular(16)),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(16),
          topRight: Radius.circular(16),
        ),
        child: CarouselSlider(
          items: book.images.map((image) {
            return Image.network(
              image,
              fit: BoxFit.cover,
              height: double.infinity,
              width: double.infinity,
            );
          }).toList(),
          options: CarouselOptions(
            autoPlay: true,
            aspectRatio: 16 / 9,
            enlargeCenterPage: true,
            viewportFraction: 1,
            height: 450,
            enableInfiniteScroll: true,
          ),
        ),
      ),
    );
  }
}
