import 'package:construction_admin/screens/Purchase/api_services/api_methods.dart';
import 'package:construction_admin/screens/Purchase/data/GetPurchaseListData.dart';
import 'package:construction_admin/screens/Purchase/ui/purchase_list/purchase_container_design.dart';
import 'package:construction_admin/screens/Purchase/ui/purchase_list/view_purchase.dart';
import 'package:flutter/material.dart';

class PurchasePage extends StatefulWidget {
  final String projectId;
  const PurchasePage({super.key, required this.projectId});

  @override
  State<PurchasePage> createState() => _PurchasePageState();
}

class _PurchasePageState extends State<PurchasePage> {
  PurchaseListApi purchaseListApi = PurchaseListApi();
  Future<GetPurchaseListData?>? _purchaseListFuture;
  Future<void> _refreshPurchaseList() async {
    setState(() {
      _purchaseListFuture = purchaseListApi.fetchPurchaseList(widget.projectId);
    });
  }
  @override
  void initState() {
    super.initState();
    _purchaseListFuture = purchaseListApi.fetchPurchaseList(widget.projectId);
    debugPrint(' fsfs ${widget.projectId}');
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: FutureBuilder<GetPurchaseListData?>(
        future: purchaseListApi.fetchPurchaseList(widget.projectId),
        builder: (BuildContext context,
            AsyncSnapshot<GetPurchaseListData?> snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text('Error : ${snapshot.error}'));
          } else if (snapshot.hasData) {
            final purchaseList = snapshot.data!;
            return purchaseList.results!.isEmpty
                ? const Center(
                    child: Text('No Data Here',
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 16,
                          fontWeight: FontWeight.normal,
                          color: Colors.black,
                        )))
                : RefreshIndicator(
                    onRefresh: _refreshPurchaseList,
                    child: Padding(
                      padding: const EdgeInsets.all(10.0),
                      child: Column(
                        children: [
                          Expanded(
                            child: ListView.builder(
                              itemCount: purchaseList.results!.length,
                              itemBuilder: (BuildContext context, int index) {
                                final purchaseData =
                                    purchaseList.results![index];
                                return GestureDetector(
                                  onTap: () {
                                    Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                            builder: (context) => ViewPurchase(
                                                  purchaseItem: purchaseList
                                                          .results![index]
                                                          .getPurchaseItems ??
                                                      [],
                                                )));
                                  },
                                  child: PurchaseContainerDesign(
                                    date: purchaseData.createdAt ?? "",
                                    vendorName: purchaseData.vendorName ?? "",
                                    paidAmount: purchaseData.paid ?? "",
                                    invoiceNo: purchaseData.invoiceId ?? "",
                                    purchaseAmount:
                                        purchaseData.totalAmount ?? "",
                                    pendingAmount: purchaseData.pending ?? "",
                                    status: purchaseData.statusName ?? "",
                                    purchaseListId: purchaseData.id.toString(),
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
          return Container();
        },
      ),
    );
  }
}
