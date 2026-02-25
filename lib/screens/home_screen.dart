import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:used_book_marketplace_app/components/card/home_screen_card_builder.dart';
import 'package:used_book_marketplace_app/controllers/admin_controller.dart';
import 'package:used_book_marketplace_app/controllers/auth_controller.dart';
import 'package:used_book_marketplace_app/controllers/book_controller.dart';
import 'package:used_book_marketplace_app/controllers/initial_controller.dart';
import 'package:used_book_marketplace_app/controllers/order_controller.dart';
import 'package:used_book_marketplace_app/routes/app_routes.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});
  final bookController = Get.put(BookController());
  final adminController = Get.put(AdminController());
  final authController = Get.find<AuthController>();
  final orderController = Get.put(OrderController());
  final initialController = Get.put(InitialController());

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.lightBlueAccent,
          shadowColor: Colors.black,
          elevation: 4,
          title: Row(
            children: [
              Icon(Icons.book, size: 32),
              Text(
                "BookMart",
                style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
              ),
            ],
          ),
          actions: [
            IconButton(
              icon: Icon(Icons.search),
              onPressed: () {
                Get.toNamed(AppRoutes.search);
              },
            ),
            IconButton(
              icon: Icon(Icons.shopping_cart_outlined),
              onPressed: () async {
                await orderController.getCartItems(
                  authController.currentUser.value!.id,
                );
                Get.toNamed(AppRoutes.cart);
              },
            ),
          ],
        ),
        body: RefreshIndicator(
          onRefresh: () async {
            initialController.onInit();
          },
          child: SingleChildScrollView(
            scrollDirection: Axis.vertical,
            physics: BouncingScrollPhysics(),
            child: _buildContent(context),
          ),
        ),
      ),
    );
  }

  Widget _buildContent(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: double.infinity,
            height: 150,
            decoration: BoxDecoration(
              color: Colors.lightBlueAccent,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.campaign, size: 48),
                  Text(
                    "Banner",
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
          ),
          SizedBox(height: 8),
          Container(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Kategori",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                Container(
                  height: 25,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: bookController.categoryOptions.length,
                    itemBuilder: (context, index) {
                      return Padding(
                        padding: const EdgeInsets.only(right: 4.0),
                        child: OutlinedButton(
                          onPressed: () {
                            log(
                              "Kategori: ${bookController.categoryOptions[index]}",
                            );
                          },
                          child: Text(bookController.categoryOptions[index]),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 8),
          Obx(() {
            if (authController.isLoading.value) {
              return const Center(child: CircularProgressIndicator());
            } else {
              return HomeScreenCardBuilder(
                bookController: bookController,
                authController: authController,
              );
            }
          }),
        ],
      ),
    );
  }
}
