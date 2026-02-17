import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:used_book_marketplace_app/di/application_module.dart';
import 'package:used_book_marketplace_app/routes/app_routes.dart';

import 'package:used_book_marketplace_app/services/auth/model/app_user.dart';
import 'package:used_book_marketplace_app/services/auth/repositories/AuthRepository.dart';

class Authcontrollers extends GetxController {
  final AuthRepository repository = locator<AuthRepository>();

  Rxn<AppUser> currentUser = Rxn<AppUser>();
  var role = "buyer".obs;

  @override
  void onReady()async {
    super.onReady();
    if (repository.currentUser != null) {
      await getCurrentUser();
      Get.offAllNamed(AppRoutes.home);
    }
  }

  final email = TextEditingController();
  final password = TextEditingController();
  final name = TextEditingController();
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

  Future<void> userLogout() async {
    await repository.logout();

    currentUser.value = null; 
    role.value = "buyer";
    email.clear();
    password.clear();

    Get.offAllNamed(AppRoutes.login);
  }
}
