import 'dart:developer';
import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cloudinary_api/uploader/cloudinary_uploader.dart';
import 'package:cloudinary_url_gen/cloudinary.dart';
import 'package:dartz/dartz.dart';
import 'package:cloudinary_api/src/request/model/uploader_params.dart';
import 'package:used_book_marketplace_app/services/auth/model/app_user.dart';
import 'package:used_book_marketplace_app/services/book/model/book.dart';

class BookDataSource {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  final Cloudinary cloudinary = Cloudinary.fromStringUrl(
    "cloudinary://418359674947218:gpClvbu9jLjLPYObjwUt4OOdqac@dak6uyba7",
  );

  Future<Either<String, List<Book?>>> searchBooks(String query) async {
    try {
      final titleQuery = _firestore
          .collection('books')
          .where("title", isGreaterThanOrEqualTo: query)
          .where("title", isLessThan: query + '\uf8ff')
          .where("isApproved", isEqualTo: "approved")
          .where("status", isEqualTo: "available")
          .get();

      final authorQuery = _firestore
          .collection('books')
          .where("author", isGreaterThanOrEqualTo: query)
          .where("author", isLessThan: query + '\uf8ff')
          .where("isApproved", isEqualTo: "approved")
          .where("status", isEqualTo: "available")
          .get();

      final results = await Future.wait([titleQuery, authorQuery]);

      List<Book> books = [];
      Set<String> bookIds = <String>{};

      for (var snapshot in results) {
        for (var doc in snapshot.docs) {
          final book = Book.fromJson(doc.data());
          if (bookIds.add(book.id)) {
            books.add(book);
          }
        }
      }

      return right(books);
    } catch (e) {
      return left('Gagal mencari buku: $e');
    }
  }

  Future<List<Book?>> getAllBooks() async {
    try {
      QuerySnapshot querySnapshot = await _firestore.collection('books').get();
      List<Book> books = querySnapshot.docs
          .map((doc) => Book.fromJson(doc.data() as Map<String, dynamic>))
          .toList();
      return books;
    } catch (e) {
      throw Exception('Gagal Mengambil Buku: $e');
    }
  }

  Future<Either<String, List<Book?>>> getVisibleBooks() async {
    try {
      QuerySnapshot querySnapshot = await _firestore
          .collection('books')
          .where("isApproved", isEqualTo: "approved")
          .where("status", isEqualTo: "available")
          .where("stock", isGreaterThan: 0)
          .get();
      List<Book> books = querySnapshot.docs
          .map((doc) => Book.fromJson(doc.data() as Map<String, dynamic>))
          .toList();
      log("Berhasil mengambil ${books.length} buku yang terlihat.");
      return right(books);
    } catch (e) {
      log("Error mengambil buku yang terlihat: $e");
      return left('Gagal Mengambil Buku: $e');
    }
  }

  Future<Either<String, List>> getPendingBooks() async {
    try {
      final QuerySnapshot snapshot = await _firestore
          .collection("books")
          .where("isApproved", isEqualTo: "pending")
          .get();

      final List<Book> pendingBooks = snapshot.docs
          .map((doc) => Book.fromJson(doc.data() as Map<String, dynamic>))
          .toList();

      log(
        "Berhasil mengambil ${pendingBooks.length} buku yang perlu direview.",
      );
      return right(pendingBooks);
    } catch (e) {
      log("Error mengambil buku pending: $e");
      return left("Gagal mengambil buku pending");
    }
  }

  Future<Either<String, List>> getOwnBooks(String sellerId) async {
    try {
      final QuerySnapshot snapshot = await _firestore
          .collection("books")
          .where("sellerId", isEqualTo: sellerId)
          .get();
      final List<Book> ownBooks = snapshot.docs
          .map((doc) => Book.fromJson(doc.data() as Map<String, dynamic>))
          .toList();
      return right(ownBooks);
    } catch (e) {
      log("Error mengambil buku milik penjual: $e");
      return left("Gagal mengambil buku milik penjual");
    }
  }

