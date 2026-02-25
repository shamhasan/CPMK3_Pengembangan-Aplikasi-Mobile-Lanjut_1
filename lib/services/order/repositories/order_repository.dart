import 'package:dartz/dartz.dart' hide Order;
import 'package:used_book_marketplace_app/services/auth/model/app_user.dart';
import 'package:used_book_marketplace_app/services/book/model/book.dart';
import 'package:used_book_marketplace_app/services/order/datasources.dart/order_data_source.dart';
import 'package:used_book_marketplace_app/services/order/model/order.dart';

class OrderRepository {
  final OrderDataSource _dataSource = OrderDataSource();

  Future<Either<String, List<Order>>> getAllOrders(String userId) async {
    return await _dataSource.getAllOrders(userId);
  }

  Future<Either<String, Order>> storeOrder(Book book, Buyer buyer) async {
    return await _dataSource.storeOrder(book, buyer);
  }

  Future<Either<String, List<Order>>> getBuyerOrders(String userId) async {
    return await _dataSource.getBuyerOrders(userId);
  }

  Future<Either<String, List<Order>>> getSellerOrders(String userId) async {
    return await _dataSource.getSellerOrders(userId);
  }

  Future<Either<String, String>> checkOutOrder(
    String orderId,
    String bookId,
    String paymentMethod,
    String sellerId,
  ) async {
    return await _dataSource.checkOutOrder(
      orderId,
      bookId,
      paymentMethod,
      sellerId,
    );
  }

  Future<Either<String, List<Order>>> getCartItems(String userId) async {
    return await _dataSource.getCartItems(userId);
  }

  Future<Either<String, String>> updateOrderStatus(
    String orderId,
    String status,
  ) async {
    return await _dataSource.updateOrderStatus(orderId, status);
  }

  Future<Either<String, String>> cancelOrder(
    String orderId,
    String bookId,
  ) async {
    return await _dataSource.cancelOrder(orderId, bookId);
  }

  Future<Either<String, void>> deleteOrder(String orderId) async {
    return await _dataSource.deleteOrder(orderId);
  }

  Future<Either<String, Map<String, dynamic>>> getOrderDetail(
    String bookId,
  ) async {
    return await _dataSource.getOrderDetail(bookId);
  }
}
