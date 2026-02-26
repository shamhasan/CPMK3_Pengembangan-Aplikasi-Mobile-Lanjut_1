enum OrderStatus { pending, processing, shipped, completed, failed, cancelled }

enum BookStatus { available, reserved }

enum PaymentMethod { cash, qris, ewallet }

enum Role { Buyer, Seller }

class PaymentMethodHelper {
  static String getName(PaymentMethod method) {
    switch (method) {
      case PaymentMethod.cash:
        return "Cash";
      case PaymentMethod.qris:
        return "QRIS";
      case PaymentMethod.ewallet:
        return "E-Wallet";
    }
  }
}
