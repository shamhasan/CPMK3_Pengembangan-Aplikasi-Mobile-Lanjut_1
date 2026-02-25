import 'package:firebase_core/firebase_core.dart';
import 'package:get/get.dart';
import 'package:get_it/get_it.dart';
import 'package:used_book_marketplace_app/di/datasource_module.dart';
import 'package:used_book_marketplace_app/di/repository_module.dart';
import 'package:used_book_marketplace_app/firebase_options.dart';

final locator = GetIt.instance;

Future<void> init() async {
  await Get.putAsync<FirebaseApp>(() async {
    return await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
  });
  initRepositoriesModule(locator);
  initDataSourcesModule(locator);
}
