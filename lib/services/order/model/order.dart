class Order {
  final String id;
  final String buyerId;
  final String bookId;
  final String sellerId;
  final DateTime timestamps;
  final String status;

  final double bookPrice;
  final double adminFee;
  final int discount;
  final String? voucherCode;

  final String bookTitle;
  final List<String> bookImage;

  Order({
    required this.id,
    required this.buyerId,
    required this.bookId,
    required this.sellerId,
    required this.timestamps,
    required this.status,
    required this.bookPrice,
    required this.adminFee,
    this.discount = 0,
    this.voucherCode,
    required this.bookTitle,
    required this.bookImage,
  });

  double get totalPrice {
    double discountNominal = bookPrice * (discount / 100);
    return (bookPrice - discountNominal) + adminFee;
  }

  factory Order.fromJson(Map<String, dynamic> json) => Order(
    id: json['id'] ?? "",
    buyerId: json['buyer_id'] ?? "",
    bookId: json['book_id'] ?? "",
    sellerId: json['seller_id'] ?? "",
    timestamps: DateTime.parse(json['timestamps']),
    status: json['status'] ?? "",
    bookPrice: json['book_price'] ?? 0,
    adminFee: json['admin_fee'] ?? 0,
    discount: json['discount'] ?? 0,
    voucherCode: json['voucher_code'] ?? "",
    bookTitle: json['book_title'],
    bookImage: List<String>.from(json['book_image'] ?? []),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "buyer_id": buyerId,
    "book_id": bookId,
    "seller_id": sellerId,
    "timestamps": timestamps.toIso8601String(),
    "status": status,
    "book_price": bookPrice,
    "admin_fee": adminFee,
    "discount": discount,
    "voucher_code": voucherCode,
    "total_price": totalPrice,
    "book_title": bookTitle,
    "book_image": bookImage,
  };
}
