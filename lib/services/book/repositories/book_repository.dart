import 'dart:developer';
import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cloudinary_api/uploader/cloudinary_uploader.dart';
import 'package:cloudinary_url_gen/cloudinary.dart';
import 'package:dartz/dartz.dart';
import 'package:cloudinary_api/src/request/model/uploader_params.dart';
import 'package:used_book_marketplace_app/services/book/model/book.dart';

class BookRepository {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  final Cloudinary cloudinary = Cloudinary.fromStringUrl(
    "cloudinary://418359674947218:gpClvbu9jLjLPYObjwUt4OOdqac@dak6uyba7",
  );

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

  Future<void> deleteBook(String bookId) async {
    try {
      await _firestore.collection('books').doc(bookId).delete();
    } catch (e) {
      throw Exception('Gagal Menghapus Buku: $e');
    }
  }
}
