import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:used_book_marketplace_app/di/application_module.dart';
import 'package:used_book_marketplace_app/routes/app_routes.dart';

import 'package:used_book_marketplace_app/services/auth/model/app_user.dart';
import 'package:used_book_marketplace_app/services/auth/repositories/auth_repository.dart';

class Authcontrollers extends GetxController {
  final AuthRepository repository = locator<AuthRepository>();

  Rxn<AppUser> currentUser = Rxn<AppUser>();
  var role = "buyer".obs;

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
  final otpController = TextEditingController();
  String? userId;

  Future<void> getCurrentUser() async {
    final user = repository.currentUser;
    if (user != null) {
      final userData = await repository.getUser(user.uid);
      currentUser.value = userData;
      if (userData != null) {
        role.value = userData.role;
      }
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
        role!.toLowerCase(),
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
      if (user != null && !user.emailVerified) {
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
    bool emailVerified = await repository.checkEmailVerified();
    if (emailVerified) {
      await getCurrentUser();
      Get.snackbar(
        "Sukses Verifikasi",
        "Akun anda telah terverifikasi, silakan lanjutkan ke aplikasi",
      );
    }
  }

  Future<void> checkPhoneVerified() async {
    bool phoneVerified = await repository.checkPhoneVerified();
    if (phoneVerified) {
      await getCurrentUser();
      await repository.updateUser(currentUser.value!);
      Get.snackbar(
        "Sukses Verifikasi",
        "Nomor telepon anda telah terverifikasi, silakan lanjutkan ke aplikasi",
      );
    }
  }

  Future<void> requestOTP(String phoneNumberValue) async {
    final user = repository.currentUser;

    if (user != null) {
      user.reload();
      await checkPhoneVerified();
      if (user != null && user.phoneNumber == null) {
        if (phoneNumberValue.isEmpty) {
          Get.snackbar("Error", "Please enter a phone number");
          return;
        }
        String formattedPhone = phoneNumberValue.trim();

        log("input user phone number: $phoneNumberValue");
        log("Original phone number: $formattedPhone");
        if (formattedPhone.startsWith("0")) {
          formattedPhone = formattedPhone.substring(1);
        }
        if (!formattedPhone.startsWith("+62")) {
          formattedPhone = "+62$formattedPhone";
        }
        log("Formatted phone number: $formattedPhone");
        await repository.sendPhoneVerification(formattedPhone, () {
          otpController.clear();
          Get.defaultDialog(
            title: "Enter OTP",
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text("Code has Sent to $formattedPhone"),
                TextField(
                  controller: otpController,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(labelText: "OTP Code"),
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  onSubmitted: (code) async {
                    bool success = await repository.verifyCode(code);
                    if (success) {
                      Get.back();
                      Get.snackbar(
                        "Success",
                        "Phone number verified successfully",
                      );
                      await getCurrentUser();
                      log("message code: $phoneNumberValue");
                    } else {
                      Get.snackbar("Error", "Invalid OTP code");
                    }

                    log("message code: $phoneNumberValue");
                  },
                ),
              ],
            ),
          );
        });
      } else {
        Get.snackbar(
          "Gagal Mengirim Verifikasi",
          "Tidak ada pengguna yang sedang login atau nomor telepon sudah terverifikasi.",
        );
      }
    }
  }

  Future<void> updateSellerLevel() async {
    if (currentUser.value != null) {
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
    role.value = "buyer";
    email.clear();
    password.clear();

    Get.offAllNamed(AppRoutes.login);
  }
}
