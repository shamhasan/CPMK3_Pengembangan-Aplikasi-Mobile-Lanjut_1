import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart' hide Order;
import 'package:dartz/dartz.dart' hide Order;
import 'package:used_book_marketplace_app/services/order/model/order.dart';

class OrderRepository {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<Either<String, List<Order>>> getAllOrders(String userId) async {
    try {
      QuerySnapshot querySnapshot = await _firestore
          .collection('orders')
          .where('buyer_id', isEqualTo: userId)
          .get();
      List<Order> orders = querySnapshot.docs
          .map((doc) => Order.fromJson(doc.data() as Map<String, dynamic>))
          .toList();
      return right(orders);
    } catch (e) {
      return left('Gagal Mengambil Pesanan: $e');
    }
  }

  Future<Either<String, Order>> storeOrder(Order newOrder) async {
    try {
      DocumentReference docRef = _firestore.collection('orders').doc();
      Map<String, dynamic> orderData = newOrder.toJson();
      orderData['id'] = docRef.id;
      await docRef.set(orderData);
      return right(Order.fromJson(orderData));
    } catch (e) {
      return left('Gagal Menyimpan Pesanan: $e');
    }
  }

  Future<Either<String, String>> checkOutOrder(
    String orderId,
    String bookId,
    String paymentMethod,
  ) async {
    log("orderId yang dikirim: '$orderId'");
    log("bookId yang dikirim: '$bookId'");
    try {
      await _firestore.runTransaction((transaction) async {
        final bookRef = _firestore.collection("books").doc(bookId);
        final orderRef = _firestore.collection("orders").doc(orderId);

        final bookSnap = await transaction.get(bookRef);

        if (!bookSnap.exists) {
          return left("Buku tidak ditemukan");
        }

        final currentStock = bookSnap.data()?['stock'] as int;

        if (currentStock <= 0) {
          return left("Stock buku tidak mencukupi");
        }

        Map<String, dynamic> orderData = {
          'status': 'checkout',
          'payment_method': paymentMethod,
        };

        transaction.update(orderRef, orderData);
        transaction.update(bookRef, {'stock': currentStock - 1});
        if (currentStock - 1 == 0) {
          transaction.update(bookRef, {'status': 'sold'});
        }
      });
      return right('Pesanan berhasil dicheckout');
    } catch (e) {
      log(e.toString());
      return left('Gagal Mengupdate Pesanan: $e');
    }
  }

  Future<Either<String, String>> cancelOrder(String orderId) async {
    try {
      await _firestore.collection('orders').doc(orderId).update({
        'status': 'cancel',
      });
      return right('Pesanan berhasil dibatalkan');
    } catch (e) {
      return left('Gagal Mengupdate Pesanan: $e');
    }
  }

  Future<Either<String, void>> deleteOrder(String orderId) async {
    try {
      await _firestore.collection('orders').doc(orderId).delete();
      return right(null);
    } catch (e) {
      return left('Gagal Menghapus Pesanan: $e');
    }
  }
}
