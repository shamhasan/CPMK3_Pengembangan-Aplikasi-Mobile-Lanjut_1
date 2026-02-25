import 'dart:developer';
import 'package:used_book_marketplace_app/controllers/book_controller.dart';
import 'package:used_book_marketplace_app/routes/app_routes.dart';

import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:used_book_marketplace_app/controllers/admin_controller.dart';
import 'package:used_book_marketplace_app/controllers/auth_controller.dart';
import 'package:used_book_marketplace_app/controllers/order_controller.dart';

import 'package:used_book_marketplace_app/services/auth/model/app_user.dart';
import 'package:used_book_marketplace_app/services/book/model/book.dart';

class DetailBookScreen extends StatelessWidget {
  const DetailBookScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final adminController = Get.find<AdminController>();
    final orderController = Get.find<OrderController>();
    final bookController = Get.find<BookController>();
    if (Get.arguments == null || Get.arguments["book"] == null) {
      return const Scaffold(
        body: Center(child: Text("Data buku tidak ditemukan")),
      );
    }
    final book = Get.arguments["book"] as Book;
    final authController = Get.find<AuthController>();
    final owner = authController.bookOwner.value as Seller;

    return Scaffold(
      backgroundColor: Colors.white,
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          onPressed: () => Get.back(),
          icon: Icon(Icons.arrow_back, color: Colors.white),
        ),
        actions: [
          authController.currentUser.value is Buyer
              ? Obx(() {
                  final isFav = bookController.wishlistedIds.contains(book.id);
                  return IconButton(
                    onPressed: () {
                      bookController.addWishList(book.id);
                    },
                    icon: Icon(
                      isFav ? Icons.favorite : Icons.favorite_border,
                      color: isFav ? Colors.red : Colors.white,
                    ),
                  );
                })
              : const SizedBox(),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.all(Radius.circular(16)),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(16),
                  topRight: Radius.circular(16),
                ),
                child: CarouselSlider(
                  items: book.images.map((image) {
                    return Image.network(
                      image,
                      fit: BoxFit.cover,
                      height: double.infinity,
                      width: double.infinity,
                    );
                  }).toList(),
                  options: CarouselOptions(
                    autoPlay: true,
                    aspectRatio: 16 / 9,
                    enlargeCenterPage: true,
                    viewportFraction: 1,
                    height: 450,
                    enableInfiniteScroll: true,
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Column(
                        children: [
                          Container(
                            height: 40,
                            width: 40,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.blue,
                              image: DecorationImage(
                                image: NetworkImage(
                                  "https://static.vecteezy.com/system/resources/thumbnails/009/292/244/small/default-avatar-icon-of-social-media-user-vector.jpg",
                                ),
                                fit: BoxFit.cover,
                              ),
                              border: Border.all(color: Colors.grey),
                            ),
                          ),
                          SizedBox(height: 4),
                          Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(4),
                              color: Colors.green,
                            ),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 4.0,
                                vertical: 1.0,
                              ),
                              child: Text(owner.rating.toString() + "⭐"),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(width: 8),
                      Expanded(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              book.title,
                              overflow: TextOverflow.ellipsis,
                              maxLines: 2,
                              style: TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              owner.address.isEmpty
                                  ? "Indonesia" + "\n" + owner.phoneNumber
                                  : owner.address + "\n" + owner.phoneNumber,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  Divider(color: Colors.grey),
                  SizedBox(height: 16),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Text(
                        "Price: ",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.normal,
                        ),
                      ),
                      SizedBox(width: 8),
                      Text(
                        "Rp." + book.price.toString(),
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 4),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Text(
                        "Condition: ",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.normal,
                        ),
                      ),
                      SizedBox(width: 8),
                      Text(
                        "${book.conditionText} (${book.conditionLevel})",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 4),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Text(
                        "Category: ",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.normal,
                        ),
                      ),
                      SizedBox(width: 8),
                      Text(
                        "${book.category}",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 4),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Text(
                        "Stock: ",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.normal,
                        ),
                      ),
                      SizedBox(width: 8),
                      Text(
                        "${book.stock}",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 16),
                  Divider(color: Colors.grey),
                  Text(
                    "Description",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 4),
                  Text(book.description),
                  SizedBox(height: 16),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: authController.currentUser.value is Admin
          ? book.isApproved == "pending"
                ? Container(
                    decoration: BoxDecoration(
                      color: Colors.blue[50],
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(16),
                        topRight: Radius.circular(16),
                      ),
                    ),
                    padding: EdgeInsets.all(8),
                    child: Row(
                      children: [
                        Expanded(
                          child: ElevatedButton(
                            onPressed: () {
                              adminController.approvedBook(
                                book.id,
                                book.sellerId,
                              );
                            },
                            child: Text("Approved"),
                          ),
                        ),
                        SizedBox(width: 16),
                        Container(
                          width: 100,
                          child: ElevatedButton(
                            onPressed: () {
                              adminController.rejectBook(
                                book.id,
                                adminController.reasonController.text,
                              );
                            },
                            child: Text("Reject"),
                          ),
                        ),
                      ],
                    ),
                  )
                : null
          : authController.currentUser.value is Buyer
          ? Container(
              decoration: BoxDecoration(
                color: Colors.blue[50],
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(16),
                  topRight: Radius.circular(16),
                ),
              ),
              padding: EdgeInsets.all(8),
              child: Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () async {
                        final result = await orderController.storeOrder(
                          book,
                          authController.currentUser.value! as Buyer,
                        );
                        result.fold(
                          (l) => Get.snackbar("Gagal", l),
                          (order) => Get.toNamed(AppRoutes.checkout),
                        );
                      },
                      child: Text("Buy Now"),
                    ),
                  ),
                  SizedBox(width: 16),
                  Container(
                    width: 100,
                    child: ElevatedButton(
                      onPressed: () {
                        orderController.storeOrder(
                          book,
                          authController.currentUser.value! as Buyer,
                        );
                        log(
                          "${book.title} added to ${authController.currentUser.value!.name} cart",
                        );
                      },
                      child: Icon(Icons.shopping_cart),
                    ),
                  ),
                ],
              ),
            )
          : null,
    );
  }
}
