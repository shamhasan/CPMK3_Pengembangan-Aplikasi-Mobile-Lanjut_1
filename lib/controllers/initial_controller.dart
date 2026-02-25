import 'package:get/get.dart';
import 'package:used_book_marketplace_app/controllers/auth_controller.dart';
import 'package:used_book_marketplace_app/controllers/book_controller.dart';
import 'package:used_book_marketplace_app/controllers/order_controller.dart';

class InitialController extends GetxController {
  final bookController = Get.find<BookController>();
  final orderController = Get.find<OrderController>();
  final authController = Get.find<AuthController>();

  @override
  Future<void> onInit() async {
    super.onInit();
    await authController.getCurrentUser();
    await bookController.getVisibleBooks();
    await orderController.getOrders(authController.currentUser.value!.id);
  }
}
