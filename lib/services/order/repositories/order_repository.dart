import 'package:cloud_firestore/cloud_firestore.dart' hide Order;
import 'package:used_book_marketplace_app/services/order/model/order.dart';
class OrderRepository {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<List<Order?>> getAllOrders(String userId) async {
    try {
      QuerySnapshot querySnapshot = await _firestore
          .collection('orders')
          .where('buyer_id', isEqualTo: userId)
          .get();
      List<Order> orders = querySnapshot.docs
          .map((doc) => Order.fromJson(doc.data() as Map<String, dynamic>))
          .toList();
      return orders;
    } on FirebaseException catch (e) {
      throw Exception('Gagal Mengambil Pesanan: ${e.message}');
    } catch (e) {
      throw Exception('Gagal Mengambil Pesanan: $e');
    }
  }

  Future<Order?> storeOrder(Order newOrder) async {
    try {
      await _firestore.collection('orders').add(newOrder.toJson());
    } on FirebaseException catch (e) {
      throw Exception('Gagal Menyimpan Pesanan: ${e.message}');
    } catch (e) {
      throw Exception('Gagal Menyimpan Pesanan: $e');
    }
  }

  Future<Order?> updateOrder(Order updatedOrder) async {
    try {
      await _firestore
          .collection('orders')
          .doc(updatedOrder.id)
          .update(updatedOrder.toJson());
    } on FirebaseException catch (e) {
      throw Exception('Gagal Memperbarui Pesanan: ${e.message}');
    } catch (e) {
      throw Exception('Gagal Memperbarui Pesanan: $e');
    }
  }

  Future<void> deleteOrder(String orderId) async {
    try {
      await _firestore.collection('orders').doc(orderId).delete();
    } on FirebaseException catch (e) {
      throw Exception('Gagal Menghapus Pesanan: ${e.message}');
    } catch (e) {
      throw Exception('Gagal Menghapus Pesanan: $e');
    }
  }
}