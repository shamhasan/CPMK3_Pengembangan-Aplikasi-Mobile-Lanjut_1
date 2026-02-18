import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:used_book_marketplace_app/routes/app_routes.dart';

class ListingScreen extends StatefulWidget {
  const ListingScreen({super.key});

  @override
  State<ListingScreen> createState() => _ListingScreenState();
}

class _ListingScreenState extends State<ListingScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Listing")),
      body: SingleChildScrollView(
        child: ListView.builder(
          itemCount: 4,
          shrinkWrap: true,
          physics: ScrollPhysics(),
          itemBuilder: (context, index) {
            return Padding(
              padding: const EdgeInsets.only(
                bottom: 8.0,
                right: 8.0,
                left: 8.0,
              ),
              child: Container(
                height: 70,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: GestureDetector(
                  onTap: () {
                    log("Book Title pressed: $index");
                  },
                  child: ListTile(
                    leading: ClipRRect(
                      borderRadius: BorderRadius.circular(5),
                      child: Image.network(
                        "https://m.media-amazon.com/images/I/81kg51XRc1L._SY466_.jpg",
                        height: 120,
                        width: 60,
                        fit: BoxFit.cover,
                      ),
                    ),
                    title: Text("Book Title"),
                    subtitle: Text("Book Author"),
                    trailing: Container(
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.red),
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(4.0),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text("Unverified"),
                            SizedBox(width: 5),
                            Container(
                              height: 5,
                              width: 5,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: Colors.red,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Get.toNamed(AppRoutes.addBookScreen);
        },
        child: Icon(Icons.add),
      ),
    );
  }
}
