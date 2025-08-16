import 'package:construction_admin/screens/Purchase/data/GetPurchaseListData.dart';
import 'package:construction_admin/widget/appbar_design.dart';
import 'package:flutter/material.dart';

class ViewPurchase extends StatefulWidget {
  final List<GetPurchaseItems> purchaseItem;
  const ViewPurchase({super.key, required this.purchaseItem});

  @override
  State<ViewPurchase> createState() => _ViewPurchaseState();
}

class _ViewPurchaseState extends State<ViewPurchase> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const AppBarDesign(text: 'View Purchase'),
      body: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Column(
          children: [
            DataTable(
              decoration: BoxDecoration(
                border: Border.all(color: const Color(0XFF16085c)),
              ),
              headingRowColor: MaterialStateColor.resolveWith(
                      (states) => const Color(0XFF16085c)),
              columns: [
                buildDataColumn('Item'),
                buildDataColumn('Quantity'),
                buildDataColumn('Unit'),
                buildDataColumn('Price'),
              ],
              rows: List<DataRow>.generate(
                widget.purchaseItem.length,
                    (index) {
                  final item = widget.purchaseItem[index];
                  return DataRow(
                    cells: [
                      DataCell(Text('${item.itemName}')),
                      DataCell(Text('${item.qty}')),
                      DataCell(Text('${item.unit}')),
                      DataCell(Text('${item.price}')),
                    ],
                  );
                },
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
