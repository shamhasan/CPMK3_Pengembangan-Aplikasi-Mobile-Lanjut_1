import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dartz/dartz.dart';
import 'package:used_book_marketplace_app/services/order/model/notification.dart';

class NotificationDataSource {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<Either<String, List<Notification>>> getNotifications(
    String sellerId,
  ) async {
    try {
      QuerySnapshot querySnapshot = await _firestore
          .collection('notifications')
          .where('sellerId', isEqualTo: sellerId)
          .get();
      print(querySnapshot.docs);
      List<Notification> notifications = querySnapshot.docs
          .map(
            (doc) => Notification.fromJson(
              doc.data() as Map<String, dynamic>,
              doc.id,
            ),
          )
          .toList();
      return right(notifications);
    } catch (e) {
      return left('Gagal Mengambil Notifikasi: $e');
    }
  }

  Future<Either<String, void>> addNotification(
    String sellerId,
    String title,
    String body,
  ) async {
    try {
      await _firestore.collection('notifications').add({
        'sellerId': sellerId,
        'title': title,
        'body': body,
        'createdAt': FieldValue.serverTimestamp(),
        'isRead': false,
      });
      return right(null);
    } catch (e) {
      return left('Gagal Menambahkan Notifikasi: $e');
    }
  }

  Future<Either<String, void>> markAsRead(String notificationId) async {
    try {
      await _firestore.collection('notifications').doc(notificationId).update({
        'isRead': true,
      });
      return right(null);
    } catch (e) {
      return left('Gagal Mengupdate Notifikasi: $e');
    }
  }

  Future<Either<String, void>> deleteNotification(String notificationId) async {
    try {
      await _firestore.collection('notifications').doc(notificationId).delete();
      return right(null);
    } catch (e) {
      return left('Gagal Menghapus Notifikasi: $e');
    }
  }
}
