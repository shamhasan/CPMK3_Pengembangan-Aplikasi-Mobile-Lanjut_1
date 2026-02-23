import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dartz/dartz.dart';

class AdminRepository {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<Either<String, String>> approveBook(String bookId) async {
    try {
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
