import 'dart:developer';
import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:used_book_marketplace_app/services/auth/repositories/auth_repository.dart';
import 'package:used_book_marketplace_app/services/book/model/book.dart';
import 'package:used_book_marketplace_app/services/book/repositories/book_repository.dart';

import '../di/application_module.dart';

class BookController extends GetxController {
  final BookRepository repository = locator<BookRepository>();
  final AuthRepository authRepository = locator<AuthRepository>();

  RxList<Book?> books = <Book?>[].obs;
  RxList<Book?> visibleBooks = <Book?>[].obs;
  RxMap<String, String> sellerNames = <String, String>{}.obs;

  RxList<Book?> pendingBooks = <Book?>[].obs;

  final title = TextEditingController();
  final author = TextEditingController();
  final price = TextEditingController();
  final description = TextEditingController();
  final weight = TextEditingController();
  final stock = TextEditingController();
  final publisher = TextEditingController();
  final yearPublished = TextEditingController();
  final isbn = TextEditingController();

  final ImagePicker imagePicker = ImagePicker();

  RxList<File> images = <File>[].obs;
  Rx<String> selectedConditionLevel = 'C'.obs;
  RxString selectedCategory = 'Komputer & Teknologi'.obs;

  RxBool isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    fetchBooks();
    getPendingBooks();
    getVisibleBooks();
  }

  Future<void> fetchBooks() async {
    try {
      isLoading.value = true;
      final result = await getAllBooks();
      books.assignAll(result);
      await fetchSellerNames(result);
    } catch (e) {
      log("Error fetching books: $e");
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> fetchSellerNames(List<Book?> books) async {
    for (var book in books) {
      if (book != null && !sellerNames.containsKey(book.sellerId)) {
        final user = await authRepository.getUser(book.sellerId);
        if (user != null) {
          sellerNames[book.sellerId] = user.name;
        }
      }
    }
  }

  Future<Either<String, List>> getPendingBooks() async {
    final result = await repository.getPendingBooks();
    return result.fold(
      (failure) {
        return left(failure);
      },
      (books) {
        pendingBooks.assignAll(books as List<Book?>);
        return right(books);
      },
    );
  }

  Future<Either<String, List>> getVisibleBooks() async {
    final result = await repository.getVisibleBooks();
    return result.fold(
      (failure) {
        return left(failure);
      },
      (books) {
        visibleBooks.assignAll(books);
        log("Berhasil mengambil ${books.length} buku");
        return right(books);
      },
    );
  }

  Future<void> pickImages() async {
    final List<XFile>? selectedImages = await imagePicker.pickMultiImage();
    if (selectedImages != null) {
      images.addAll(selectedImages.map((image) => File(image.path)).toList());
    }
  }

  void removeImage(int index) {
    images.removeAt(index);
  }

  final List<String> conditionLevelOptions = ['A', 'B', 'C', 'D'];
  final List<String> categoryOptions = [
    'Komputer & Teknologi',
    'Novel & Sastra',
    'Buku Pelajaran',
    'Agama & Spiritual',
    'Bisnis & Ekonomi',
    'Komik & Manga',
    'Hobi & Gaya Hidup',
    'Lainnya',
  ];

  Future<List<Book?>> getAllBooks() async {
    List<Book?> books = await repository.getAllBooks();
    if (books.isEmpty) {
      return [];
    }
    log("Books: $books");
    return books;
  }

  Future<Book?> getBookByTitle(String title) async {
    return await repository.getBookByTitle(title);
  }

  Future<void> storeBook() async {
    if (images.length < 4) {
      Get.snackbar("Gagal", "Minimal harus upload 4 foto.");
      return;
    }
    if (title.text.isEmpty || price.text.isEmpty) {
      Get.snackbar("Gagal", "Judul dan Harga tidak boleh kosong.");
      return;
    }

    try {
      isLoading.value = true;
      String currentSellerId = authRepository.currentUser!.uid;

      final Either<String, List<String>> uploadResult = await repository
          .uploadImages(images);

      final List<String> uploadedUrls = uploadResult.fold<List<String>>((
        failure,
      ) {
        Get.snackbar("Gagal", failure);
        return <String>[];
      }, (urls) => urls);

      if (uploadedUrls.isEmpty) {
        isLoading.value = false;
        return;
      }

      Book newBook = Book(
        id: '',
        sellerId: currentSellerId,
        title: title.text,
        author: author.text,
        price: double.tryParse(price.text) ?? 0.0,
        description: description.text,
        weight: int.tryParse(weight.text) ?? 500,
        stock: int.tryParse(stock.text) ?? 1,
        publisher: publisher.text.isEmpty ? '-' : publisher.text,
        yearPublished: int.tryParse(yearPublished.text) ?? DateTime.now().year,
        isbn: isbn.text,
        conditionLevel: selectedConditionLevel.value,
        category: selectedCategory.value,
        images: uploadedUrls,
      );

      await repository.storeBook(newBook);

      Get.back();
      Get.snackbar(
        "Sukses",
        "Buku berhasil diupload & menunggu review Admin",
        backgroundColor: Colors.green,
        colorText: Colors.white,
      );
      _clearForm();
    } catch (e) {
      log("Error storeBook: $e");
      Get.snackbar(
        "Error",
        "Gagal menyimpan: $e",
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } finally {
      isLoading.value = false;
    }
  }

  void _clearForm() {
    title.clear();
    author.clear();
    price.clear();
    description.clear();
    weight.clear();
    stock.clear();
    publisher.clear();
    yearPublished.clear();
    isbn.clear();
    images.clear();
    selectedConditionLevel.value = 'C';
    selectedCategory.value = 'Komputer & Teknologi';
  }

  Future<Book?> updateBook(Book updatedBook) async {
    return await repository.updateBook(updatedBook);
  }

  Future<void> deleteBook(String bookId) async {
    return await repository.deleteBook(bookId);
  }
}
