import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:used_book_marketplace_app/screens/buyer/checkout_screen/components/build_summary_row.dart';

class BuildSummaryCard extends StatelessWidget {
  const BuildSummaryCard({
    super.key,
    required this.bookPrice,
    required this.discountPercent,
    required this.discountNominal,
    required this.adminFee,
    required this.totalPrice,
  });

  final double bookPrice;
  final double discountPercent;
  final double discountNominal;
  final double adminFee;
  final double totalPrice;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Ringkasan Pembayaran",
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        const Divider(height: 24),

        // Subtotal
        BuildSummaryRow(
          title: "Harga Buku",
          value: "Rp ${bookPrice.toInt()}",
          isDiscount: false,
        ),
        const SizedBox(height: 8),

        // Diskon (Hanya muncul kalau ada)
        if (discountPercent > 0) ...[
          BuildSummaryRow(
            title: "Diskon ($discountPercent%)",
            value: "-Rp ${discountNominal.toInt()}",
            isDiscount: true,
          ),
          const SizedBox(height: 8),
        ],

        BuildSummaryRow(
          title: "Biaya Layanan",
          value: "Rp ${adminFee.toInt()}",
          isDiscount: false,
        ),

        const Divider(height: 24),

        // Total Akhir
        BuildSummaryRow(
          title: "Total Tagihan",
          value: "Rp ${totalPrice.toInt()}",
          isDiscount: false,
        ),
        Text(
          "Rp ${totalPrice.toInt()}",
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.blue,
          ),
        ),
      ],
    );
  }
}
