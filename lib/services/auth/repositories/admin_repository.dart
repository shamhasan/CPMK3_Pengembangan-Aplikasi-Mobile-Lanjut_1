import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dartz/dartz.dart';
import 'package:used_book_marketplace_app/services/auth/datasources/admin_data_source.dart';

class AdminRepository {
  final source = AdminDataSource();

  Future<Either<String, String>> approveBook(
    String bookId,
    String sellerId,
  ) async {
    return await source.approveBook(bookId, sellerId);
  }

  Future<Either<String, String>> rejectBook(
    String bookId,
    String reason,
  ) async {
    return await source.rejectBook(bookId, reason);
  }
}
