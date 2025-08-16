import 'package:construction_admin/screens/project/ui/category/allproject_page.dart';
import 'package:construction_admin/screens/project/ui/category/completed_project_page.dart';
import 'package:construction_admin/screens/project/ui/category/ongoing_project_page.dart';
import 'package:flutter/material.dart';

class ProjectPage extends StatefulWidget {
  final String projectCount;
  final String ongoingProjectCount;
  final String completedProjectCount;
  const ProjectPage({super.key, required this.projectCount, required this.ongoingProjectCount, required this.completedProjectCount});

  @override
  State<ProjectPage> createState() => _ProjectPageState();
}

class _ProjectPageState extends State<ProjectPage> with SingleTickerProviderStateMixin {
  TabController? _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Container(
                height: 45,
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(16.0),
                ),
                child: TabBar(
                  controller: _tabController,
                  indicator: BoxDecoration(
                    borderRadius: BorderRadius.circular(16.0),
                    color: const Color.fromARGB(255, 18, 19, 83),
                  ),
                  indicatorSize: TabBarIndicatorSize.tab,
                  //labelColor: Colors.white,
                  labelStyle: const TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 12,
                    fontWeight: FontWeight.normal,
                    color: Colors.white,
                  ),
                  dividerColor: Colors.white,
                  //indicatorSize: TabBarIndicatorSize.tab,
                  unselectedLabelColor: Colors.grey.shade900,
                  tabs:  [
                    Tab(text: 'All Project (${widget.projectCount})'),
                    Tab(text: 'Ongoing(${widget.ongoingProjectCount})'),
                    Tab(text: 'Completed(${widget.completedProjectCount})'),
                  ],
                ),
              ),
            ),
            const SizedBox(
              height: 20,
            ),
            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: const [
                  AllProjectPage(),
                  OngoingProjectPage(),
                  CompletedProjectPage(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
