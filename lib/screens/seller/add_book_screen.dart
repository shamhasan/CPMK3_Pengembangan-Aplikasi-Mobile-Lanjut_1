import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/get_instance.dart';
import 'package:used_book_marketplace_app/controllers/book_controller.dart';
import 'package:used_book_marketplace_app/screens/widget/custom_button.dart';
import 'package:used_book_marketplace_app/screens/widget/custom_multi_line_text_field.dart';
import 'package:used_book_marketplace_app/screens/widget/custom_text_field.dart';

class AddBookScreen extends StatefulWidget {
  const AddBookScreen({super.key});

  @override
  State<AddBookScreen> createState() => _AddBookScreenState();
}

class _AddBookScreenState extends State<AddBookScreen> {
  final _bookController = Get.put(Bookcontroller());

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
          Container(
            height: 200,
            width: double.infinity,
            decoration: BoxDecoration(
              border: Border.all(color: Colors.blue, width: 2),
              borderRadius: BorderRadius.circular(10),
            ),
            child: _bookController.images.isNotEmpty
                ? GridView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: _bookController.images.length,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                    ),
                    itemBuilder: (context, index) {
                      return GestureDetector(
                        onTap: () {
                          _bookController.removeImage(index);
                        },
                        child: Image.file(_bookController.images[index]),
                      );
                    },
                  )
                : GestureDetector(
                    onTap: () {
                      _bookController.pickImages();
                    },
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.add, size: 50),
                        Text("Add Images (min 4 photos)"),
                      ],
                    ),
                  ),
          ),
          SizedBox(height: 10),
          CustomTextField(
            prefixIcon: Icon(Icons.title),
            hintText: "Title",
            labelText: "Title",
            controller: _bookController.title,
          ),
          SizedBox(height: 10),
          CustomTextField(
            prefixIcon: Icon(Icons.person),
            hintText: "Author",
            labelText: "Author",
            controller: _bookController.author,
          ),
          SizedBox(height: 10),
          DropdownButtonFormField<String>(
            initialValue: _bookController.selectedConditionLevel.toString(),
            decoration: InputDecoration(
              labelText: "Condition Level",
              prefixIcon: Icon(Icons.grade),
              labelStyle: TextStyle(color: Colors.black),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(15.0),
              ),
            ),
            items: _bookController.conditionLevelOptions.map((String value) {
              return DropdownMenuItem<String>(value: value, child: Text(value));
            }).toList(),
            onChanged: (newValue) {
              setState(() {
                _bookController.selectedConditionLevel.value = newValue!;
              });
            },
          ),
          SizedBox(height: 10),
          DropdownButtonFormField<String>(
            initialValue: _bookController.selectedCategory.toString(),
            decoration: InputDecoration(
              labelText: "Category",
              prefixIcon: Icon(Icons.category),
              labelStyle: TextStyle(color: Colors.black),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(15.0),
              ),
            ),
            items: _bookController.categoryOptions.map((String value) {
              return DropdownMenuItem<String>(value: value, child: Text(value));
            }).toList(),
            onChanged: (newValue) {
              setState(() {
                _bookController.selectedCategory.value = newValue!;
              });
            },
          ),
          SizedBox(height: 10),
          CustomTextField(
            prefixIcon: Icon(Icons.price_change),
            prefixText: "Rp ",
            hintText: "Price",
            labelText: "Price",
            typeKeyboard: TextInputType.numberWithOptions(decimal: true),
            controller: _bookController.price,
          ),
          SizedBox(height: 10),
          CustomTextField(
            labelText: "Weight",
            hintText: "Weight (gr)",
            typeKeyboard: TextInputType.numberWithOptions(decimal: true),
            controller: _bookController.weight,
          ),
          SizedBox(height: 10),
          CustomTextField(
            labelText: "Stock",
            hintText: "Stock",
            typeKeyboard: TextInputType.number,
            controller: _bookController.stock,
          ),
          SizedBox(height: 10),
          CustomTextField(
            labelText: "Publisher",
            hintText: "Publisher",
            controller: _bookController.publisher,
          ),
          SizedBox(height: 10),
          CustomTextField(
            labelText: "Year Published",
            hintText: "Year Published",
            typeKeyboard: TextInputType.number,
            controller: _bookController.yearPublished,
          ),
          SizedBox(height: 10),
          CustomTextField(
            labelText: "ISBN",
            hintText: "ISBN",
            controller: _bookController.isbn,
          ),
          SizedBox(height: 10),
          CustomMultiLineTextField(
            minLines: 4,
            maxLines: 10,
            labelText: 'Description',
            hintText: 'Description about the book',
            prefixIcon: Icon(Icons.book),
            controller: _bookController.description,
            typeKeyboard: TextInputType.multiline,
          ),
          SizedBox(height: 10),
          CustomOutlinedButton(
            onPressed:
                _bookController.title.text.isEmpty ||
                    _bookController.author.text.isEmpty ||
                    _bookController.price.text.isEmpty ||
                    _bookController.description.text.isEmpty ||
                    _bookController.weight.text.isEmpty ||
                    _bookController.stock.text.isEmpty ||
                    _bookController.publisher.text.isEmpty ||
                    _bookController.yearPublished.text.isEmpty ||
                    _bookController.isbn.text.isEmpty ||
                    _bookController.images.isEmpty
                ? () {
                    Get.snackbar(
                      "Error",
                      "Please fill all the fields",
                      backgroundColor: Colors.red,
                      colorText: Colors.white,
                    );
                    return null;
                  }
                : () {
                    _bookController.storeBook();
                  },
            height: 45,
            width: double.infinity,
            title: 'Add Book',
            foregroundColor: Colors.white,
            backgroundColor: Colors.blueAccent,
            sideColor: Colors.blueAccent,
          ),
        ],
      ),
    );
  }
}
