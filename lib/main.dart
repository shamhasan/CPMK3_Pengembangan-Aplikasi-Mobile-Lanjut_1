import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:used_book_marketplace_app/screens/main_navigation_screen.dart';
import 'di/application_module.dart' as di;
import 'package:used_book_marketplace_app/routes/app_routes.dart';
import 'package:used_book_marketplace_app/screens/auth/login_screen.dart';
import 'package:used_book_marketplace_app/screens/auth/register_screen.dart';
import 'package:used_book_marketplace_app/screens/buyer/home_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await di.init();
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      getPages: AppRoutes.routes,
      home: const RegisterScreen(),
    );
  }
}
