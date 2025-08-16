import 'dart:convert';
import 'dart:io';
import 'package:construction_admin/const.dart';
import 'package:construction_admin/screens/Accounts/data/GetEmployeeData.dart';
import 'package:construction_admin/screens/Accounts/data/GetPaymentData.dart';
import 'package:construction_admin/screens/Accounts/data/GetSiteLocationData.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
class AddPettyCashServices {

  void postPettyCash(String date, String particular, String amount, String siteLocation, String employee,
      String paymentMethod, File? attachment, BuildContext context) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String token = prefs.getString('authToken') ?? "";

    try {
      var request = http.MultipartRequest('POST', Uri.parse('$baseUrl/add_pettycash/'));
      request.headers['Authorization'] = 'Token $token';
      request.fields['date'] = date;
      request.fields['particular'] = particular;
      request.fields['amount'] = amount;
      request.fields['site_location'] = siteLocation;
      request.fields['employee'] = employee;
      request.fields['payment_method'] = paymentMethod;

      request.files.add(await http.MultipartFile.fromPath('attachment', attachment!.path));
      var response = await request.send();
      var responseString = await response.stream.bytesToString();
      var responseBody = json.decode(responseString);

      debugPrint('Response status code: ${response.statusCode}');
      debugPrint('Response body: $responseBody');

      if (response.statusCode == 201) {
        debugPrint('Petty Cash Api Success');
        Navigator.pop(context);
        showDialog(
          context: context,
          builder: (BuildContext context) {
            return AlertDialog(
              title: const Text(
                'Petty Cash Api Success',
                style: TextStyle(
                    fontSize: 20.0,
                    fontWeight: FontWeight.w600,
                    fontFamily: 'Montserrat'),
              ),
              actions: <Widget>[
                TextButton(
                  onPressed: () {
                    Navigator.of(context).pop();
                  },
                  child: const Text(
                    'OK',
                    style: TextStyle(
                        fontSize: 20.0,
                        color: Color(0XFF16085c),
                        fontWeight: FontWeight.w700,
                        fontFamily: 'Montserrat'),
                  ),
                ),
              ],
            );
          },
        );
      } else if (response.statusCode == 500) {
        ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Enter Your Correct Details')));
      } else {
        debugPrint('Response body: $responseBody');
        debugPrint('Response status code: ${response.statusCode}');
        debugPrint('Petty Cash Failed');
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(responseBody.toString())));
      }
    } catch (e, stack) {
      debugPrint(e.toString());
      debugPrint(stack.toString());
    }
  }



  Future<List<GetSiteLocationData>?> fetchSiteLocationList() async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String token = prefs.getString('authToken') ?? "";
      final response = await http.get(
        Uri.parse('$baseUrl/site_location_filter/'),
        headers: {'Authorization': 'Token $token'},
      );

      if (response.statusCode == 200) {
        List<dynamic> jsonList = jsonDecode(response.body);
        List<GetSiteLocationData> statusList = jsonList
            .map((json) => GetSiteLocationData.fromJson(json))
            .toList();
        return statusList;
      } else {
        throw Exception('Failed to load project list');
      }
    } catch (error) {
      debugPrint('Error fetching project list: $error');
      return null;
    }
  }
  Future<List<GetEmployeeData>?> fetchEmployeeList() async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String token = prefs.getString('authToken') ?? "";
      final response = await http.get(
        Uri.parse('$baseUrl/employees/'),
        headers: {'Authorization': 'Token $token'},
      );

      if (response.statusCode == 200) {
        List<dynamic> jsonList = jsonDecode(response.body);
        List<GetEmployeeData> statusList = jsonList
            .map((json) => GetEmployeeData.fromJson(json))
            .toList();
        return statusList;
      } else {
        throw Exception('Failed to load project list');
      }
    } catch (error) {
      debugPrint('Error fetching project list: $error');
      return null;
    }
  }
  Future<List<GetPaymentData>?> fetchPaymentList() async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String token = prefs.getString('authToken') ?? "";
      final response = await http.get(
        Uri.parse('$baseUrl/payment-methods/'),
        headers: {'Authorization': 'Token $token'},
      );

      if (response.statusCode == 200) {
        List<dynamic> jsonList = jsonDecode(response.body);
        List<GetPaymentData> statusList = jsonList
            .map((json) => GetPaymentData.fromJson(json))
            .toList();
        return statusList;
      } else {
        throw Exception('Failed to load project list');
      }
    } catch (error) {
      debugPrint('Error fetching project list: $error');
      return null;
    }
  }

}