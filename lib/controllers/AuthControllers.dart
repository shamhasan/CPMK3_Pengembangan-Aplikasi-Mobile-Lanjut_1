import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:used_book_marketplace_app/di/application_module.dart';
import 'package:used_book_marketplace_app/services/auth/repositories/AuthRepository.dart';

class Authcontrollers extends GetxController {
  final AuthRepository repository  = locator<AuthRepository>();

  final email = TextEditingController();
  final password = TextEditingController();
  final name = TextEditingController();
  final role = TextEditingController();


  Future<void> userLogin() async {
    await repository.login(email.text, password.text);
  }

  Future<void> userRegister() async {
    await repository.register(name.text, email.text, password.text, role.text);
  }

  Future<void> userLogout() async {
    await repository.logout();
  }
  
}