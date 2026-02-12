// ignore_for_file: public_member_api_docs, sort_constructors_first
class Review {
  final String id;
  final String buyerId;
  final String orderId;
  final String sellerId;
  final double rating;
  final String comment;
  final DateTime createdAt;
  Review({
    required this.id,
    required this.buyerId,
    required this.orderId,
    required this.sellerId,
    required this.rating,
    required this.comment,
    required this.createdAt,
  });

  factory Review.fromJson(Map<String, dynamic> json) => Review(
    id: json['id'],
    buyerId: json['buyer_id'],
    orderId: json['order_id'],
    sellerId: json['seller_id'],
    rating: json['rating'],
    comment: json['comment'],
    createdAt: DateTime.parse(json['created_at']),
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'buyer_id': buyerId,
    'order_id': orderId,
    'seller_id': sellerId,
    'rating': rating,
    'comment': comment,
    'created_at': createdAt.toIso8601String(),
  };
}
