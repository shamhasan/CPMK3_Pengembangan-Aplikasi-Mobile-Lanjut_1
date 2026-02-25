import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dartz/dartz.dart';
import 'dart:developer';

class AdminDataSource {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<Either<String, String>> approveBook(
    String bookId,
    String sellerId,
  ) async {
    try {
      log("sellerId: $sellerId");
      log("bookId: $bookId");
      final sellerRef = await _firestore
          .collection('users')
          .doc(sellerId)
          .get();

      if (sellerRef['level'] < 1 && sellerRef['activeListings'] == 3) {
        return left("Akun belum terverifikasi. Maksimal listing 3");
      }
      await _firestore.collection("users").doc(sellerId).update({
        "activeListings": FieldValue.increment(1),
      });
      await _firestore.collection('books').doc(bookId).update({
        'isApproved': "approved",
      });
      return right("Buku berhasil disetujui");
    } catch (e) {
      return left('Gagal menyetujui buku: $e');
    }
  }

  Future<Either<String, String>> rejectBook(
    String bookId,
    String reason,
  ) async {
    try {
      await _firestore.collection('books').doc(bookId).update({
        'isApproved': "rejected",
        'reason': reason,
      });
      return right("Buku berhasil ditolak");
    } catch (e) {
      return left('Gagal menolak buku: $e');
    }
  }
}
