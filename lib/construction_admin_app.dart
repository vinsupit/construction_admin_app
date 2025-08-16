import 'package:construction_admin/routes/route_manager.dart';
import 'package:construction_admin/routes/routes.dart';
import 'package:flutter/material.dart';


class ConstructionAdmin extends StatelessWidget {
  const ConstructionAdmin({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
      ),
      initialRoute: ConstructionAdminRoutes.splashRoute,
      onGenerateRoute: RouteManager.generateRoute,
    );
  }
}
