import 'package:get_it/get_it.dart';
import 'package:used_book_marketplace_app/services/auth/repositories/admin_repository.dart';

import 'package:used_book_marketplace_app/services/auth/repositories/auth_repository.dart';
import 'package:used_book_marketplace_app/services/book/repositories/book_repository.dart';
import 'package:used_book_marketplace_app/services/order/repositories/order_repository.dart';
import 'package:used_book_marketplace_app/services/order/repositories/voucher_repositories.dart';
import 'package:used_book_marketplace_app/services/review/repositories/review_repositories.dart';

void initRepositoriesModule(GetIt locator) {
  locator.registerLazySingleton<AuthRepository>(() => AuthRepository());
  locator.registerLazySingleton<BookRepository>(() => BookRepository());
  locator.registerLazySingleton<AdminRepository>(() => AdminRepository());
  locator.registerLazySingleton<OrderRepository>(() => OrderRepository());
  locator.registerLazySingleton<VoucherRepositories>(
    () => VoucherRepositories(),
  );

  locator.registerLazySingleton<ReviewRepositories>(() => ReviewRepositories());
}
