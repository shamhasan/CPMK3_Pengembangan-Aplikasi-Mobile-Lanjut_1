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
    } else if (role == "buyer") {
      return Buyer.fromJson(json);
    } else {
      return Admin.fromJson(json);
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
  Map<String, dynamic> toJson() => {"id": id, "email": email, "name": name};
}

class Buyer extends AppUser {
  Buyer({required super.id, required super.email, required super.name})
    : super(role: 'buyer');

  factory Buyer.fromJson(Map<String, dynamic> json) =>
      Buyer(id: json["id"], email: json["email"], name: json["name"]);

  @override
  Map<String, dynamic> toJson() => {"id": id, "email": email, "name": name};
}

class Seller extends AppUser {
  String phoneNumber;
  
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
