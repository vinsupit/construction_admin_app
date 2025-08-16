import 'package:construction_admin/routes/routes.dart';
import 'package:construction_admin/screens/project/api_services/api_methods.dart';
import 'package:construction_admin/screens/project/data/GetAllProjectList.dart';
import 'package:flutter/material.dart';
import 'package:construction_admin/widget/material_button_design.dart';

class CompletedProjectPage extends StatefulWidget {
  const CompletedProjectPage({super.key});

  @override
  State<CompletedProjectPage> createState() => _CompletedProjectPageState();
}

class _CompletedProjectPageState extends State<CompletedProjectPage> {
  final TextEditingController _searchController = TextEditingController();
  List<CompletedProjects> _filteredProjects = [];
  List<CompletedProjects> _allProjects = [];
  GetProjectList? projectList;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    projectListCompletedProject();
  }

  Future<void> projectListCompletedProject() async {
    ProjectService projectService = ProjectService();
    projectList = await projectService.fetchProjectList();
    if (projectList != null) {
      setState(() {
        _allProjects = projectList?.completedProjects ?? [];
        _filteredProjects = _allProjects;
        _isLoading = false;
      });
    } else {
      setState(() {
        _isLoading = false;
      });
    }
  }

  void _onSearchChanged(String query) {
    setState(() {
      _filteredProjects = _allProjects.where((project) {
        final projectName = project.projName?.toLowerCase() ?? '';
        final input = query.toLowerCase();
        return projectName.contains(input);
      }).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            TextField(
              controller: _searchController,
              onChanged: _onSearchChanged,
              decoration: InputDecoration(
                hintText: 'Search projects...',
                hintStyle: TextStyle(color: Colors.grey[600]),
                prefixIcon: Icon(Icons.search, color: Colors.grey[600]),
                suffixIcon: _searchController.text.isNotEmpty
                    ? IconButton(
                  icon: Icon(Icons.clear, color: Colors.grey[600]),
                  onPressed: () {
                    _searchController.clear();
                    setState(() {
                      _filteredProjects = _allProjects;
                    });
                  },
                )
                    : null,
                filled: true,
                fillColor: Colors.grey[200],
                border: const OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(15.0)),
                  borderSide: BorderSide.none,
                ),
                focusedBorder: const OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(15.0)),
                  borderSide: BorderSide(color: Color(0XFF16085c), width: 2.0),
                ),
                contentPadding: const EdgeInsets.symmetric(vertical: 15.0),
              ),
            ),
            const SizedBox(height: 20),
            _isLoading
                ? const Center(child: CircularProgressIndicator())
                : _filteredProjects.isEmpty
                ? const Center(
              child: Text(
                'No projects found. Please enter a project name to search.',
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 16,
                  fontWeight: FontWeight.normal,
                  color: Colors.black,
                ),
              ),
            )
                : Expanded(
              child: ListView.builder(
                itemCount: _filteredProjects.length,
                itemBuilder: (context, index) {
                  CompletedProjects project = _filteredProjects[index];
                  return GestureDetector(
                    onTap: () {
                      debugPrint('${project.id}');
                      Navigator.pushNamed(
                        context,
                        ConstructionAdminRoutes.purchaseAndStockRoute,
                        arguments: {
                          'projectId': project.id.toString()
                        },
                      );
                    },
                    child: Container(
                      margin: const EdgeInsets.only(bottom: 10),
                      width: double.infinity,
                      height: 150,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        color: Colors.white,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey.withOpacity(0.3),
                            spreadRadius: 2,
                            blurRadius: 5,
                            offset: const Offset(0, 3),
                          ),
                        ],
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          children: [
                            Row(
                              mainAxisAlignment:
                              MainAxisAlignment.spaceBetween,
                              children: [
                                Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Column(
                                    mainAxisAlignment:
                                    MainAxisAlignment.start,
                                    crossAxisAlignment:
                                    CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        project.projName ?? "",
                                        style: const TextStyle(
                                          fontFamily: 'Poppins',
                                          fontSize: 18,
                                          fontWeight: FontWeight.bold,
                                          color: Colors.black,
                                        ),
                                      ),
                                      const SizedBox(height: 5),
                                      Text(
                                        project.startDate ?? '',
                                        style: TextStyle(
                                          fontFamily: 'Poppins',
                                          fontSize: 16,
                                          fontWeight:
                                          FontWeight.normal,
                                          color: Colors.grey[700],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                Column(
                                  crossAxisAlignment:
                                  CrossAxisAlignment.end,
                                  children: [
                                    Text(
                                      project.client ?? "",
                                      style: const TextStyle(
                                        color: Colors.black,
                                        fontSize: 16,
                                        fontWeight: FontWeight.w400,
                                      ),
                                    ),
                                    Text(
                                      project.contactNo ?? "",
                                      style: const TextStyle(
                                        color: Colors.black,
                                        fontSize: 16,
                                        fontWeight: FontWeight.w400,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                            const Padding(
                              padding:
                              EdgeInsets.symmetric(horizontal: 10),
                              child: Divider(height: 1),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(
                                  left: 10, right: 10, top: 5),
                              child: Row(
                                mainAxisAlignment:
                                MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    project.statusName ?? "",
                                    style: const TextStyle(
                                      color: Colors.deepOrange,
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.all(10.0),
                                    child: SizedBox(
                                      height: 30,
                                      child: MaterialButtonDesign(
                                        height: 5,
                                        width: 30,
                                        text: 'Payment',
                                        onTap: () {
                                          debugPrint('${project.id}');
                                          Navigator.pushNamed(
                                            context,
                                            ConstructionAdminRoutes.paymentRoute,
                                            arguments: {
                                              'projectId': project.id.toString()
                                            },
                                          );
                                        },
                                        size: 10,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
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
    );
  }
}
