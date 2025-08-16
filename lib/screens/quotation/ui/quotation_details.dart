import 'package:construction_admin/widget/appbar_design.dart';
import 'package:flutter/material.dart';

class QuotationDetails extends StatelessWidget {
  final Map<String, dynamic> quotation;
  final int? qid;

  const QuotationDetails({Key? key, required this.quotation, this.qid})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    final List<dynamic> items = quotation['get_quotation_items'] ?? [];
    return Scaffold(
      appBar: const AppBarDesign(
        text: 'Quotation Details',
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child:
              DataTable(
                decoration: BoxDecoration(
                  border: Border.all(color: const Color(0XFF16085c)),
                ),
                headingRowColor: MaterialStateColor.resolveWith(
                        (states) => const Color(0XFF16085c)),
                columns: [
                  buildDataColumn('S.No'),
                  buildDataColumn('Item Name'),
                  buildDataColumn('Quantity'),
                  buildDataColumn('Unit'),
                ],
                rows: List<DataRow>.generate(
                  items.length,
                      (index) {
                    final item = items[index];
                    return DataRow(
                      cells: [
                        DataCell(Text((index + 1).toString())),
                        DataCell(Text(item['item_name'] ?? 'No name')),
                        DataCell(Text(item['qty'])),
                        DataCell(Text(item['unit_name'])),
                      ],
                    );
                  },
                ),
              ),
            ),
          ],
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
}
