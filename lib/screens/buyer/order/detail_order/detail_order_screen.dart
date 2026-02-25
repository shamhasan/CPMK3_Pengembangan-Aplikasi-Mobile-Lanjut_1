import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:used_book_marketplace_app/const/app_constant.dart';
import 'package:used_book_marketplace_app/controllers/order_controller.dart';
import 'package:used_book_marketplace_app/services/book/model/book.dart';
import 'package:used_book_marketplace_app/services/order/model/order.dart';
import 'package:used_book_marketplace_app/services/auth/model/app_user.dart';

class DetailOrderScreen extends StatelessWidget {
  const DetailOrderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final orderController = Get.find<OrderController>();

    return FutureBuilder<Map<String, dynamic>>(
      future: orderController.loadDetailData(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        if (snapshot.hasError) {
          return Scaffold(
            appBar: AppBar(),
            body: Center(child: Text(snapshot.error.toString())),
          );
        }

        final data = snapshot.data!;
        final Book book = data['book'];
        final Order? order = data['order'];
        final Seller? seller = data['seller'];

        return Scaffold(
          backgroundColor: Colors.white,
          extendBodyBehindAppBar: true,
          appBar: AppBar(
            backgroundColor: Colors.transparent,
            elevation: 0,
            leading: IconButton(
              onPressed: () => Get.back(),
              icon: const Icon(Icons.arrow_back, color: Colors.white),
            ),
          ),
          body: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: double.infinity,
                  decoration: const BoxDecoration(
                    borderRadius: BorderRadius.all(Radius.circular(16)),
                  ),
                  child: ClipRRect(
                    borderRadius: const BorderRadius.only(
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
                                  image: const DecorationImage(
                                    image: NetworkImage(
                                      "https://static.vecteezy.com/system/resources/thumbnails/009/292/244/small/default-avatar-icon-of-social-media-user-vector.jpg",
                                    ),
                                    fit: BoxFit.cover,
                                  ),
                                  border: Border.all(color: Colors.grey),
                                ),
                              ),
                              const SizedBox(height: 4),
                              if (seller != null)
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
                                    child: Text("${seller.rating}⭐"),
                                  ),
                                ),
                            ],
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  book.title,
                                  overflow: TextOverflow.ellipsis,
                                  maxLines: 2,
                                  style: const TextStyle(
                                    fontSize: 24,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                if (seller != null)
                                  Text(
                                    seller.address.isEmpty
                                        ? "Indonesia\n${seller.phoneNumber}"
                                        : "${seller.address}\n${seller.phoneNumber}",
                                  ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const Divider(color: Colors.grey),
                      const SizedBox(height: 16),
                      _buildDetailRow("Price:", "Rp.${book.price}"),
                      const SizedBox(height: 4),
                      _buildDetailRow(
                        "Condition:",
                        "${book.conditionText} (${book.conditionLevel})",
                      ),
                      const SizedBox(height: 4),
                      _buildDetailRow("Category:", "${book.category}"),
                      const SizedBox(height: 4),
                      _buildDetailRow("Stock:", "${book.stock}"),
                      const SizedBox(height: 16),
                      const Divider(color: Colors.grey),
                      const Text(
                        "Description",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(book.description),
                      const SizedBox(height: 16),
                    ],
                  ),
                ),
              ],
            ),
          ),
          bottomNavigationBar: order != null
              ? Container(
                  decoration: BoxDecoration(
                    color: Colors.blue[50],
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(16),
                      topRight: Radius.circular(16),
                    ),
                  ),
                  padding: const EdgeInsets.all(8),
                  child: Row(
                    children: [
                      Expanded(
                        child: Obx(() {
                          return DropdownButton<OrderStatus>(
                            value: OrderStatus.values.firstWhere(
                              (e) =>
                                  e.name ==
                                  orderController.selectedOrderStatus.value,
                              orElse: () => OrderStatus.pending,
                            ),
                            items: OrderStatus.values
                                .map(
                                  (e) => DropdownMenuItem(
                                    value: e,
                                    child: Text(e.name),
                                  ),
                                )
                                .toList(),
                            onChanged: (value) {
                              if (value != null) {
                                orderController.selectedOrderStatus.value =
                                    value.name;
                              }
                            },
                          );
                        }),
                      ),
                      const SizedBox(width: 16),
                      SizedBox(
                        width: 100,
                        child: ElevatedButton(
                          onPressed: () {
                            orderController.updateOrderStatus(order.id);
                          },
                          child: const Text("Update"),
                        ),
                      ),
                    ],
                  ),
                )
              : null,
        );
      },
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.normal),
        ),
        const SizedBox(width: 8),
        Text(
          value,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
      ],
    );
  }
}
