class Voucher {
  final String id;
  final String voucherCode;
  final int discount;
  final bool isActive;
  Voucher({
    required this.id,
    required this.voucherCode,
    required this.discount,
    required this.isActive,
  });

  factory Voucher.fromJson(Map<String, dynamic> json) => Voucher(
    id: json['id'],
    voucherCode: json['voucher_coode'],
    discount: json['discount'],
    isActive: json['is_active'],
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'voucher_code': voucherCode,
    'discount': discount,
    'is_active': isActive,
  };
}
