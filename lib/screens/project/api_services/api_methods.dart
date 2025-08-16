// lib/services/project_service.dart
import 'dart:convert';
import 'package:construction_admin/const.dart';
import 'package:construction_admin/screens/project/data/GetAllProjectList.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;


class ProjectService {
  Future<GetProjectList?> fetchProjectList() async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String token = prefs.getString('authToken') ?? "";
      final response = await http.get(
          Uri.parse('$baseUrl/project-list/'),
          headers: {'Authorization': 'Token $token'});

      if (response.statusCode == 200) {
        return GetProjectList.fromJson(jsonDecode(response.body));
      } else {
        throw Exception('Failed to load project list');
      }
    } catch (error) {
      debugPrint('Error fetching project list: $error');
      return null;
    }
  }
}
