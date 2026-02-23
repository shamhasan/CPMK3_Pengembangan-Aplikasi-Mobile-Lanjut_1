class Order {
  final String id;
  final String buyerId;
  final String bookId;
  final String sellerId;
  final DateTime timestamps;
  final String status;

  final double bookPrice;
  final double adminFee;
  final double discountPercentage;
  final String? voucherCode;
  final String paymentMethod;

  final String bookTitle;
  final String bookCover;

  final String buyerName;
  final String buyerPhone;
  final String buyerAddress;

  Order({
    required this.id,
    required this.buyerId,
    required this.bookId,
    required this.sellerId,
    required this.timestamps,
    required this.status,
    required this.bookPrice,
    required this.adminFee,
    required this.discountPercentage,
    this.voucherCode,
    required this.paymentMethod,
    required this.bookTitle,
    required this.bookCover,
    required this.buyerName,
    required this.buyerPhone,
    required this.buyerAddress,
  });

  double get totalPrice {
    double discountNominal = bookPrice * (discountPercentage / 100);
    return (bookPrice - discountNominal) + adminFee;
  }

  factory Order.fromJson(Map<String, dynamic> json) => Order(
    id: json['id'] ?? "",
    buyerId: json['buyer_id'] ?? "",
    bookId: json['book_id'] ?? "",
    sellerId: json['seller_id'] ?? "",
    timestamps: DateTime.parse(json['timestamps']),
    status: json['status'] ?? "",
    bookPrice: json['book_price']?.toDouble() ?? 0.0,
    adminFee: json['admin_fee']?.toDouble() ?? 0.0,
    discountPercentage: json['discount_percentage']?.toDouble() ?? 0.0,
    voucherCode: json['voucher_code'] ?? "",
    paymentMethod: json['payment_method'] ?? "",
    bookTitle: json['book_title'] ?? "",
    bookCover: json['book_cover'] ?? "",
    buyerName: json['buyer_name'] ?? "",
    buyerPhone: json['buyer_phone'] ?? "",
    buyerAddress: json['buyer_address'] ?? "",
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
    "discount_percentage": discountPercentage,
    "voucher_code": voucherCode,
    "payment_method": paymentMethod,
    "total_price": totalPrice,
    "book_title": bookTitle,
    "book_cover": bookCover,
    "buyer_name": buyerName,
    "buyer_phone": buyerPhone,
    "buyer_address": buyerAddress,
  };
}
