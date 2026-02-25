import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart' hide Order;
import 'package:dartz/dartz.dart' hide Order;
import 'package:used_book_marketplace_app/const/app_constant.dart';
import 'package:used_book_marketplace_app/services/auth/model/app_user.dart';
import 'package:used_book_marketplace_app/services/book/model/book.dart';
import 'package:used_book_marketplace_app/services/order/datasources.dart/notification_data_source.dart';
import 'package:used_book_marketplace_app/services/order/model/order.dart';

class OrderDataSource {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final NotificationDataSource _notificationDataSource =
      NotificationDataSource();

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

  Future<Either<String, Order>> storeOrder(Book book, Buyer buyer) async {
    try {
      DocumentReference docRef = _firestore.collection('orders').doc();
      Order newOrder = Order(
        id: docRef.id,
        buyerId: buyer.id,
        bookId: book.id,
        sellerId: book.sellerId,
        timestamps: DateTime.now(),
        bookTitle: book.title,
        bookCover: book.images[0],
        adminFee: 5000.0,
        paymentMethod: "-",
        status: OrderStatus.pending.name,
        bookPrice: book.price,
        discountPercentage: 0.0,
        buyerName: buyer.name,
        buyerPhone: buyer.phoneNumber,
        buyerAddress: buyer.address,
      );
      await docRef.set(newOrder.toJson());
      return right(newOrder);
    } catch (e) {
      return left('Gagal Menyimpan Pesanan: $e');
    }
  }

  Future<Either<String, String>> checkOutOrder(
    String orderId,
    String bookId,
    String paymentMethod,
    String sellerId,
  ) async {
    log("orderId yang dikirim: '$orderId'");
    log("bookId yang dikirim: '$bookId'");
    try {
      await _firestore.runTransaction((Transaction transaction) async {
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
          'status': OrderStatus.processing.name,
          'payment_method': paymentMethod,
        };

        transaction.update(orderRef, orderData);
        transaction.update(bookRef, {
          'stock': currentStock - 1,
          if (currentStock - 1 == 0) 'status': BookStatus.reserved.name,
        });

        await _notificationDataSource.addNotification(
          sellerId,
          "Pesanan Baru",
          "Anda mendapatkan pesanan baru, Buku anda berjudul ${bookSnap.data()?['title']} dibeli seseorang",
        );
      });
      return right('Pesanan berhasil dicheckout');
    } catch (e) {
      log(e.toString());
      return left('Gagal Mengupdate Pesanan: $e');
    }
  }

  Future<Either<String, List<Order>>> getBuyerOrders(String userId) async {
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

  Future<Either<String, List<Order>>> getSellerOrders(String userId) async {
    try {
      QuerySnapshot querySnapshot = await _firestore
          .collection('orders')
          .where('seller_id', isEqualTo: userId)
          .where('status', isNotEqualTo: OrderStatus.cancelled.name)
          .get();
      List<Order> orders = querySnapshot.docs
          .map((doc) => Order.fromJson(doc.data() as Map<String, dynamic>))
          .toList();
      log("Seller id: $userId");
      log(orders.length.toString());
      return right(orders);
    } catch (e) {
      return left('Gagal Mengambil Pesanan: $e');
    }
  }

  Future<Either<String, String>> updateOrderStatus(
    String orderId,
    String status,
  ) async {
    try {
      await _firestore.collection('orders').doc(orderId).update({
        'status': status,
      });
      return right('Pesanan berhasil diupdate menjadi $status');
    } catch (e) {
      return left('Gagal Mengupdate Pesanan: $e');
    }
  }

  Future<Either<String, String>> cancelOrder(
    String orderId,
    String bookId,
  ) async {
    try {
      await _firestore.runTransaction((Transaction tx) async {
        final bookRef = _firestore.collection('books').doc(bookId);
        final orderRef = _firestore.collection('orders').doc(orderId);

        final bookSnap = await tx.get(bookRef);

        if (!bookSnap.exists) {
          return left("Buku tidak ditemukan");
        }

        final currentStock = bookSnap.data()?['stock'] as int;

        if (currentStock <= 0) {
          return left("Stock buku tidak mencukupi");
        }

        Map<String, dynamic> orderData = {'status': OrderStatus.cancelled.name};

        tx.update(orderRef, orderData);
        tx.update(bookRef, {
          'stock': currentStock + 1,
          if (currentStock + 1 == 0) 'status': BookStatus.available.name,
        });
      });
      return right('Pesanan berhasil dibatalkan');
    } catch (e) {
      return left('Gagal Mengupdate Pesanan: $e');
    }
  }

  Future<Either<String, List<Order>>> getCartItems(String userId) async {
    try {
      QuerySnapshot querySnapshot = await _firestore
          .collection('orders')
          .where('buyer_id', isEqualTo: userId)
          .where('status', isEqualTo: OrderStatus.pending.name)
          .get();
      List<Order> orders = querySnapshot.docs
          .map((doc) => Order.fromJson(doc.data() as Map<String, dynamic>))
          .toList();
      return right(orders);
    } catch (e) {
      return left('Gagal Mengambil Pesanan: $e');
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

  Future<Either<String, Map<String, dynamic>>> getOrderDetail(
    String bookId,
  ) async {
    try {
      // 1. Fetch Book
      DocumentSnapshot bookSnapshot = await _firestore
          .collection('books')
          .doc(bookId)
          .get();

      if (!bookSnapshot.exists) {
        return left('Buku tidak ditemukan');
      }

      Book book = Book.fromJson(bookSnapshot.data() as Map<String, dynamic>);

      // 2. Fetch Seller
      DocumentSnapshot sellerSnapshot = await _firestore
          .collection('users')
          .doc(book.sellerId)
          .get();

      if (!sellerSnapshot.exists) {
        return left('Penjual tidak ditemukan');
      }

      Seller seller = Seller.fromJson(
        sellerSnapshot.data() as Map<String, dynamic>,
      );

      return right({'book': book, 'seller': seller});
    } catch (e) {
      return left('Gagal Mengambil Detail Pesanan: $e');
    }
  }
}
