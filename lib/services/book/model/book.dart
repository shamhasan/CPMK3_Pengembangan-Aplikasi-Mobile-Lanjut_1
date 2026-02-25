import 'package:used_book_marketplace_app/const/app_constant.dart';

class Book {
  final String id;
  final String sellerId;
  final String title;
  final String author;
  final String conditionLevel;
  final List<String> images;
  final String isApproved;
  final double price;
  final String status;
  final String description;
  final String category;
  final int weight;
  final int stock;
  final String? isbn;
  final String? rejectionNotes;
  final String publisher;
  final int yearPublished;
  final String language;
  final DateTime createdAt;

  Book({
    required this.id,
    required this.sellerId,
    required this.title,
    required this.author,
    this.conditionLevel = 'C',
    this.images = const [],
    this.isApproved = 'approved',
    this.price = 0.0,
    this.status = "available",
    this.description = '',
    this.category = 'Umum',
    this.weight = 500,
    this.stock = 1,
    this.isbn = '',
    this.rejectionNotes = '',
    this.publisher = '-',
    this.yearPublished = 2024,
    this.language = 'Indonesia',
    DateTime? createdAt,
  }) : this.createdAt = createdAt ?? DateTime.now();

  String get conditionText {
    switch (conditionLevel) {
      case 'A':
        return 'Like New';
      case 'B':
        return 'Very Good';
      case 'C':
        return 'Good';
      case 'D':
        return 'Needs Attention';
      default:
        return 'Unknown';
    }
  }

  factory Book.fromJson(Map<String, dynamic> json) => Book(
    id: json['id'] as String? ?? '',
    sellerId: json['sellerId'] as String? ?? '',
    title: json['title'] as String? ?? 'No Title',
    author: json['author'] as String? ?? 'Unknown Author',
    conditionLevel: json['conditionLevel'] as String? ?? 'C',
    images: List<String>.from(json['images'] ?? []),
    isApproved: json['isApproved'] as String? ?? 'pending',
    price: (json['price'] as num?)?.toDouble() ?? 0.0,
    status: json['status'] as String? ?? 'available',
    description: json['description'] as String? ?? '',
    category: json['category'] as String? ?? 'Umum',
    weight: json['weight'] as int? ?? 500,
    stock: json['stock'] as int? ?? 1,
    isbn: json['isbn'] as String? ?? '',
    rejectionNotes: json['rejectionNotes'] as String? ?? '',
    publisher: json['publisher'] as String? ?? '-',
    yearPublished: json['yearPublished'] as int? ?? 2024,
    language: json['language'] as String? ?? 'Indonesia',
    createdAt: json['createdAt'] != null
        ? (json['createdAt'] as dynamic).toDate()
        : DateTime.now(),
  );

  Book copyWith({
    String? id,
    String? sellerId,
    String? title,
    String? author,
    String? conditionLevel,
    List<String>? images,
    String? isApproved,
    double? price,
    String? status,
    String? description,
    String? category,
    int? weight,
    int? stock,
    String? isbn,
    String? rejectionNotes,
    String? publisher,
    int? yearPublished,
    String? language,
    DateTime? createdAt,
  }) {
    return Book(
      id: id ?? this.id,
      sellerId: sellerId ?? this.sellerId,
      title: title ?? this.title,
      author: author ?? this.author,
      conditionLevel: conditionLevel ?? this.conditionLevel,
      images: images ?? this.images,
      isApproved: isApproved ?? this.isApproved,
      price: price ?? this.price,
      status: status ?? this.status,
      description: description ?? this.description,
      category: category ?? this.category,
      weight: weight ?? this.weight,
      stock: stock ?? this.stock,
      isbn: isbn ?? this.isbn,
      rejectionNotes: rejectionNotes ?? this.rejectionNotes,
      publisher: publisher ?? this.publisher,
      yearPublished: yearPublished ?? this.yearPublished,
      language: language ?? this.language,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      'sellerId': sellerId,
      'title': title,
      'author': author,
      'conditionLevel': conditionLevel,
      'images': images,
      'isApproved': isApproved,
      'price': price,
      'status': status,
      'description': description,
      'category': category,
      'weight': weight,
      'stock': stock,
      'isbn': isbn,
      'rejectionNotes': rejectionNotes,
      'publisher': publisher,
      'yearPublished': yearPublished,
      'language': language,
      'createdAt': createdAt,
    };
  }
}
