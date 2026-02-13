import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:used_book_marketplace_app/services/book/model/book.dart';
import 'package:used_book_marketplace_app/services/book/repositories/book_repository.dart';

import '../di/application_module.dart';

class Bookcontroller extends GetxController {
  final BookRepository repository = locator<BookRepository>();

  final title = TextEditingController();
  final author = TextEditingController();
  final conditionLevel = TextEditingController();
  final price = TextEditingController();
  final images = <String>[].obs;
  final isApproved = false.obs;
  final status = TextEditingController();
  final sellerId = TextEditingController();

  Future<List<Book?>> getAllBooks() async {
    return await repository.getAllBooks();
  }

  Future<Book?> getBookByTitle(String title) async {
    return await repository.getBookByTitle(title);
  }

  Future<Book?> storeBook(Book newBook) async {
    return await repository.storeBook(newBook);
  }

  Future<Book?> updateBook(Book updatedBook) async {
    return await repository.updateBook(updatedBook);
  }

  Future<void> deleteBook(String bookId) async {
    return await repository.deleteBook(bookId);
  }
}
