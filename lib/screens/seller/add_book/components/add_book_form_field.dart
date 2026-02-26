import 'package:flutter/material.dart';
import 'package:used_book_marketplace_app/controllers/book_controller.dart';
import 'package:used_book_marketplace_app/screens/widget/custom_multi_line_text_field.dart';

import '../../../widget/custom_text_field.dart';

class AddBookFormField extends StatelessWidget {
  AddBookFormField({super.key, required this.bookController});
  final BookController bookController;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CustomTextField(
          prefixIcon: Icon(Icons.title),
          hintText: "Title",
          labelText: "Title",
          controller: bookController.title,
        ),
        SizedBox(height: 10),
        CustomTextField(
          prefixIcon: Icon(Icons.person),
          hintText: "Author",
          labelText: "Author",
          controller: bookController.author,
        ),
        SizedBox(height: 10),
        DropdownButtonFormField<String>(
          initialValue: bookController.selectedConditionLevel.toString(),
          decoration: InputDecoration(
            labelText: "Condition Level",
            prefixIcon: Icon(Icons.grade),
            labelStyle: TextStyle(color: Colors.black),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(15.0),
            ),
          ),
          items: bookController.conditionLevelOptions.map((String value) {
            return DropdownMenuItem<String>(value: value, child: Text(value));
          }).toList(),
          onChanged: (newValue) {
            bookController.selectedConditionLevel.value = newValue!;
          },
        ),
        SizedBox(height: 10),
        DropdownButtonFormField<String>(
          initialValue: bookController.selectedCategory.toString(),
          decoration: InputDecoration(
            labelText: "Category",
            prefixIcon: Icon(Icons.category),
            labelStyle: TextStyle(color: Colors.black),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(15.0),
            ),
          ),
          items: bookController.categoryOptions.map((String value) {
            return DropdownMenuItem<String>(value: value, child: Text(value));
          }).toList(),
          onChanged: (newValue) {
            bookController.selectedCategory.value = newValue!;
          },
        ),
        SizedBox(height: 10),
        CustomTextField(
          prefixIcon: Icon(Icons.price_change),
          prefixText: "Rp ",
          hintText: "Price",
          labelText: "Price",
          typeKeyboard: TextInputType.numberWithOptions(decimal: true),
          controller: bookController.price,
        ),
        SizedBox(height: 10),
        CustomTextField(
          labelText: "Weight",
          hintText: "Weight (gr)",
          typeKeyboard: TextInputType.numberWithOptions(decimal: true),
          controller: bookController.weight,
        ),
        SizedBox(height: 10),
        CustomTextField(
          labelText: "Stock",
          hintText: "Stock",
          typeKeyboard: TextInputType.number,
          controller: bookController.stock,
        ),
        SizedBox(height: 10),
        CustomTextField(
          labelText: "Publisher",
          hintText: "Publisher",
          controller: bookController.publisher,
        ),
        SizedBox(height: 10),
        CustomTextField(
          labelText: "Year Published",
          hintText: "Year Published",
          typeKeyboard: TextInputType.number,
          controller: bookController.yearPublished,
        ),
        SizedBox(height: 10),
        CustomTextField(
          labelText: "ISBN",
          hintText: "ISBN",
          controller: bookController.isbn,
        ),
        SizedBox(height: 10),
        CustomMultiLineTextField(
          minLines: 4,
          maxLines: 10,
          labelText: 'Description',
          hintText: 'Description about the book',
          prefixIcon: Icon(Icons.book),
          controller: bookController.description,
          typeKeyboard: TextInputType.multiline,
        ),
      ],
    );
  }
}
