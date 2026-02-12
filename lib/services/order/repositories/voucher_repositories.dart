import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:used_book_marketplace_app/services/order/model/voucher.dart';

class VoucherRepositories {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<List<String>> getAllVouchers() async {
    try {
      QuerySnapshot querySnapshot = await _firestore
          .collection('vouchers')
          .get();
      List<String> vouchers = querySnapshot.docs
          .map((doc) => doc['code'] as String)
          .toList();
      return vouchers;
    } on FirebaseException catch (e) {
      throw Exception('Gagal Mengambil Voucher: ${e.message}');
    } catch (e) {
      throw Exception('Gagal Mengambil Voucher: $e');
    }
  }

  Future<Voucher?> addVoucher(Voucher voucher) async {
    try {
      await _firestore.collection('vouchers').add(voucher.toJson());
    } on FirebaseException catch (e) {
      throw Exception('Gagal Menyimpan Voucher: ${e.message}');
    } catch (e) {
      throw Exception('Gagal Menyimpan Voucher: $e');
    }
  }

  Future<Voucher?> updateVoucher(Voucher updatedVoucher) async {
    try {
      await _firestore
          .collection('vouchers')
          .doc(updatedVoucher.id)
          .update(updatedVoucher.toJson());
    } on FirebaseException catch (e) {
      throw Exception('Gagal Memperbarui Voucher: ${e.message}');
    } catch (e) {
      throw Exception('Gagal Memperbarui Voucher: $e');
    }
  }

  Future<void> deleteVoucher(String voucherId) async {
    try {
      await _firestore.collection('vouchers').doc(voucherId).delete();
    } on FirebaseException catch (e) {
      throw Exception('Gagal Menghapus Voucher: ${e.message}');
    } catch (e) {
      throw Exception('Gagal Menghapus Voucher: $e');
    }
  }
}
