import 'dart:developer';
import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_image_optimizer/flutter_image_optimizer.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:used_book_marketplace_app/controllers/auth_controller.dart';
import 'package:used_book_marketplace_app/services/auth/model/app_user.dart';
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
  RxList<Book?> ownBooks = <Book?>[].obs;
  RxList<Book?> wishListBooks = <Book?>[].obs;

  RxList<Book?> pendingBooks = <Book?>[].obs;
  RxList<String> wishlistedIds = <String>[].obs;

  final title = TextEditingController();
  final author = TextEditingController();
  final price = TextEditingController();
  final description = TextEditingController();
  final weight = TextEditingController();
  final stock = TextEditingController();
  final publisher = TextEditingController();
  final yearPublished = TextEditingController();
  final isbn = TextEditingController();

  final searchController = TextEditingController();
  RxList<Book?> searchedBooks = <Book?>[].obs;

  final ImagePicker imagePicker = ImagePicker();

  RxList<File> images = <File>[].obs;
  RxList<File> optimizedImages = <File>[].obs;
  Rx<String> selectedConditionLevel = 'C'.obs;
  RxString selectedCategory = 'Komputer & Teknologi'.obs;

  RxBool isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    fetchBooks();
    getPendingBooks();
    getVisibleBooks();
    fetchOwnBooks(authRepository.currentUser!.uid);
    _initWishlist();
  }

  void _initWishlist() {
    final authController = Get.find<AuthController>();

    everAll([wishlistedIds, books], (_) {
      wishListBooks.assignAll(
        books.where((b) => b != null && wishlistedIds.contains(b.id)).toList(),
      );
    });

    ever(authController.currentUser, (user) {
      if (user is Buyer) {
        wishlistedIds.assignAll(user.wishlist);
      } else {
        wishlistedIds.clear();
      }
    });

    final user = authController.currentUser.value;
    if (user is Buyer) {
      wishlistedIds.assignAll(user.wishlist);
    }

    log("Wishlisted IDs: ${wishlistedIds}");
  }

  Future<void> searchBooks() async {
    if (searchController.text.isEmpty) {
      searchedBooks.clear();
      return;
    }
    isLoading.value = true;
    final result = await repository.searchBooks(searchController.text);
    result.fold(
      (failure) {
        log("Error searching books: $failure");
        isLoading.value = false;
      },
      (books) {
        searchedBooks.assignAll(books);
        isLoading.value = false;
      },
    );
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

  Future<Either<String, List>> fetchOwnBooks(String sellerId) async {
    try {
      isLoading.value = true;
      final result = await repository.getOwnBooks(sellerId);
      return result.fold(
        (failure) {
          return left(failure);
        },
        (books) async {
          ownBooks.assignAll(books as List<Book?>);
          await fetchSellerNames(books);
          return right(books);
        },
      );
    } catch (e) {
      log("Error fetching books: $e");
      return left("Gagal mengambil buku");
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> fetchSellerNames(List<Book?> books) async {
    for (var book in books) {
      if (book != null && !sellerNames.containsKey(book.sellerId)) {
        final user = await authRepository.getUser(book.sellerId);
        user.fold(
          (error) {
            log("Error fetching seller name: $error");
          },
          (user) {
            sellerNames[book.sellerId] = user!.name;
          },
        );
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
      for (var xFile in selectedImages) {
        final originalFile = File(xFile.path);
        final originalSize = await originalFile.length();

        try {
          final optimized = await ImageOptimizer.optimizeFile(
            xFile.path,
            options: OptimizationOptions(quality: 50, maxFileSize: 100000),
          );
          final outputPath = optimized.outputPath;

          if (outputPath != null) {
            final optimizedFile = File(outputPath);
            final optimizedSize = await optimizedFile.length();

            log("--- Image Optimization Log ---");
            log("File: ${xFile.name}");
            log(
              "Original Size: ${(originalSize / 1024).toStringAsFixed(2)} KB",
            );
            log(
              "Optimized Size: ${(optimizedSize / 1024).toStringAsFixed(2)} KB",
            );
            log(
              "Reduction: ${((1 - (optimizedSize / originalSize)) * 100).toStringAsFixed(2)}%",
            );
            log("------------------------------");

            if (optimizedSize < originalSize) {
              optimizedImages.add(optimizedFile);
            } else {
              optimizedImages.add(originalFile);
            }

            images.add(originalFile);
          } else {
            log(
              "Optimization returned null path for ${xFile.name}, using original.",
            );
            images.add(originalFile);
            optimizedImages.add(originalFile);
          }
        } catch (e) {
          log("Error optimizing ${xFile.name}: $e. Using original file.");
          images.add(originalFile);
          optimizedImages.add(originalFile);
        }
      }
    }
  }

  void removeImage(int index) {
    if (index >= 0 && index < images.length) {
      images.removeAt(index);
    }
    if (index >= 0 && index < optimizedImages.length) {
      optimizedImages.removeAt(index);
    }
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

  Future<void> addWishList(String bookId) async {
    try {
      if (wishlistedIds.contains(bookId)) {
        wishlistedIds.remove(bookId);
      } else {
        wishlistedIds.add(bookId);
      }

      String currentUserId = authRepository.currentUser!.uid;
      final result = await repository.addWishList(currentUserId, bookId);

      result.fold(
        (failure) {
          if (wishlistedIds.contains(bookId)) {
            wishlistedIds.remove(bookId);
          } else {
            wishlistedIds.add(bookId);
          }
          Get.snackbar("Gagal", failure);
        },
        (r) {
          final authController = Get.find<AuthController>();
          final user = authController.currentUser.value;
          if (user is Buyer) {
            user.wishlist = List<String>.from(wishlistedIds);
            authController.currentUser.refresh();
          }

          Get.snackbar(
            "Sukses",
            wishlistedIds.contains(bookId)
                ? "Buku berhasil ditambahkan ke wishlist"
                : "Buku berhasil dihapus dari wishlist",
            backgroundColor: Colors.green,
            colorText: Colors.white,
            snackPosition: SnackPosition.BOTTOM,
            duration: const Duration(seconds: 1),
          );
        },
      );
    } catch (e) {
      log("Error addWishList: $e");
      if (wishlistedIds.contains(bookId)) {
        wishlistedIds.remove(bookId);
      } else {
        wishlistedIds.add(bookId);
      }
    }
  }

  Future<Either<String, bool>> isWishlist(String bookId) async {
    try {
      String currentUserId = authRepository.currentUser!.uid;
      final result = await repository.isWishlist(currentUserId, bookId);
      return result.fold(
        (failure) {
          return left(failure);
        },
        (r) {
          return right(r);
        },
      );
    } catch (e) {
      log("Error isWishlist: $e");
      return left("Gagal mengecek wishlist");
    }
  }

  Future<void> storeBook() async {
    if (images.length < 4) {
      Get.snackbar("Gagal", "Minimal harus upload 4 foto.");
      return;
    }
    if (title.text.isEmpty ||
        price.text.isEmpty ||
        author.text.isEmpty ||
        selectedCategory.value.isEmpty ||
        selectedConditionLevel.value.isEmpty) {
      Get.snackbar("Gagal", "Lengkapi Isian");
      return;
    }

    try {
      isLoading.value = true;
      String currentSellerId = authRepository.currentUser!.uid;

      final Either<String, List<String>> uploadResult = await repository
          .uploadImages(optimizedImages);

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

      await fetchOwnBooks(authRepository.currentUser!.uid);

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
