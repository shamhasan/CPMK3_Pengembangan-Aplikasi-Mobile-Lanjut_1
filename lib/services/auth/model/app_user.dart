abstract class AppUser {
  final String id;
  final String email;
  final String name;
  final String role;
  AppUser({
    required this.id,
    required this.email,
    required this.name,
    required this.role,
  });

  factory AppUser.fromJson(Map<String, dynamic> json) {
    final role = json['role'];

    if (role == "seller") {
      return Seller.fromJson(json);
    } else if (role == "admin") {
      return Admin.fromJson(json);
    } else {
      return Buyer.fromJson(json);
    }
  }

  Map<String, dynamic> toJson();
}

class Admin extends AppUser {
  Admin({required super.id, required super.email, required super.name})
    : super(role: 'admin');

  factory Admin.fromJson(Map<String, dynamic> json) =>
      Admin(id: json["id"], email: json["email"], name: json["name"]);

  @override
  Map<String, dynamic> toJson() => {
    "id": id,
    "email": email,
    "name": name,
    "role": role,
  };
}

class Buyer extends AppUser {
  String phoneNumber;
  String address;
  List<String> wishlist;

  int totalSales;
  Buyer({
    required super.id,
    required super.email,
    required super.name,
    required this.phoneNumber,
    required this.address,
    this.wishlist = const [],
    required this.totalSales,
  }) : super(role: 'buyer');

  factory Buyer.fromJson(Map<String, dynamic> json) => Buyer(
    id: json["id"],
    email: json["email"],
    name: json["name"],
    phoneNumber: json["phoneNumber"],
    address: json["address"],
    wishlist: json["wishlist"] != null
        ? List<String>.from(json["wishlist"])
        : [],
    totalSales: json["totalSales"],
  );

  @override
  Map<String, dynamic> toJson() => {
    "id": id,
    "email": email,
    "name": name,
    "role": role,
    "phoneNumber": phoneNumber,
    "address": address,
    "wishlist": wishlist,
    "totalSales": totalSales,
  };
}

class Seller extends AppUser {
  String phoneNumber;
  String address;

  bool isEmailVerified;
  bool isPhoneVerified;

  int level;
  double rating;
  int activeListings;
  int totalSales;

  Seller({
    required super.id,
    required super.email,
    required super.name,
    required this.phoneNumber,
    required this.address,
    required this.level,
    required this.isEmailVerified,
    required this.isPhoneVerified,
    this.rating = 0,
    required this.activeListings,
    required this.totalSales,
  }) : super(role: 'seller');

  factory Seller.fromJson(Map<String, dynamic> json) => Seller(
    id: json["id"],
    email: json["email"],
    name: json["name"],
    phoneNumber: json["phoneNumber"] ?? "",
    address: json["address"] ?? "",
    isEmailVerified: json["isEmailVerified"] ?? false,
    isPhoneVerified: json["isPhoneVerified"] ?? false,
    level: json["level"],
    rating: json["rating"]?.toDouble() ?? 0.0,
    activeListings: json["activeListings"],
    totalSales: json["totalSales"] ?? 0,
  );

  @override
  Map<String, dynamic> toJson() => {
    "id": id,
    "email": email,
    "name": name,
    "phoneNumber": phoneNumber,
    "address": address,
    "isEmailVerified": isEmailVerified,
    "isPhoneVerified": isPhoneVerified,
    "role": role,
    "level": level,
    "rating": rating,
    "activeListings": activeListings,
    "totalSales": totalSales,
  };

  String get badgeName {
    if (level == 1) {
      return "Basic Verified";
    } else if (level == 2) {
      return "Trusted Seller";
    } else {
      return "Unverified";
    }
  }
}
