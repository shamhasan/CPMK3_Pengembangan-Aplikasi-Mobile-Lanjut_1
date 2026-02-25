import 'package:get_it/get_it.dart';
import 'package:used_book_marketplace_app/services/auth/datasources/admin_data_source.dart';
import 'package:used_book_marketplace_app/services/auth/datasources/auth_data_source.dart';
import 'package:used_book_marketplace_app/services/book/data_source.dart/book_data_source.dart';
import 'package:used_book_marketplace_app/services/order/datasources.dart/notification_data_source.dart';
import 'package:used_book_marketplace_app/services/order/datasources.dart/order_data_source.dart';

void initDataSourcesModule(GetIt locator) {
  locator.registerLazySingleton<AuthDataSource>(() => AuthDataSource());
  locator.registerLazySingleton<BookDataSource>(() => BookDataSource());
  locator.registerLazySingleton<OrderDataSource>(() => OrderDataSource());
  locator.registerLazySingleton<NotificationDataSource>(
    () => NotificationDataSource(),
  );
  locator.registerLazySingleton<AdminDataSource>(() => AdminDataSource());
}
