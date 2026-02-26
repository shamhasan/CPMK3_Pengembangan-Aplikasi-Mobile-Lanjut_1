import 'package:get/get_navigation/get_navigation.dart';
import 'package:used_book_marketplace_app/screens/admin/admin_dashboard_screen.dart';
import 'package:used_book_marketplace_app/screens/auth/login_screen.dart';
import 'package:used_book_marketplace_app/screens/auth/phone_and_address_verify_screen.dart';
import 'package:used_book_marketplace_app/screens/auth/register_screen.dart';
import 'package:used_book_marketplace_app/screens/buyer/cart_screen.dart';
import 'package:used_book_marketplace_app/screens/buyer/checkout_screen/check_out_screen.dart';
import 'package:used_book_marketplace_app/screens/buyer/order/detail_order/detail_order_screen.dart';
import 'package:used_book_marketplace_app/screens/buyer/order_confirmation_screen.dart';
import 'package:used_book_marketplace_app/screens/buyer/search_screen.dart';
import 'package:used_book_marketplace_app/screens/buyer/wishlist_screen.dart';
import 'package:used_book_marketplace_app/screens/detail_book_screen/detail_book_screen.dart';
import 'package:used_book_marketplace_app/screens/main_navigation_screen.dart';
import 'package:used_book_marketplace_app/screens/profile_screen.dart';
import 'package:used_book_marketplace_app/screens/seller/add_book/add_book_screen.dart';
import 'package:used_book_marketplace_app/screens/seller/listing_screen.dart';
import 'package:used_book_marketplace_app/screens/seller/notification_screen.dart';

class AppRoutes {
  static const String register = '/register';
  static const String login = '/login';

  static const String home = '/home';
  static const String profile = '/profile';
  static const String settings = '/settings';
  static const String phone = '/phone';
  static const String search = '/search';

  static const String notificationScreen = '/notification';
  static const String listingScreen = '/listing';
  static const String addBookScreen = '/add-book';
  static const String detailBookScreen = '/detail-book';

  static const String adminDashboardScreen = '/admin-dashboard';

  static const String checkout = '/checkout';
  static const String wishlist = '/wishlist';
  static const String orderConfirmation = '/order-confirmation';
  static const String detailOrder = '/detail-order';

  static const String cart = '/cart';

  static final routes = [
    GetPage(name: AppRoutes.register, page: () => RegisterScreen()),
    GetPage(name: AppRoutes.login, page: () => LoginScreen()),
    GetPage(name: AppRoutes.home, page: () => MainNavigationScreen()),
    GetPage(name: AppRoutes.phone, page: () => PhoneAndAddressVerifyScreen()),

    GetPage(name: AppRoutes.wishlist, page: () => WishlistScreen()),
    GetPage(name: AppRoutes.checkout, page: () => CheckoutScreen()),
    GetPage(name: AppRoutes.detailOrder, page: () => DetailOrderScreen()),
    GetPage(name: AppRoutes.cart, page: () => CartScreen()),
    GetPage(name: AppRoutes.search, page: () => SearchScreen()),
    GetPage(
      name: AppRoutes.notificationScreen,
      page: () => NotificationScreen(),
    ),

    GetPage(
      name: AppRoutes.orderConfirmation,
      page: () => const OrderConfirmationScreen(),
    ),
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
