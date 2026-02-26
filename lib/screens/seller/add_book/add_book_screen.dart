import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/get_instance.dart';
import 'package:used_book_marketplace_app/controllers/book_controller.dart';
import 'package:used_book_marketplace_app/screens/seller/add_book/components/add_book_form_field.dart';
import 'package:used_book_marketplace_app/screens/seller/add_book/components/image_pick_container.dart';
import 'package:used_book_marketplace_app/screens/widget/custom_button.dart';
import 'package:used_book_marketplace_app/screens/widget/custom_multi_line_text_field.dart';
import 'package:used_book_marketplace_app/screens/widget/custom_text_field.dart';

class AddBookScreen extends StatefulWidget {
  const AddBookScreen({super.key});

  @override
  State<AddBookScreen> createState() => _AddBookScreenState();
}

class _AddBookScreenState extends State<AddBookScreen> {
  final _bookController = Get.put(BookController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Add Book")),
      body: Obx(
        () => SingleChildScrollView(
          child: _bookController.isLoading.value
              ? Center(child: CircularProgressIndicator())
              : _buildContent(),
        ),
      ),
    );
  }

  Padding _buildContent() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          GestureDetector(
            onTap: () {
              _bookController.pickImages();
            },
            child: ImagePickContainer(bookController: _bookController),
          ),
          SizedBox(height: 10),
          AddBookFormField(bookController: _bookController),
          SizedBox(height: 10),
          CustomOutlinedButton(
            onPressed: () {
              _bookController.storeBook();
            },
            height: 45,
            width: double.infinity,
            title: 'Add Book',
          ),
        ],
      ),
    );
  }
}
