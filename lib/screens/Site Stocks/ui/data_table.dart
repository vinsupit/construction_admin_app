import 'package:flutter/material.dart';

import 'package:flutter/material.dart';

class ViewDetailsScreen extends StatelessWidget {
  const ViewDetailsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    List<PurchaseHistoryData> purchaseHistoryData = [
      PurchaseHistoryData('01/06/2024', 'ABCD012', 'Raj', 'Cement', 350.0, 250.0, 140.0, 'Delivered', 'Project A', 'Ton'),
      PurchaseHistoryData('02/06/2024', 'ABCD024', 'Raja', 'Steel', 160.0, 600.0, 550.0, 'Pending', 'Project B', 'Cubic Meter'),
      PurchaseHistoryData('03/06/2024', 'ABCD067', 'Deva', 'Bricks', 170.0, 100.0, 700.0, 'Ordered', 'Project C', 'Piece'),
      PurchaseHistoryData('04/06/2024', 'ABCD086', 'Yuva', 'Sand', 490.0, 400.0, 400.0, 'Dispatched', 'Project D', 'Ton'),
      PurchaseHistoryData('05/06/2024', 'ABCD067', 'Raj', 'Cement', 600.0, 500.0, 400.0, 'Canceled', 'Project E', 'Cubic Meter'),
    ];

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 5),
        child: DataTable(
          decoration: BoxDecoration(
            border: Border.all(color: Color(0XFF16085c)),
          ),
          headingRowColor: MaterialStateColor.resolveWith((states) => Color(0XFF16085c)),
          columns: <DataColumn>[
            buildDataColumn('S.No'),
            buildDataColumn('Date'),
            buildDataColumn('Invoice No'),
            buildDataColumn('Vendor Name'),
            buildDataColumn('Purchase Amount'),
            buildDataColumn('Paid Amount'),
            buildDataColumn('Pending Amount'),
            buildDataColumn('Status'),
            buildDataColumn('Action')
          ],
          rows: purchaseHistoryData.asMap().entries.map((entry) {
            final index = entry.key + 1;
            final data = entry.value;
            Color statusColor = Colors.black;
            switch (data.status) {
              case 'Delivered':
                statusColor = Colors.red;
                break;
              case 'Pending':
                statusColor = Colors.orange;
                break;
              case 'Canceled':
                statusColor = Colors.black;
                break;
              case 'Dispatched':
                statusColor = Colors.blue;
                break;
              default:
                statusColor = Colors.black;
            }
            return DataRow(
              cells: <DataCell>[
                DataCell(Text('$index')),
                DataCell(Text(data.date)),
                DataCell(Text(data.invoiceNo)),
                DataCell(Text(data.vendorName)),
                DataCell(Text(data.purchaseAmount.toString())),
                DataCell(Text(data.paidAmount.toString())),
                DataCell(Text(data.pendingAmount.toString())),
                DataCell(
                  Text(
                    data.status,
                    style: TextStyle(
                      color: statusColor,
                    ),
                  ),
                ),
                DataCell(
                  SizedBox(
                    height: 40,
                    child: IconButton(
                      onPressed: () => _showDetailsAlertDialog(context, index, data),
                      icon: const Icon(Icons.visibility_outlined),
                    ),
                  ),
                ),
              ],
            );
          }).toList(),
        ),
      ),
    );
  }

  DataColumn buildDataColumn(String label) {
    return DataColumn(
      label: Text(
        label,
        style: const TextStyle(
          fontSize: 15,
          fontFamily: 'Poppins',
          fontWeight: FontWeight.w700,
          color: Colors.white,
        ),
      ),
    );
  }

  void _showDetailsAlertDialog(BuildContext context, int index, PurchaseHistoryData data) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Additional Details'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('S.no: $index'),
              Text('Item: ${data.itemName}'),
              Text('Quantity: ${data.unit}'),
              Text('Unit: ${data.unit}'),
              Text('Amount: ${data.purchaseAmount.toStringAsFixed(2)}'),
              Text('Purchase Date: ${data.date}'),
              Text('Paid Amount: ${data.paidAmount.toStringAsFixed(2)}'),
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
      },
    );
  }
}

class PurchaseHistoryData {
  final String date;
  final String invoiceNo;
  final String vendorName;
  final String itemName;
  final double purchaseAmount;
  final double paidAmount;
  final double pendingAmount;
  final String status;
  final String project;
  final String unit;

  PurchaseHistoryData(
      this.date,
      this.invoiceNo,
      this.vendorName,
      this.itemName,
      this.purchaseAmount,
      this.paidAmount,
      this.pendingAmount,
      this.status,
      this.project,
      this.unit,
      );
}

