
import 'package:flutter/material.dart';

class InvoiceDetailsDialog extends StatelessWidget {
  final String date;
  final String name;
  final String invoiceNo;
  final int purchaseamount;
  final int paidamount;
  final int pendingamount;
  final String item;
  final int quantity;
  final String unit;
  final double price;
  final double amount;

  const InvoiceDetailsDialog({
    Key? key,
    required this.date,
    required this.name,
    required this.invoiceNo,
    required this.purchaseamount,
    required this.paidamount,
    required this.pendingamount,
    required this.item,
    required this.quantity,
    required this.unit,
    required this.price,
    required this.amount,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Invoice Details'),
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text('Item: $item'),
          const SizedBox(height: 8),
          Text('Quantity: $quantity'),
          const SizedBox(height: 8),
          Text('Unit: $unit'),
          const SizedBox(height: 8),
          Text('Price: $price'),
          const SizedBox(height: 8),
          Text('Amount: $amount'),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () {
            Navigator.of(context).pop();
          },
          child: const Text('Close'),
        ),
      ],
    );
  }
}