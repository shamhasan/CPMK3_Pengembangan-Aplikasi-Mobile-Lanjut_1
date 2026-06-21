import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:used_book_marketplace_app/controllers/book_controller.dart';

class ImagePickContainer extends StatelessWidget {
  const ImagePickContainer({super.key, required BookController bookController})
    : _bookController = bookController;

  final BookController _bookController;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 200,
      width: double.infinity,
      decoration: BoxDecoration(
        border: Border.all(color: Colors.blue, width: 2),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Obx(
        () => _bookController.images.isNotEmpty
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
                    child: Obx(() => Image.file(_bookController.images[index])),
                  );
                },
              )
            : Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.add, size: 50),
                  Text("Add Images (min 4 photos)"),
                ],
              ),
      ),
    );
  }
}
