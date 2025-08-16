import 'package:construction_admin/screens/Purchase/invoice_details.dart';
import 'package:flutter/material.dart';

class OptionContainer extends StatelessWidget {
  final String date;
  final String invoiceNo;
  final String vendorname;
  final int purchaseamount;
  final int paidamount;
  final int pendingamount;
  final String item;
  final int quantity;
  final String unit;
  final double price;
  final double amount;
  final String status;
  final void Function({
  required String date,
  required String name,
  required String invoiceNo,
  required String item,
  required int quantity,
  required String unit,
  required double price,
  required double amount,
  }) onDetailsSelected;

  const OptionContainer({
    Key? key,
    required this.date,
    required this.invoiceNo,
    required this.vendorname,
    required this.purchaseamount,
    required this.paidamount,
    required this.pendingamount,
    required this.item,
    required this.quantity,
    required this.unit,
    required this.price,
    required this.amount,
    required this.onDetailsSelected,
    required this.status,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 10),
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
      ),
      child: Container(
        width: 360,
        height: 220,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(30),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: Row(
          children: [
            const SizedBox(width: 10),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 10),
                Text(
                  'Date:$date',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w400,
                    color: Colors.black,
                    fontFamily: "Poppins",
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'InvoiceNo:$invoiceNo',
                  maxLines: 2,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w400,
                    color: Colors.black,
                    fontFamily: "Poppins",
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'VendorName:$vendorname',
                  maxLines: 2,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w400,
                    color: Colors.black,
                    fontFamily: "Poppins",
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Purchase Amount: $purchaseamount',
                  maxLines: 2,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w400,
                    color: Colors.black,
                    fontFamily: "Poppins",
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Paid Amount: $paidamount',
                  maxLines: 2,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w400,
                    color: Colors.black,
                    fontFamily: "Poppins",
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Pending Amount: $pendingamount',
                  maxLines: 2,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w400,
                    color: Colors.black,
                    fontFamily: "Poppins",
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Status: $status',
                  maxLines: 2,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w400,
                    color: status.toLowerCase() == 'pending' ? Colors.green :
                    status.toLowerCase() == 'delivered' ? Colors.red : Colors.black,
                    fontFamily: "Poppins",
                  ),
                ),
              ],
            ),
            const Expanded(child: SizedBox()),
            IconButton(
              onPressed: () {
                onDetailsSelected(
                  date: date,
                  name: vendorname,
                  invoiceNo: invoiceNo,
                  item: item,
                  quantity: quantity,
                  unit: unit,
                  price: price,
                  amount: amount,
                );
                showDialog(
                  context: context,
                  builder: (BuildContext context) {
                    return InvoiceDetailsDialog(
                      date: date,
                      name: vendorname,
                      invoiceNo: invoiceNo,
                      purchaseamount: purchaseamount,
                      paidamount: paidamount,
                      pendingamount: pendingamount,
                      item: item,
                      quantity: quantity,
                      unit: unit,
                      price: price,
                      amount: amount,
                    );
                  },
                );
              },
              icon: const Icon(Icons.visibility_outlined),
            ),
          ],
        ),
      ),
    );
  }
}
