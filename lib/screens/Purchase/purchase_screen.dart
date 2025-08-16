
import 'package:construction_admin/screens/Purchase/dropdown.dart';
import 'package:construction_admin/screens/Purchase/purchase_container.dart';
import 'package:construction_admin/widget/appbar_design.dart';
import 'package:construction_admin/widget/material_button_design.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class PurchaseScreen extends StatefulWidget {
  const PurchaseScreen({Key? key}) : super(key: key);

  @override
  State<PurchaseScreen> createState() => _PurchaseScreenState();
}

class _PurchaseScreenState extends State<PurchaseScreen> {
  DateTime? _selectedFromDate;
  DateTime? _selectedToDate;
  DateTime startDate = DateTime(2024, 1, 1); // start date
  DateTime endDate = DateTime(2025, 1, 1); // end date
  String _selectedDate = 'DD/MM/YYYY';
  String _selectedEndDate = 'DD/MM/YYYY';
  DateTime currentDate = DateTime.now();
  DateFormat dateFormat = DateFormat('dd/MM/yyyy');

  bool _showDetails = false;
  String _selectedDetailsDate = '';
  String _selectedDetailsName = '';
  String _selectedDetailsInvoiceNo = '';
  String _selectedDetailsItem = '';
  int _selectedDetailsQuantity = 0;
  String _selectedDetailsUnit = '';
  double _selectedDetailsPrice = 0.0;
  double _selectedDetailsAmount = 0.0;

  void _selectDetails({
    required String date,
    required String name,
    required String invoiceNo,
    required String item,
    required int quantity,
    required String unit,
    required double price,
    required double amount,
  }) {
    setState(() {
      _showDetails = true;
      _selectedDetailsDate = date;
      _selectedDetailsName = name;
      _selectedDetailsInvoiceNo = invoiceNo;
      _selectedDetailsItem = item;
      _selectedDetailsQuantity = quantity;
      _selectedDetailsUnit = unit;
      _selectedDetailsPrice = price;
      _selectedDetailsAmount = amount;
    });
  }

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: currentDate,
      firstDate: DateTime(currentDate.year),
      lastDate: DateTime(currentDate.year + 20),
    );
    if (pickedDate != null) {
      setState(() {
        startDate = pickedDate;
        _selectedDate = DateFormat('dd/MM/yyyy').format(startDate);
      });
    }
  }

  Future<void> _selectEndDate(BuildContext context) async {
    final DateTime? pickedEndDate = await showDatePicker(
      context: context,
      initialDate: currentDate,
      firstDate: DateTime(currentDate.year),
      lastDate: DateTime(currentDate.year + 20),
    );

    if (pickedEndDate != null) {
      setState(() {
        endDate = pickedEndDate;
        _selectedEndDate = DateFormat('dd/MM/yyyy').format(endDate);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const AppBarDesign(
        text: 'Purchase Screen',),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                BuildTypeDropdown(),
              ],
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                MaterialButtonDesign(
                    height: 50,
                    width: 200,
                    text: 'From Date: \n$_selectedDate',
                    onTap: () async{
                      _selectDate(context);
                    }),
                MaterialButtonDesign(
                    height: 50,
                    width: 200,
                    text: 'To Date: \n$_selectedEndDate',
                    onTap: ()async {
                      _selectEndDate(context);
                    }),
              ],
            ),
            const SizedBox(height: 10),
            OptionContainer(
              date: '01/06/2024',
              invoiceNo: 'ABCD0123',
              vendorname: 'Raj',
              purchaseamount: 100,
              paidamount: 150,
              pendingamount: 250,
              item: 'Cement',
              quantity: 10,
              unit: 'Ton',
              price: 100.0,
              amount: 1000.0,
              status: 'Delivered',
              onDetailsSelected: _selectDetails,
            ),
            OptionContainer(
              date: '02/06/2024',
              invoiceNo: 'ABCD0145',
              vendorname: 'Diya',
              purchaseamount: 150,
              paidamount: 775,
              pendingamount: 405,
              item: 'Steel',
              quantity: 20,
              unit: 'Ton',
              price: 50.0,
              amount: 1000.0,
              status: 'Pending',
              onDetailsSelected: _selectDetails,
            ),
            OptionContainer(
              date: '03/06/2024',
              invoiceNo: 'ABCD0167',
              vendorname: 'Deva',
              purchaseamount: 200,
              paidamount: 200,
              pendingamount: 1600,
              item: 'Bricks',
              quantity: 500,
              unit: 'Ton',
              price: 2.0,
              amount: 1000.0,
              status: 'Pending',
              onDetailsSelected: _selectDetails,
            ),
            OptionContainer(
              date: '04/06/2024',
              invoiceNo: 'ABCD0183',
              vendorname: 'Yuva',
              purchaseamount: 260,
              paidamount: 120,
              pendingamount: 155,
              item: 'Sand',
              quantity: 3,
              unit: 'tons',
              price: 333.33,
              amount: 1000.0,
              status: '---',
              onDetailsSelected: _selectDetails,
            ),
          ],
        ),
      ),
    );
  }
}


