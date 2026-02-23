import 'dart:developer';

import 'package:dartz/dartz.dart' show Either, left, right;
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:used_book_marketplace_app/const/app_constant.dart';
import 'package:used_book_marketplace_app/controllers/auth_controller.dart';
import 'package:used_book_marketplace_app/services/auth/model/app_user.dart';
import 'package:used_book_marketplace_app/services/book/model/book.dart';
import 'package:used_book_marketplace_app/services/order/model/order.dart';
import 'package:used_book_marketplace_app/services/order/repositories/order_repository.dart';

import 'package:used_book_marketplace_app/routes/app_routes.dart';

import '../di/application_module.dart';

class OrderController extends GetxController {
  final OrderRepository repository = locator<OrderRepository>();

  RxString buyerId = "".obs;
  RxString bookId = "".obs;
  RxString sellerId = "".obs;

  RxString bookTitle = "".obs;
  RxString bookCover = "".obs;

  RxString buyerName = "".obs;
  RxString buyerPhone = "".obs;
  RxString buyerAddress = "".obs;

  RxDouble bookPrice = 0.0.obs;
  RxDouble adminFee = 0.0.obs;
  RxDouble discountPercentage = 0.0.obs;

  Rxn<Order> currentOrder = Rxn<Order>();
  RxList<Order> orders = RxList<Order>();

  TextEditingController paymentMethod = TextEditingController();

  @override
  void onInit() {
    super.onInit();
    paymentMethod.text = PaymentMethodHelper.getName(PaymentMethod.qris);
    getOrders(Get.find<AuthController>().currentUser.value!.id);
  }

  Future<Either<String, List<Order>>> getOrders(String userId) async {
    final result = await repository.getAllOrders(userId);
    result.fold((l) => Get.snackbar("Gagal", l), (r) => orders.assignAll(r));
    return result;
  }

  Future<Either<String, Order>> storeOrder(Book book, Buyer buyer) async {
    try {
      Order newOrder = Order(
        id: '',
        buyerId: buyer.id,
        bookId: book.id,
        sellerId: book.sellerId,
        timestamps: DateTime.now(),
        bookTitle: book.title,
        bookCover: book.images[0],
        adminFee: 5000.0,
        paymentMethod: "-",
        status: 'pending',
        bookPrice: book.price,
        discountPercentage: 0.0,
        buyerName: buyer.name,
        buyerPhone: buyer.phoneNumber,
        buyerAddress: buyer.address,
      );
      final result = await repository.storeOrder(newOrder);
      return result.fold((l) => left(l), (savedOrder) {
        currentOrder.value = savedOrder;
        Get.snackbar("Sukses", "Pesanan berhasil ditambahkan");
        return right(savedOrder);
      });
    } catch (e) {
      return left('Gagal Menyimpan Pesanan: $e');
    }
  }

  Future<Either<String, String>> checkoutOrder(String orderId) async {
    log("payment Method: ${paymentMethod.text}");
    if (paymentMethod.text.isEmpty) {
      Get.snackbar("Gagal", "Pilih metode pembayaran terlebih dahulu");
      return left("Metode pembayaran kosong");
    }

    final result = await repository.checkOutOrder(
      orderId,
      currentOrder.value!.bookId,
      paymentMethod.text,
    );
    result.fold((l) => Get.snackbar("Gagal", l), (r) async {
      Get.offNamed(AppRoutes.orderConfirmation);
      await Future.delayed(const Duration(seconds: 4));
      Get.offNamed(AppRoutes.home);
    });
    return result;
  }

  Future<Either<String, void>> deleteOrder(String orderId) async {
    final result = await repository.deleteOrder(orderId);
    result.fold((l) => Get.snackbar("Gagal", l), (r) => Get.back());
    return result;
  }

  Future<Either<String, String>> cancelOrder(String orderId) async {
    final result = await repository.cancelOrder(orderId);
    result.fold(
      (l) => Get.snackbar("Gagal", l),
      (r) => Get.snackbar("Sukses", r),
    );
    return result;
  }
}
