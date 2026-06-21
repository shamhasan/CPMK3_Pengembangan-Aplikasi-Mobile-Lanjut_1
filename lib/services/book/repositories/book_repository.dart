import 'dart:developer';
import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:used_book_marketplace_app/services/book/data_source.dart/book_data_source.dart';
import 'package:used_book_marketplace_app/services/book/model/book.dart';

class BookRepository {
  final BookDataSource source = BookDataSource();

  Future<Either<String, List<Book?>>> searchBooks(String query) async {
    return await source.searchBooks(query);
  }

  Future<List<Book?>> getAllBooks() async {
    return await source.getAllBooks();
  }

  Future<Either<String, List<Book?>>> getVisibleBooks() async {
    return await source.getVisibleBooks();
  }

  Future<Either<String, List>> getPendingBooks() async {
    return await source.getPendingBooks();
  }

  Future<Either<String, List>> getOwnBooks(String sellerId) async {
    return await source.getOwnBooks(sellerId);
  }

  Future<Book?> getBookByTitle(String title) async {
    return await source.getBookByTitle(title);
  }

  Future<Either<String, List<String>>> uploadImages(List<File> images) async {
    log(images.length.toString());
    return await source.uploadImages(images);
  }

  Future<void> storeBook(Book newBook) async {
    await source.storeBook(newBook);
  }

  Future<Either<String, void>> addWishList(String userId, String bookId) async {
    return await source.addWishList(userId, bookId);
  }

  Future<Either<String, bool>> isWishlist(String userId, String bookId) async {
    return await source.isWishlist(userId, bookId);
  }

  Future<Book?> updateBook(Book updatedBook) async {
    return await source.updateBook(updatedBook);
  }

  Future<Either<String, Book?>> getBookById(String bookId) async {
    return await source.getBookById(bookId);
  }

  Future<void> deleteBook(String bookId) async {
    await source.deleteBook(bookId);
  }
}
