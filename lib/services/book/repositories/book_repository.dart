import 'dart:convert';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:used_book_marketplace_app/services/book/model/book.dart';

class BookRepository {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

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

  Future<Book?> storeBook(Book newBook) async {
    try {
      await _firestore.collection('books').add(newBook.toJson());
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
