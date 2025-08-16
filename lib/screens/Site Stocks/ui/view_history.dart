
import 'package:construction_admin/screens/Purchase/dropdown.dart';
import 'package:construction_admin/screens/Site%20Stocks/ui/data_table.dart';
import 'package:construction_admin/widget/appbar_design.dart';
import 'package:construction_admin/widget/material_button_design.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class ViewHistory extends StatefulWidget {
  const ViewHistory({super.key});

  @override
  State<ViewHistory> createState() => _ViewHistoryState();
}

class _ViewHistoryState extends State<ViewHistory> {
  DateTime? _selectedFromDate;
  DateTime? _selectedToDate;
  DateTime startDate = DateTime(2024, 1, 1); // start date
  DateTime endDate = DateTime(2025, 1, 1); // end date
  String _selectedDate = 'DD/MM/YYYY';
  String _selectedEndDate = 'DD/MM/YYYY';
  DateTime currentDate = DateTime.now();
  DateFormat dateFormat = DateFormat('dd/MM/yyyy');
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
      appBar: AppBarDesign(
        text:'Purchase History ',
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),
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
                      width: 180,
                      text: 'From Date: \n$_selectedDate',
                      onTap: () async{
                        _selectDate(context);
                      }),
                  MaterialButtonDesign(
                      height: 50,
                      width: 180,
                      text: 'To Date: \n$_selectedEndDate',
                      onTap: ()async {
                        _selectEndDate(context);
                      })
                ],
              ),
              ViewDetailsScreen()
            ],
          ),
        ),
      ),
    );
  }
}
