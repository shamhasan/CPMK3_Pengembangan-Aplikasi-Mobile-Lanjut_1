import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class OrderConfirmationScreen extends StatelessWidget {
  const OrderConfirmationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Konfirmasi Pesanan")),
      body: const Center(
        child: Column(
          children: [
            Icon(Icons.check_circle, size: 50, color: Colors.green),
            Text("Pesanan berhasil dibuat!"),
          ],
        ),
      ),
    );
  }
}
