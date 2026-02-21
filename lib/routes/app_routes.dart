import 'package:get/get_navigation/get_navigation.dart';
import 'package:used_book_marketplace_app/screens/admin/admin_dashboard_screen.dart';
import 'package:used_book_marketplace_app/screens/auth/login_screen.dart';
import 'package:used_book_marketplace_app/screens/auth/phone_verify_screen.dart';
import 'package:used_book_marketplace_app/screens/auth/register_screen.dart';
import 'package:used_book_marketplace_app/screens/buyer/order_screen.dart';
import 'package:used_book_marketplace_app/screens/buyer/wishlist_screen.dart';
import 'package:used_book_marketplace_app/screens/detail_book_screen.dart';
import 'package:used_book_marketplace_app/screens/main_navigation_screen.dart';
import 'package:used_book_marketplace_app/screens/profile_screen.dart';
import 'package:used_book_marketplace_app/screens/seller/add_book_screen.dart';
import 'package:used_book_marketplace_app/screens/seller/listing_screen.dart';

class AppRoutes {
  static const String register = '/re\gister';
  static const String login = '/login';

  static const String home = '/home';
  static const String profile = '/profile';
  static const String settings = '/settings';
  static const String phone = '/phone';

  static const String listingScreen = '/listing';
  static const String addBookScreen = '/add-book';
  static const String detailBookScreen = '/detail-book';

  static const String adminDashboardScreen = '/admin-dashboard';

  static const String order = '/order';
  static const String wishlist = '/wishlist';

  static final routes = [
    GetPage(name: AppRoutes.register, page: () => RegisterScreen()),
    GetPage(name: AppRoutes.login, page: () => LoginScreen()),
    GetPage(name: AppRoutes.home, page: () => MainNavigationScreen()),
    GetPage(name: AppRoutes.phone, page: () => PhoneVerifyScreen()),

    GetPage(name: AppRoutes.wishlist, page: () => WishlistScreen()),
    GetPage(name: AppRoutes.order, page: () => OrderScreen()),
    GetPage(name: AppRoutes.profile, page: () => ProfileScreen()),

    GetPage(
      name: AppRoutes.adminDashboardScreen,
      page: () => AdminDashboardScreen(),
    ),

    GetPage(name: AppRoutes.listingScreen, page: () => ListingScreen()),
    GetPage(name: AppRoutes.addBookScreen, page: () => AddBookScreen()),
    GetPage(name: AppRoutes.detailBookScreen, page: () => DetailBookScreen()),
  ];
}
