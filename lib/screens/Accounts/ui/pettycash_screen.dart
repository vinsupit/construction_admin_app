import 'dart:convert';
import 'package:construction_admin/const.dart';
import 'package:construction_admin/routes/routes.dart';
import 'package:construction_admin/screens/Accounts/data/GetPettyCashResponseData.dart';
import 'package:construction_admin/widget/material_button_design.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class PettyCash extends StatefulWidget {
  const PettyCash({Key? key}) : super(key: key);

  @override
  State<PettyCash> createState() => _PettyCashState();
}

class _PettyCashState extends State<PettyCash> {
  List<GetPettyCashResponseData> pettyCashData = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    fetchPettyCashData();
  }

  Future<void> fetchPettyCashData() async {
    setState(() {
      isLoading = true;
    });
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String token = prefs.getString('authToken') ?? "";
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/pettycash_list/'),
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
              .map((json) => GetPettyCashResponseData.fromJson(json))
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
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : RefreshIndicator(
           onRefresh:fetchPettyCashData ,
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
                          Navigator.pushNamed(context, ConstructionAdminRoutes.addPettyCashRoute);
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
                              buildDataColumn('S.No'),
                              buildDataColumn('Action'),
                              buildDataColumn('Date'),
                              buildDataColumn('Particular'),
                              buildDataColumn('Amount'),
                              buildDataColumn('Payment Method'),
                              buildDataColumn('Site Location'),
                              buildDataColumn('Employee'),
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

  DataRow buildDataRow(GetPettyCashResponseData data, int index) {
    return DataRow(
      cells: <DataCell>[
        DataCell(Text('${index + 1}')),
        DataCell(
          SizedBox(
            height: 40,
            child: IconButton(
              onPressed: () => _showDetailsAlertDialog(context, data),
              icon: const Icon(Icons.visibility_outlined),
            ),
          ),
        ),
        DataCell(Text(data.date ?? '--')),
        DataCell(Text(data.particular ?? '--')),
        DataCell(Text(data.amount ?? '--')),
        DataCell(
            Text(data.paymentMethod?.map((pm) => pm.name).join(', ') ?? '--')),
        DataCell(
            Text(data.siteLocation?.map((sl) => sl.name).join(', ') ?? '--')),
        DataCell(Text(data.employee?.map((e) => e.name).join(', ') ?? '--')),
        DataCell(Text(formatAttachment(data.attachment))),
      ],
    );
  }

  String formatAttachment(String? attachment) {
    if (attachment == null || attachment.isEmpty) return '--';
    String filename = attachment.split('/').last;
    String truncated =
        filename.length > 25 ? '${filename.substring(0, 10)}...' : filename;
    return truncated;
  }

  void _showDetailsAlertDialog(
      BuildContext context, GetPettyCashResponseData data) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Additional Details'),
          content:
          Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        RichText(
                          text: TextSpan(
                            style: DefaultTextStyle.of(context).style,
                            children: [
                              const TextSpan(text: 'Date           : ', style: TextStyle(fontWeight: FontWeight.bold)),
                              TextSpan(text: data.date ?? '---'),
                            ],
                          ),
                        ),
                        RichText(
                          text: TextSpan(
                            style: DefaultTextStyle.of(context).style,
                            children: [
                              const TextSpan(text: 'Particular     : ', style: TextStyle(fontWeight: FontWeight.bold)),
                              TextSpan(text: data.particular ?? '---'),
                            ],
                          ),
                        ),
                        RichText(
                          text: TextSpan(
                            style: DefaultTextStyle.of(context).style,
                            children: [
                              const TextSpan(text: 'Amount         : ', style: TextStyle(fontWeight: FontWeight.bold)),
                              TextSpan(text: data.amount ?? '---'),
                            ],
                          ),
                        ),
                        RichText(
                          text: TextSpan(
                            style: DefaultTextStyle.of(context).style,
                            children: [
                              const TextSpan(text: 'Site Location  : ', style: TextStyle(fontWeight: FontWeight.bold)),
                              TextSpan(text: data.siteLocation?.map((sl) => sl.name).join(', ') ?? '---'),
                            ],
                          ),
                        ),
                        RichText(
                          text: TextSpan(
                            style: DefaultTextStyle.of(context).style,
                            children: [
                              const TextSpan(text: 'Employee       : ', style: TextStyle(fontWeight: FontWeight.bold)),
                              TextSpan(text: data.employee?.map((e) => e.name).join(', ') ?? '---'),
                            ],
                          ),
                        ),
                        RichText(
                          text: TextSpan(
                            style: DefaultTextStyle.of(context).style,
                            children: [
                              const TextSpan(text: 'Payment Method : ', style: TextStyle(fontWeight: FontWeight.bold)),
                              TextSpan(text: data.paymentMethod?.map((pm) => pm.name).join(', ') ?? '---'),
                            ],
                          ),
                        ),
                        RichText(
                          text: TextSpan(
                            style: DefaultTextStyle.of(context).style,
                            children: [
                              const TextSpan(text: 'Receipt        : ', style: TextStyle(fontWeight: FontWeight.bold)),
                              TextSpan(text: formatAttachment(data.attachment)),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Close',style: TextStyle(
                color: Color(0XFF16085c),
                fontWeight: FontWeight.w700
              ),),
            ),
          ],
        );
      },
    );
  }
}