  Future<Book?> getBookByTitle(String title) async {
    try {
      QuerySnapshot book = await _firestore
          .collection('books')
          .where('title', isEqualTo: title)
          .limit(1)
          .get();
      final List docs = book.docs;
      return docs.map((json) => Book.fromJson(json.data())).first;
    } catch (e) {
      throw Exception('Gagal Mengambil Buku: $e');
    }
  }

  Future<Either<String, List<String>>> uploadImages(List<File> images) async {
    List<String> imageUrls = [];
    try {
      for (var i = 0; i < images.length; i++) {
        final response = await cloudinary.uploader().upload(
          images[i],
          params: UploadParams(uploadPreset: "used_book_marketplace"),
        );

        if (response?.data?.secureUrl != null) {
          log("✅ Gambar ${i + 1} Sukses: ${response!.data!.secureUrl}");
          imageUrls.add(response.data!.secureUrl!);
        } else {
          log("❌ Gambar ${i + 1} Gagal diupload!");
          return left(
            "Gambar ${i + 1} Gagal diupload: ${response?.error?.message ?? 'Unknown error'}",
          );
        }
      }
      return right(imageUrls);
    } catch (e) {
      return left('Gagal mengupload gambar: $e');
    }
  }

  Future<void> storeBook(Book newBook) async {
    try {
      DocumentReference docRef = _firestore.collection('books').doc();

      Map<String, dynamic> bookData = newBook.toJson();
      bookData['id'] = docRef.id;

      await docRef.set(bookData);
    } catch (e) {
      throw Exception('Gagal Menyimpan Buku: $e');
    }
  }

  Future<Either<String, void>> addWishList(String userId, String bookId) async {
    try {
      final userRef = _firestore.collection('users').doc(userId);
      final userRaw = await userRef.get();
      final user = AppUser.fromJson(userRaw.data()!);

      if (user is Buyer) {
        if (user.wishlist.contains(bookId)) {
          await _firestore.collection('users').doc(userId).update({
            'wishlist': FieldValue.arrayRemove([bookId]),
          });
        } else {
          await _firestore.collection('users').doc(userId).update({
            'wishlist': FieldValue.arrayUnion([bookId]),
          });
        }
      }
      return right(null);
    } catch (e) {
      return left('Gagal menambahkan buku ke wishlist: $e');
    }
  }

  Future<Either<String, bool>> isWishlist(String userId, String bookId) async {
    try {
      final userRef = _firestore.collection('users').doc(userId);
      final userRaw = await userRef.get();
      final user = AppUser.fromJson(userRaw.data()!);

      if (user is Buyer) {
        if (user.wishlist.contains(bookId)) {
          return right(true);
        } else {
          return right(false);
        }
      }
      return right(false);
    } catch (e) {
      return left('Gagal mengecek wishlist: $e');
    }
  }

  Future<Book?> updateBook(Book updatedBook) async {
    try {
      await _firestore
          .collection('books')
          .doc(updatedBook.id)
          .update(updatedBook.toJson());
      return updatedBook;
    } catch (e) {
      throw Exception('Gagal Memperbarui Buku: $e');
    }
  }

  Future<Either<String, Book?>> getBookById(String bookId) async {
    try {
      DocumentSnapshot bookSnapshot = await _firestore
          .collection('books')
          .doc(bookId)
          .get();
      if (bookSnapshot.exists) {
        return right(
          Book.fromJson(bookSnapshot.data() as Map<String, dynamic>),
        );
      } else {
        return left('Buku tidak ditemukan');
      }
    } catch (e) {
      return left('Gagal Mengambil Buku: $e');
    }
  }

  Future<void> deleteBook(String bookId) async {
    try {
      await _firestore.collection('books').doc(bookId).delete();
    } catch (e) {
      throw Exception('Gagal Menghapus Buku: $e');
    }
  }
}
