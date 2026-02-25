import 'dart:developer';

import 'package:dartz/dartz.dart' show Either, left, right;
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:used_book_marketplace_app/const/app_constant.dart';
import 'package:used_book_marketplace_app/controllers/auth_controller.dart';
import 'package:used_book_marketplace_app/services/auth/model/app_user.dart';
import 'package:used_book_marketplace_app/services/book/model/book.dart';
import 'package:used_book_marketplace_app/services/book/repositories/book_repository.dart';
import 'package:used_book_marketplace_app/services/order/model/order.dart';
import 'package:used_book_marketplace_app/services/order/repositories/order_repository.dart';

import 'package:used_book_marketplace_app/routes/app_routes.dart';

import '../di/application_module.dart';

class OrderController extends GetxController {
  final OrderRepository repository = locator<OrderRepository>();
  final BookRepository bookRepository = locator<BookRepository>();
  final authController = Get.find<AuthController>();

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
  RxList<Order> buyerOrders = RxList<Order>();
  RxList<Order> sellerOrders = RxList<Order>();
  RxList<Order> cartItems = RxList<Order>();

  TextEditingController paymentMethod = TextEditingController();
  RxString selectedOrderStatus = OrderStatus.pending.name.obs;

  @override
  void onInit() {
    super.onInit();
    paymentMethod.text = PaymentMethodHelper.getName(PaymentMethod.qris);
    getOrders(Get.find<AuthController>().currentUser.value!.id);
  }

  Future<Either<String, List<Order>>> getOrders(String userId) async {
    final result = await repository.getAllOrders(userId);
    result.fold(
      (l) => Get.snackbar("Gagal", l),
      (r) => buyerOrders.assignAll(r),
    );
    return result;
  }

  Future<Either<String, List<Order>>> getCartItems(String userId) async {
    final result = await repository.getCartItems(userId);
    result.fold((l) => Get.snackbar("Gagal", l), (r) => cartItems.assignAll(r));
    return result;
  }

  Future<Either<String, Order>> storeOrder(Book book, Buyer buyer) async {
    try {
      final result = await repository.storeOrder(book, buyer);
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
      currentOrder.value!.sellerId,
    );
    result.fold((l) => Get.snackbar("Gagal", l), (r) async {
      Get.offNamed(AppRoutes.orderConfirmation);
      log(currentOrder.value!.bookTitle);
      await Future.delayed(const Duration(seconds: 4));
      Get.offNamed(AppRoutes.home);
    });
    return result;
  }

  Future<Either<String, List<Order>>> getBuyerOrders(String userId) async {
    final result = await repository.getBuyerOrders(userId);
    result.fold(
      (l) => Get.snackbar("Gagal", l),
      (r) => buyerOrders.assignAll(r),
    );
    return result;
  }

  Future<Either<String, List<Order>>> getSellerOrders(String userId) async {
    final result = await repository.getSellerOrders(userId);
    result.fold(
      (l) => Get.snackbar("Gagal", l),
      (r) => sellerOrders.assignAll(r),
    );
    return result;
  }

  Future<Either<String, void>> deleteOrder(String orderId) async {
    final result = await repository.deleteOrder(orderId);
    result.fold((l) => Get.snackbar("Gagal", l), (r) {
      getOrders(authController.currentUser.value!.id);
      Get.snackbar("Sukses", "Pesanan berhasil dihapus");
    });
    return result;
  }

  Future<Either<String, String>> cancelOrder(
    String orderId,
    String bookId,
  ) async {
    final result = await repository.cancelOrder(orderId, bookId);
    result.fold((l) => Get.snackbar("Gagal", l), (r) {
      getOrders(authController.currentUser.value!.id);
      Get.snackbar("Sukses", r);
    });
    return result;
  }

  Future<Either<String, Book?>> getBookById(String bookId) async {
    return await bookRepository.getBookById(bookId);
  }

  Future<Either<String, String>> updateOrderStatus(String orderId) async {
    final result = await repository.updateOrderStatus(
      orderId,
      selectedOrderStatus.value,
    );
    result.fold(
      (l) => Get.snackbar("Gagal", l),
      (r) => Get.snackbar("Sukses", r),
    );
    return result;
  }

  Future<Either<String, Map<String, dynamic>>> fetchOrderDetail(
    String bookId,
    Order? order,
  ) async {
    final result = await repository.getOrderDetail(bookId);
    return result.fold((l) => left(l), (data) {
      if (order != null) {
        selectedOrderStatus.value = order.status;
      }
      return right(data);
    });
  }

  Future<Map<String, dynamic>> loadDetailData() async {
    final args = Get.arguments;

    if (args == null) throw "Data tidak ditemukan";

    final Order? order = args['order'] is Order ? args['order'] as Order : null;
    final String? bookId = args['bookId'] ?? args['book'];

    if (bookId == null) throw "ID Buku tidak ditemukan";

    final result = await fetchOrderDetail(bookId, order);

    return result.fold(
      (error) => throw error,
      (data) => {
        'book': data['book'],
        'order': order,
        'seller': data['seller'],
      },
    );
  }
}
