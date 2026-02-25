import 'package:dartz/dartz.dart';
import 'package:used_book_marketplace_app/services/order/datasources.dart/notification_data_source.dart';
import 'package:used_book_marketplace_app/services/order/model/notification.dart';

class NotificationRepository {
  final NotificationDataSource _dataSource = NotificationDataSource();

  Future<Either<String, List<Notification>>> getNotifications(
    String sellerId,
  ) async {
    return await _dataSource.getNotifications(sellerId);
  }

  Future<Either<String, void>> addNotification(
    String sellerId,
    String title,
    String body,
  ) async {
    return await _dataSource.addNotification(sellerId, title, body);
  }

  Future<Either<String, void>> markAsRead(String notificationId) async {
    return await _dataSource.markAsRead(notificationId);
  }

  Future<Either<String, void>> deleteNotification(String notificationId) async {
    return await _dataSource.deleteNotification(notificationId);
  }
}
