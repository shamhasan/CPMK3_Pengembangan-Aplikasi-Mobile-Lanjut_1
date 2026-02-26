import 'package:flutter/material.dart';
import 'package:used_book_marketplace_app/const/app_constant.dart';

class BuildPaymentMethod extends StatelessWidget {
  const BuildPaymentMethod({super.key, required this.onChanged});

  final Function(PaymentMethod) onChanged;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Payment Method", style: TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          DropdownButtonFormField(
            initialValue: PaymentMethod.qris,
            decoration: InputDecoration(
              labelText: 'Select Payment Method',
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(15.0),
                borderSide: BorderSide(width: 5),
              ),
            ),
            items: PaymentMethod.values
                .map(
                  (e) => DropdownMenuItem(
                    value: e,
                    child: Text(PaymentMethodHelper.getName(e)),
                  ),
                )
                .toList(),
            onChanged: (value) {
              onChanged(value!);
            },
          ),
        ],
      ),
    );
  }
}
