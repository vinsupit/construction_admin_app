import 'dart:convert';
import 'package:construction_admin/const.dart';
import 'package:construction_admin/screens/Site%20Stocks/data/GetSiteStocksData.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;

class SiteStockService {
  Future<List<GetSiteStocksData>?> fetchPurchases(String projectId) async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String token = prefs.getString('authToken') ?? "";
      final response = await http.get(
        Uri.parse('${baseUrl}/transfer/$projectId/'),
        headers: {
          'Authorization': "Token $token",
        },
      );
      debugPrint('Response status code: ${response.statusCode}');
      debugPrint('Response body: ${response.body}');
      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body);
        return data.map((json) => GetSiteStocksData.fromJson(json)).toList();
      } else {
        print('Failed to fetch Site Stocks');
        return null;
      }
    } catch (error) {
      print('Error fetching site stocks: $error');
      return null;
    }
  }
}
