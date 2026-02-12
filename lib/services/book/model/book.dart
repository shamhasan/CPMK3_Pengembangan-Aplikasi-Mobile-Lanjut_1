import 'dart:convert';

// ignore_for_file: public_member_api_docs, sort_constructors_first

class Book {
  final String id;
  final String sellerId;
  final String title;
  final String author;
  final String conditionLevel;
  final List<String> images;
  final bool isApproved;
  final double price;
  final String status;

  Book({
    required this.id,
    required this.sellerId,
    required this.title,
    required this.author,
    required this.conditionLevel,
    required this.images,
    required this.isApproved,
    required this.price,
    required this.status,
  });

  bool get isValidPhotoCount => images.length >= 4;

  String get conditionText {
    switch (conditionLevel) {
      case 'A':
        return 'Like New';
      case 'B':
        return 'Very Good';
      case 'C':
        return 'Good';
      case 'D':
        return 'Needs Atention';
      default:
        return 'Unknown';
    }
  }

  factory Book.fromJson(Map<String, dynamic> json) => Book(
    id: json['id'],
    sellerId: json['sellerId'],
    title: json['title'],
    author: json['author'],
    conditionLevel: json['conditionLevel'],
    images: json['images'],
    isApproved: json['isApproved'],
    price: json['price'],
    status: json['status'],
  );

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      'sellerId': sellerId,
      'title': title,
      'author': author,
      'conditionLevel': conditionLevel,
      'images': images,
      'inApproved': isApproved,
      'price': price,
      'status': status,
    };
  }
}
