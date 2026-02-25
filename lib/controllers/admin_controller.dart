import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:used_book_marketplace_app/controllers/book_controller.dart';
import 'package:used_book_marketplace_app/di/application_module.dart';
import 'package:used_book_marketplace_app/routes/app_routes.dart';
import 'package:used_book_marketplace_app/services/auth/repositories/admin_repository.dart';
import 'package:used_book_marketplace_app/services/auth/repositories/auth_repository.dart';

class AdminController extends GetxController {
  final AdminRepository repository = locator<AdminRepository>();
  final AuthRepository authRepository = locator<AuthRepository>();
  final _firestore = FirebaseFirestore.instance;

  final reasonController = TextEditingController();
  final bookController = Get.find<BookController>();
  RxBool isLoading = false.obs;

  Future<void> approvedBook(String bookId, String sellerId) {
    return Get.dialog(
      AlertDialog(
        title: Text("Konfirmasi"),
        content: Text("Apakah Anda yakin ingin menyetujui buku ini?"),
        actions: [
          TextButton(onPressed: () => Get.back(), child: Text("Batal")),
          TextButton(
            onPressed: () async {
              try {
                isLoading.value = true;
                final result = await repository.approveBook(bookId, sellerId);
                result.fold(
                  (failure) {
                    Get.back();
                    Get.snackbar(
                      "Gagal",
                      failure,
                      snackPosition: SnackPosition.BOTTOM,
                      duration: Duration(seconds: 2),
                    );
                  },
                  (success) {
                    final index = bookController.books.indexWhere(
                      (b) => b?.id == bookId,
                    );
                    if (index != -1) {
                      bookController.books[index] = bookController.books[index]!
                          .copyWith(isApproved: "approved");
                    }
                    bookController.pendingBooks.removeWhere(
                      (b) => b?.id == bookId,
                    );

                    Get.back();
                    Get.snackbar(
                      "Sukses",
                      success,
                      snackPosition: SnackPosition.BOTTOM,
                      duration: Duration(seconds: 2),
                    );
                  },
                );
                isLoading.value = false;
                Get.back();
              } catch (e) {
                isLoading.value = false;
                Get.back();
              }
            },
            child: Text("Ya"),
          ),
        ],
      ),
    );
  }

  Future<void> rejectBook(String bookId, String reason) {
    return Get.dialog(
      AlertDialog(
        title: Text("Konfirmasi"),
        content: Text("Apakah Anda yakin ingin menolak buku ini?"),
        actions: [
          TextButton(onPressed: () => Get.back(), child: Text("Batal")),
          TextButton(
            onPressed: () {
              Get.dialog(
                AlertDialog(
                  title: Text("Tuliskan notes untuk seller"),
                  content: TextField(
                    controller: reasonController,
                    decoration: InputDecoration(labelText: "Notes"),
                  ),
                  actions: [
                    TextButton(
                      onPressed: () => Get.toNamed(AppRoutes.detailBookScreen),
                      child: Text("Batal"),
                    ),
                    TextButton(
                      onPressed: () async {
                        try {
                          isLoading.value = true;
                          final result = await repository.rejectBook(
                            bookId,
                            reasonController.text,
                          );
                          result.fold(
                            (failure) {
                              Get.back();
                              Get.snackbar(
                                "Gagal",
                                failure,
                                snackPosition: SnackPosition.BOTTOM,
                                duration: Duration(seconds: 2),
                              );
                            },
                            (success) {
                              final index = bookController.books.indexWhere(
                                (b) => b?.id == bookId,
                              );
                              if (index != -1) {
                                bookController.books[index] = bookController
                                    .books[index]!
                                    .copyWith(
                                      isApproved: "rejected",
                                      rejectionNotes: reasonController.text,
                                    );
                              }

                              Get.back();
                              Get.snackbar(
                                "Sukses",
                                success,
                                snackPosition: SnackPosition.BOTTOM,
                                duration: Duration(seconds: 2),
                              );
                            },
                          );
                          isLoading.value = false;
                          Get.toNamed(AppRoutes.detailBookScreen);
                        } catch (e) {
                          isLoading.value = false;
                          Get.toNamed(AppRoutes.detailBookScreen);
                        }
                      },
                      child: Text("Ya"),
                    ),
                  ],
                ),
              );
            },
            child: Text("Ya"),
          ),
        ],
      ),
    );
  }
}
