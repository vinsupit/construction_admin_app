import 'package:construction_admin/const.dart';
import 'package:construction_admin/screens/home/data/getDashboardData.dart';
import 'package:construction_admin/widget/slider.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

class HomePage extends StatefulWidget {
  final Function(String, String, String) onProjectCountUpdate;
  const HomePage({super.key, required this.onProjectCountUpdate});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<Map<String, String>> projectData = [];
  bool _isLoading = true;

  final Map<String, IconData> iconMap = {
    'list': FontAwesomeIcons.list,
    'sync': FontAwesomeIcons.sync,
    'check': FontAwesomeIcons.check,
    'boxes': FontAwesomeIcons.boxes,
    'people-arrows': FontAwesomeIcons.peopleArrows,
    'building': FontAwesomeIcons.building,
    'money-bill': FontAwesomeIcons.moneyBill,
  };

  @override
  void initState() {
    super.initState();
    _fetchDashboardData();
  }

  Future<void> _fetchDashboardData() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String token = prefs.getString('authToken') ?? "";
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/dashboard-count/'),
        headers: {
          'Authorization': "Token $token",
        },
      );
      debugPrint('Response status code: ${response.statusCode}');
      debugPrint('Response body: ${response.body}');
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final dashboardData = GetDashboardData.fromJson(data);
        setState(() {
          widget.onProjectCountUpdate(
            dashboardData.projectCount.toString(),
            dashboardData.projectOngoingCount.toString(),
            dashboardData.projectCompletedCount.toString(),
          );
          projectData = [
            {
              'title': 'TOTAL',
              'count': dashboardData.projectCount.toString(),
              'subtitle': 'PROJECTS',
              'icon': 'list'
            },
            {
              'title': 'ONGOING',
              'count': dashboardData.projectOngoingCount.toString(),
              'subtitle': 'PROJECTS',
              'icon': 'sync'
            },
            {
              'title': 'COMPLETED',
              'count': dashboardData.projectCompletedCount.toString(),
              'subtitle': 'PROJECTS',
              'icon': 'check'
            },
            {
              'title': 'MATERIAL',
              'count': dashboardData.materialRequestCount.toString(),
              'subtitle': 'REQUESTS',
              'icon': 'boxes'
            },
            {
              'title': 'SUB',
              'count': dashboardData.subLabourCount.toString(),
              'subtitle': 'LABOUR',
              'icon': 'people-arrows'
            },
            {
              'title': 'COMPANY',
              'count': dashboardData.companyLabourCount.toString(),
              'subtitle': 'LABOUR',
              'icon': 'building'
            },
          ];
          _isLoading =false;
        }
        );


      } else {
        setState(() {
          _isLoading =false;
        });
        throw Exception('Failed to load dashboard data');
      }
    } catch (e) {
      debugPrint('Error: $e');
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Failed to load dashboard data: $e'),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 20),
          child: Column(
            children: [
              const SizedBox(
                height: 20,
              ),
              const SliderDesign(),
              const SizedBox(
                height: 50,
              ),
              _isLoading ?
              const Center(
                child: CircularProgressIndicator(),
              ) : Expanded(
                child: GridView.builder(
                  padding: const EdgeInsets.all(10),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    crossAxisSpacing: 10,
                    mainAxisSpacing: 10,
                    childAspectRatio: 1,
                  ),
                  itemCount: projectData.length,
                  itemBuilder: (context, index) {
                    return GestureDetector(
                      onTap: () {},
                      child: Container(
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [Color(0XFF16085c), Color(0XFF16085c)],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          borderRadius: BorderRadius.circular(15),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.grey.withOpacity(0.5),
                              spreadRadius: 2,
                              blurRadius: 7,
                              offset: const Offset(0, 3),
                            ),
                          ],
                        ),
                        child: Card(
                          color: Colors.transparent,
                          elevation: 0.0,
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(15)),
                          child: Padding(
                            padding: const EdgeInsets.all(10.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Icon(
                                  iconMap[projectData[index]['icon']]!,
                                  size: 18,
                                  color: Colors.white,
                                ),
                                const SizedBox(height: 10),
                                Text(
                                  projectData[index]['title']!,
                                  style: const TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white),
                                ),
                                Text(
                                  projectData[index]['subtitle']!,
                                  style: const TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w400,
                                      color: Colors.white70),
                                ),
                                const Spacer(),
                                Text(
                                  projectData[index]['count']!,
                                  style: const TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
