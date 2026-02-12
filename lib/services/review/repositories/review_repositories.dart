import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:used_book_marketplace_app/services/review/model/review.dart';

class ReviewRepositories {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<List<Review?>> getAllReviews() async {
    try {
      QuerySnapshot querySnapshot = await _firestore.collection('reviews').get();
      List<Review> reviews = querySnapshot.docs
          .map((doc) => Review.fromJson(doc.data() as Map<String, dynamic>))
          .toList();
      return reviews;
    } on FirebaseException catch (e) {
      throw Exception('Gagal Mengambil Review: ${e.message}');
    } catch (e) {
      throw Exception('Gagal Mengambil Review: $e');
    }
  }

  Future<Review?> storeReview(Review newReview) async {
    try {
      await _firestore.collection('reviews').add(newReview.toJson());
    } on FirebaseException catch (e) {
      throw Exception('Gagal Menyimpan Review: ${e.message}');
    } catch (e) {
      throw Exception('Gagal Menyimpan Review: $e');
    }
  } 

  Future<void> deleteReview(String reviewId) async {
    try {
      await _firestore.collection('reviews').doc(reviewId).delete();
    } on FirebaseException catch (e) {
      throw Exception('Gagal Menghapus Review: ${e.message}');
    } catch (e) {
      throw Exception('Gagal Menghapus Review: $e');
    }
  }
} 