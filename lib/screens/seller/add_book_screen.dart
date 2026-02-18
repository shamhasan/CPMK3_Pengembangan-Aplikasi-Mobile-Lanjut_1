import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:used_book_marketplace_app/screens/widget/custom_text_field.dart';

class AddBookScreen extends StatefulWidget {
  const AddBookScreen({super.key});

  @override
  State<AddBookScreen> createState() => _AddBookScreenState();
}

class _AddBookScreenState extends State<AddBookScreen> {
  String? _selectedCondition;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Add Book")),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              GestureDetector(
                onTap: () {
                  log("Add image");
                },
                child: Container(
                  height: 200,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.grey,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(Icons.add, size: 50),
                ),
              ),
              SizedBox(height: 10),
              CustomTextField(
                prefixIcon: Icon(Icons.title),
                hintText: "Title",
                labelText: "Title",
                controller: TextEditingController(),
              ),
              SizedBox(height: 10),
              CustomTextField(
                prefixIcon: Icon(Icons.person),
                hintText: "Author",
                labelText: "Author",
                controller: TextEditingController(),
              ),
              SizedBox(height: 10),
              DropdownButtonFormField<String>(
                value: _selectedCondition,
                decoration: InputDecoration(
                  labelText: "Condition Level",
                  prefixIcon: Icon(Icons.book),
                  labelStyle: TextStyle(color: Colors.black),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15.0),
                  ),
                ),
                items: ['A', 'B', 'C', 'D'].map((String value) {
                  return DropdownMenuItem<String>(
                    value: value,
                    child: Text(value),
                  );
                }).toList(),
                onChanged: (newValue) {
                  setState(() {
                    _selectedCondition = newValue;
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
                controller: TextEditingController(),
              ),
              SizedBox(height: 10),
              TextFormField(decoration: InputDecoration(labelText: "Status")),
            ],
          ),
        ),
      ),
    );
  }
}
