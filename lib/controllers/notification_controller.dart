import 'dart:developer';

import 'package:get/get.dart';
import 'package:used_book_marketplace_app/controllers/auth_controller.dart';
import 'package:used_book_marketplace_app/di/application_module.dart';
import 'package:used_book_marketplace_app/services/order/model/notification.dart';
import 'package:used_book_marketplace_app/services/order/repositories/notification_repository.dart';

class NotificationController extends GetxController {
  final NotificationRepository _repository = locator<NotificationRepository>();

  RxList<Notification> notifications = RxList<Notification>();
  final AuthController authController = Get.find<AuthController>();

  @override
  void onReady() {
    super.onReady();
    log("Notification seller id ${authController.currentUser.value!.id}");
  }

  Future<void> getNotifications(String sellerId) async {
    final notifications = await _repository.getNotifications(sellerId);
    notifications.fold(
      (error) {
        Get.snackbar("Error", error.toString());
        log("notification Error: $error");
      },
      (notification) {
        this.notifications.assignAll(notification);
        log("notification: ${notification.length}");
      },
    );
  }

  Future<void> markAsRead(String notificationId) async {
    final result = await _repository.markAsRead(notificationId);
    result.fold(
      (error) {
        Get.snackbar("Error", error.toString());
      },
      (notifications) {
        getNotifications(authController.currentUser.value!.id);
      },
    );
  }

  Future<void> deleteNotification(String notificationId) async {
    final result = await _repository.deleteNotification(notificationId);
    result.fold(
      (error) {
        Get.snackbar("Error", error.toString());
      },
      (notifications) {
        getNotifications(authController.currentUser.value!.id);
      },
    );
  }
}
