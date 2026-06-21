import 'dart:developer';

import 'package:dartz/dartz.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:used_book_marketplace_app/const/app_constant.dart';
import 'package:used_book_marketplace_app/di/application_module.dart';
import 'package:used_book_marketplace_app/routes/app_routes.dart';

import 'package:used_book_marketplace_app/services/auth/model/app_user.dart';
import 'package:used_book_marketplace_app/services/auth/repositories/auth_repository.dart';

class AuthController extends GetxController {
  final AuthRepository repository = locator<AuthRepository>();

  Rxn<AppUser> currentUser = Rxn<AppUser>();

  RxString selectedRole = Role.Buyer.name.obs;

  RxBool isLoading = false.obs;
  Rxn<Seller> bookOwner = Rxn<Seller>();

  @override
  void onReady() async {
    super.onReady();
    if (repository.currentUser != null) {
      await getCurrentUser();
      Get.offAllNamed(AppRoutes.home);
    }
  }

  final email = TextEditingController();
  final password = TextEditingController();
  final name = TextEditingController();
  final phoneNumber = TextEditingController();

  final address = TextEditingController();
  String? userId;

  Future<void> getCurrentUser() async {
    final user = repository.currentUser;
    if (user != null) {
      final userData = await repository.getUser(user.uid);
      userData.fold(
        (error) {
          Get.snackbar("Error", error.toString());
        },
        (user) {
          currentUser.value = user;
          if (user != null) {
            selectedRole.value = user.role;
          }
        },
      );
    }
  }

  Future<void> userLogin() async {
    await repository.login(email.text, password.text);
    await getCurrentUser();
    Get.offAllNamed(AppRoutes.home);
  }

  Future<void> userRegister() async {
    try {
      await repository.register(
        email.value.text,
        password.value.text,
        name.value.text,
        selectedRole.toLowerCase(),
      );
      await getCurrentUser();
      Get.offAllNamed(AppRoutes.home);
    } catch (e) {
      Get.snackbar('Register gagal', e.toString());
    }
  }

  Future<void> sendEmailVerification() async {
    final user = repository.currentUser;

    if (user != null) {
      user.reload();
      await checkEmailVerified();
      if (!user.emailVerified) {
        await user.sendEmailVerification();
        Get.snackbar(
          'Verifikasi Email',
          'Email verifikasi telah dikirim. Silakan cek inbox Anda.',
        );
      } else {
        Get.snackbar(
          'Gagal Mengirim Verifikasi',
          'Tidak ada pengguna yang sedang login atau email sudah terverifikasi.',
        );
      }
    }
  }

  Future<void> checkEmailVerified() async {
    final emailVerified = await repository.checkEmailVerified();
    emailVerified.fold(
      (error) {
        Get.snackbar("Error", error.toString());
      },
      (emailVerified) {
        if (emailVerified) {
          getCurrentUser();
          Get.snackbar(
            "Sukses Verifikasi",
            "Akun anda telah terverifikasi, silakan lanjutkan ke aplikasi",
          );
        }
      },
    );
  }

  Future<void> phoneVerify(AppUser user, String phoneNumber) async {
    if (phoneNumber.isEmpty || phoneNumber.length < 8) {
      Get.snackbar("Warning", "Masukkan nomor telepon yang valid!");
      return;
    }

    final result = await repository.phoneVerify(user, phoneNumber);

    result.fold(
      (errorMessage) {
        Get.snackbar(
          "Failed",
          errorMessage,
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Get.theme.colorScheme.error,
          colorText: Get.theme.colorScheme.onError,
        );
      },
      (successMessage) async {
        Get.snackbar(
          "Sukses",
          successMessage,
          snackPosition: SnackPosition.BOTTOM,
        );

        await updateSellerLevel();
      },
    );
  }

  Future<void> updateSellerLevel() async {
    if (currentUser.value != null && currentUser.value is Seller) {
      await repository.updateSellerLevel(currentUser.value!.id);
      await getCurrentUser();
    }
  }

  Future<void> refreshUserData() async {
    try {
      final user = repository.currentUser;
      if (user != null) {
        await user.reload();
        await repository.updateSellerLevel(user.uid);
        await getCurrentUser();

        Get.snackbar(
          "Sukses",
          "Data berhasil diperbarui",
          snackPosition: SnackPosition.BOTTOM,
        );
      }
    } catch (e) {
      log("Error saat refresh data: $e");
      Get.snackbar("Error", "Gagal memperbarui data");
    }
  }

  Future<void> userLogout() async {
    await repository.logout();

    currentUser.value = null;
    selectedRole.value = "buyer";
    email.clear();
    password.clear();

    Get.offAllNamed(AppRoutes.login);
  }

  Future<void> getUserById(String userId) async {
    try {
      final user = await repository.getUser(userId);
      user.fold(
        (error) {
          Get.snackbar("Error", error.toString());
        },
        (user) {
          bookOwner.value = user as Seller;
        },
      );
    } catch (e) {
      Get.snackbar("Error", e.toString());
    }
  }

  Future<void> phoneAndAddressVerify(String phoneNumber, String address) async {
    if (phoneNumber.isEmpty || phoneNumber.length < 8) {
      Get.snackbar("Warning", "Masukkan nomor telepon yang valid!");
      return;
    }

    if (address.isEmpty) {
      Get.snackbar("Warning", "Masukkan alamat yang valid!");
      return;
    }

    final user = currentUser.value;

    if (user is Seller && user != null) {
      final result = await repository.phoneAndAddressVerify(
        user,
        phoneNumber,
        address,
      );

      result.fold(
        (errorMessage) {
          Get.snackbar(
            "Failed",
            errorMessage,
            snackPosition: SnackPosition.BOTTOM,
            backgroundColor: Get.theme.colorScheme.error,
            colorText: Get.theme.colorScheme.onError,
          );
        },
        (successMessage) async {
          user.address = address;
          user.phoneNumber = phoneNumber;
          currentUser.refresh();

          Get.snackbar(
            "Sukses",
            successMessage,
            snackPosition: SnackPosition.BOTTOM,
          );
        },
      );
      log("Terupdate : ${user.address} & ${user.phoneNumber}");
    }
    if (user is Buyer && user != null) {
      final result = await repository.phoneAndAddressVerify(
        user,
        phoneNumber,
        address,
      );

      result.fold(
        (errorMessage) {
          Get.snackbar(
            "Failed",
            errorMessage,
            snackPosition: SnackPosition.BOTTOM,
            backgroundColor: Get.theme.colorScheme.error,
            colorText: Get.theme.colorScheme.onError,
          );
        },
        (successMessage) async {
          user.address = address;
          user.phoneNumber = phoneNumber;
          currentUser.refresh();

          Get.snackbar(
            "Sukses",
            successMessage,
            snackPosition: SnackPosition.BOTTOM,
          );
        },
      );
      log("Terupdate : ${user.address} & ${user.phoneNumber}");
    }
  }

  Future<Either<String, String>> getBuyerPhoneAndAddres() async {
    try {
      final user = currentUser.value;
      if (user is Buyer) {
        if (user.phoneNumber.isEmpty || user.address.isEmpty) {
          return Left("User tidak memiliki nomor telepon atau alamat");
        } else if (user.phoneNumber.isNotEmpty && user.address.isNotEmpty) {
          return Right("User memiliki nomor telepon dan alamat");
        }
        return Left("User tidak memiliki nomor telepon atau alamat");
      } else {
        return Left("User tidak memiliki nomor telepon atau alamat");
      }
    } catch (e) {
      return Left(e.toString());
    }
  }
}
