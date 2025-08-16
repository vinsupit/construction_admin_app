import 'dart:convert';
import 'package:construction_admin/const.dart';
import 'package:construction_admin/routes/routes.dart';
import 'package:construction_admin/screens/payment/data/GetPaymentDetailsData.dart';
import 'package:construction_admin/widget/appbar_design.dart';
import 'package:construction_admin/widget/material_button_design.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class PaymentPage extends StatefulWidget {
  final String projectId;
  const PaymentPage({Key? key, required this.projectId}) : super(key: key);

  @override
  State<PaymentPage> createState() => _PaymentPageState();
}

class _PaymentPageState extends State<PaymentPage> {
  List<GetPaymentDetailsData> pettyCashData = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    fetchPaymentDetailsData();
  }

  Future<void> fetchPaymentDetailsData() async {
    setState(() {
      isLoading = true;
    });
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String token = prefs.getString('authToken') ?? "";
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/clientcashpay/${widget.projectId}/'),
        headers: {
          'Authorization': 'Token $token',
        },
      );
      debugPrint('Response status code: ${response.statusCode}');
      if (response.statusCode == 200) {
        debugPrint('Petty Cash Api Success');
        final List<dynamic> responseData = json.decode(response.body);
        setState(() {
          pettyCashData = responseData
              .map((json) => GetPaymentDetailsData.fromJson(json))
              .toList();
          isLoading = false;
        });
      } else {
        throw Exception('Failed to load petty cash data');
      }
    } catch (error) {
      setState(() {
        isLoading = false;
      });
      const Center(child: Text('Failed'));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const AppBarDesign(
        text: 'Payment Details',
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : RefreshIndicator(
        onRefresh:fetchPaymentDetailsData ,
        child: Column(
          children: [
            const SizedBox(height: 20),
            SizedBox(
              height: 50,
              width:150,
              child: MaterialButtonDesign(
                  height: 50,
                  width: 80,
                  text: 'Add',
                  prefixIcon: Icons.add,
                  onTap: () {
                    Navigator.pushReplacementNamed(context, ConstructionAdminRoutes.addPaymentRoute,arguments: {'projectId':widget.projectId});
                  }),
            ),
            const SizedBox(height: 10),
            Expanded(
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                      vertical: 10, horizontal: 5),
                  child: SingleChildScrollView(
                    child: DataTable(
                      decoration: BoxDecoration(
                        border: Border.all(color: const Color(0XFF16085c)),
                      ),
                      headingRowColor: MaterialStateColor.resolveWith(
                            (states) => const Color(0XFF16085c),
                      ),
                      columns: <DataColumn>[
                        buildDataColumn('Date'),
                        buildDataColumn('Receipt Number'),
                        buildDataColumn('Payment Method'),
                        buildDataColumn(' PaymentAmount'),
                        buildDataColumn('Receipt'),
                      ],
                      rows: List<DataRow>.generate(
                        pettyCashData.length,
                            (index) => buildDataRow(pettyCashData[index], index),
                      ),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20,)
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
          fontWeight: FontWeight.w700,
          color: Colors.white,
        ),
      ),
    );
  }

  DataRow buildDataRow(GetPaymentDetailsData data, int index) {
    return DataRow(
      cells: <DataCell>[
        DataCell(Text(data.date ?? '--')),
        DataCell(Text(data.receiptNumber ?? '--')),
        DataCell(Text(_getPaymentMethodText(data.paymentMethod?.toInt()))),
        DataCell(
            Text(data.paymentAmount ?? '--')),
        DataCell(Text(_getFileName(data.img))),
      ],
    );
  }

  String _getPaymentMethodText(int? paymentMethod) {
    if (paymentMethod == 2) {
      return 'Offline';
    } else if (paymentMethod == 1) {
      return 'Online';
    } else {
      return '--';
    }
  }
  String _getFileName(String? filePath) {
    if (filePath == null || filePath.isEmpty) {
      return '--';
    }
    return filePath.split('/').last;
  }

  String formatAttachment(String? attachment) {
    if (attachment == null || attachment.isEmpty) return '--';
    String filename = attachment.split('/').last;
    String truncated =
    filename.length > 25 ? '${filename.substring(0, 10)}...' : filename;
    return truncated;
  }
}
