import 'package:get_it/get_it.dart';
import 'package:used_book_marketplace_app/di/repository_module.dart';

final locator = GetIt.instance;

Future<void> init() async {
  initRepositoriesModule(locator);
}