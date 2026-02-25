import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:used_book_marketplace_app/controllers/notification_controller.dart';

class NotificationScreen extends StatelessWidget {
  final NotificationController notificationController = Get.put(
    NotificationController(),
  );
  NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Notifikasi'), centerTitle: true),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Obx(
              () => ListView.builder(
                itemCount: notificationController.notifications.length,
                shrinkWrap: true,
                itemBuilder: (context, index) {
                  return Card(
                    child: ListTile(
                      title: Text(
                        notificationController.notifications[index].title,
                      ),
                      subtitle: Text(
                        notificationController.notifications[index].body,
                      ),
                      trailing: IconButton(
                        icon: const Icon(Icons.delete),
                        onPressed: () {
                          notificationController.deleteNotification(
                            notificationController.notifications[index].id,
                          );
                        },
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
