

import 'dart:convert';

import 'package:construction_admin/const.dart';
import 'package:construction_admin/routes/routes.dart';
import 'package:construction_admin/screens/Purchase/data/GetPurchaseListData.dart';
import 'package:construction_admin/screens/Purchase/data/GetStatusListData.dart';
import 'package:construction_admin/screens/Purchase/ui/purchase_and_stock_page.dart';
import 'package:construction_admin/screens/Purchase/ui/purchase_list/purchase_page.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;
class PurchaseListApi{

  Future<GetPurchaseListData?> fetchPurchaseList(String id) async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String token = prefs.getString('authToken') ?? "";
      debugPrint('id : $id');
      final response = await http.get(
          Uri.parse('$baseUrl/purchase-list/0/?project=$id'),
          headers: {'Authorization': 'Token $token'});

      if (response.statusCode == 200) {
        return GetPurchaseListData.fromJson(jsonDecode(response.body));
      } else {
        throw Exception('Failed to load project list');
      }
    } catch (error) {
      debugPrint('Error fetching project list: $error');
      return null;
    }
  }


  Future<List<GetStatusListData>?> fetchStatusList() async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String token = prefs.getString('authToken') ?? "";
      final response = await http.get(
        Uri.parse('$baseUrl/process-status'),
        headers: {'Authorization': 'Token $token'},
      );

      if (response.statusCode == 200) {
        List<dynamic> jsonList = jsonDecode(response.body);
        List<GetStatusListData> statusList = jsonList
            .map((json) => GetStatusListData.fromJson(json))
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


  void postPurchaseStatus(String id,status,BuildContext context) async{

    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String token = prefs.getString('authToken') ?? "";
      final response = await http.post(
        Uri.parse('$baseUrl/purchase-status-change/$id/'),
        headers: {'Authorization': 'Token $token'},
        body: {
          'status': status,
        }
      );
      debugPrint('Response status code: ${response.statusCode}');
      debugPrint('Response body: ${response.body}');
      if(response.statusCode== 200){
        debugPrint('ghjk');
        Navigator.pop(context);
      }
    }
    catch (error) {
      debugPrint('Error fetching project list: $error');

    }
    return ;
  }

}