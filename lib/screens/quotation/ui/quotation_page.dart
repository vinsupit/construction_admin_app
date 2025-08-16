import 'dart:convert';
import 'package:construction_admin/const.dart';
import 'package:construction_admin/screens/quotation/ui/quotation_card_design.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class QuotationPage extends StatefulWidget {
  const QuotationPage({Key? key}) : super(key: key);

  @override
  State<QuotationPage> createState() => _QuotationPageState();
}

class _QuotationPageState extends State<QuotationPage> {
  List<Map<String, dynamic>> quotations = [];

  @override
  void initState() {
    super.initState();
    fetchQuotations();
  }

  Future<void> fetchQuotations() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String token = prefs.getString('authToken') ?? "";
    final response = await http.get(
      Uri.parse('$baseUrl/quatation-list/0/'),
      headers: {
        'Authorization': 'Token $token',
      },
    );
    debugPrint('Response status code: ${response.statusCode}');
    debugPrint('Response body: ${response.body}');
    if (response.statusCode == 200) {
      final Map<String, dynamic> responseData = json.decode(response.body);
      List<dynamic>? fetchedQuotations = responseData['results'] as List<dynamic>?;
      setState(() {
        quotations = fetchedQuotations?.map((e) => e as Map<String, dynamic>).toList() ?? [];
      });
    } else {
      debugPrint('Failed to load quotations with status code: ${response.statusCode}');
      setState(() {
        quotations = [];
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:   Column(
        children: [
          const SizedBox(
            height:20
          ),
          Expanded(
            child: ListView.builder(
              itemCount: quotations.length,
              itemBuilder: (BuildContext context,  index) {
                final quotation = quotations[index];
                return  Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 30,vertical: 10),
                  child: QuotationContainerDesign(quotation: quotation),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
