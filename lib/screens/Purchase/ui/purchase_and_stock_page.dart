import 'package:construction_admin/screens/Purchase/ui/purchase_list/purchase_page.dart';
import 'package:construction_admin/screens/Site%20Stocks/ui/sitestocks_screen.dart';
import 'package:construction_admin/widget/appbar_design.dart';
import 'package:flutter/material.dart';

class PurchaseAndStockPage extends StatefulWidget {
  final String projectId;
  const PurchaseAndStockPage({super.key, required this.projectId});

  @override
  State<PurchaseAndStockPage> createState() => _PurchaseAndStockPageState();
}

class _PurchaseAndStockPageState extends State<PurchaseAndStockPage> with SingleTickerProviderStateMixin  {
  TabController? _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController?.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const AppBarDesign(
        text: 'View Details',
      ),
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
                    color: const Color(0XFFd62009),
                  ),
                  //labelColor: Colors.white,
                  labelStyle: const TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 13,
                    fontWeight: FontWeight.normal,
                    color: Colors.white,
                  ),
                  indicatorSize: TabBarIndicatorSize.tab,
                  //indicatorSize: TabBarIndicatorSize.tab,
                  unselectedLabelColor: Colors.grey.shade900,
                  tabs:  const [
                    Tab(text: 'Purchase History'),
                    Tab(text: 'Stock List'),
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
                children:  [
                  PurchasePage(projectId:widget.projectId),
                  SiteStocksScreen(projectId: widget.projectId,),
                ],
              ),
            ),
          ],

        ),
      ),
    );
  }
}
