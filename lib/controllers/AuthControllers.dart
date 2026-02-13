import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:used_book_marketplace_app/di/application_module.dart';
import 'package:used_book_marketplace_app/routes/app_routes.dart';

import 'package:used_book_marketplace_app/services/auth/model/app_user.dart';
import 'package:used_book_marketplace_app/services/auth/repositories/AuthRepository.dart';

class Authcontrollers extends GetxController {
  final AuthRepository repository = locator<AuthRepository>();

  Rxn<AppUser> currentUser = Rxn<AppUser>();

  @override
  void onReady() {
    super.onReady();
    if (repository.currentUser != null) {
      getCurrentUser();
      Get.offAllNamed(AppRoutes.home);
    }
  }

  final email = TextEditingController();
  final password = TextEditingController();
  final name = TextEditingController();
  String? userId;
  String? role;

  Future<void> getCurrentUser() async {
    final user = repository.currentUser;
    if (user != null) {
      final userData = await repository.getUser(user.uid);
      currentUser.value = userData;
    }
  }

  Future<void> userLogin() async {
    await repository.login(email.value.text, password.value.text);
    await getCurrentUser();
    Get.offAllNamed(AppRoutes.home);
  }

  Future<void> userRegister() async {
    await repository.register(
      email.value.text,
      password.value.text,
      name.value.text,
      role!.toLowerCase(),
    );
    Get.offAllNamed(AppRoutes.home);
  }

  Future<void> userLogout() async {
    await repository.logout();
    Get.offAllNamed(AppRoutes.login);
  }
}
