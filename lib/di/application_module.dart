import 'package:firebase_core/firebase_core.dart';
import 'package:get/get.dart';
import 'package:get_it/get_it.dart';
import 'package:used_book_marketplace_app/di/repository_module.dart';

final locator = GetIt.instance;

Future<void> init() async {
  await Get.putAsync<FirebaseApp>(() async {
    return await Firebase.initializeApp();
  });
  initRepositoriesModule(locator);
}