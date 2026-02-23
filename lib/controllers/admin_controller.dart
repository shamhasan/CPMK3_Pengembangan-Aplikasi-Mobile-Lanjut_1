import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:used_book_marketplace_app/controllers/book_controller.dart';
import 'package:used_book_marketplace_app/di/application_module.dart';
import 'package:used_book_marketplace_app/services/auth/repositories/admin_repository.dart';

class AdminController extends GetxController {
  final AdminRepository repository = locator<AdminRepository>();

  final reasonController = TextEditingController();
  final bookController = Get.find<BookController>();
  RxBool isLoading = false.obs;

  Future<void> approvedBook(String bookId) {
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
                final result = await repository.approveBook(bookId);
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
                    // Update local state in BookController
                    final index = bookController.books.indexWhere(
                      (b) => b?.id == bookId,
                    );
                    if (index != -1) {
                      bookController.books[index] = bookController.books[index]!
                          .copyWith(isApproved: "approved");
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
                      onPressed: () => Get.back(),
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
                              // Update local state in BookController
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
            },
            child: Text("Ya"),
          ),
        ],
      ),
    );
  }
}
