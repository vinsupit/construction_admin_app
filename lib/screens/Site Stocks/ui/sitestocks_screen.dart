import 'package:construction_admin/screens/Site%20Stocks/api_service/sitestock_service.dart';
import 'package:construction_admin/screens/Site%20Stocks/data/GetSiteStocksData.dart';
import 'package:flutter/material.dart';

class SiteStocksScreen extends StatefulWidget {
  final String projectId;
  const SiteStocksScreen({Key? key, required this.projectId}) : super(key: key);

  @override
  State<SiteStocksScreen> createState() => _SiteStocksScreenState();
}

class _SiteStocksScreenState extends State<SiteStocksScreen> {
  List<GetSiteStocksData> siteStocksData = [];
  bool _isLoading = false;
  @override
  void initState() {
    super.initState();
    fetchQuotationList();
  }

  Future<void> fetchQuotationList() async {
    setState(() {
      _isLoading = true;
    });
    SiteStockService siteStockService = SiteStockService();
    try {
      List<GetSiteStocksData>? fetchedData =
          await siteStockService.fetchPurchases(widget.projectId);
      setState(() {
        if (fetchedData != null) {
          siteStocksData = fetchedData;
        }
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _isLoading = false;
      });
      debugPrint('Error: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        child: Column(
          children: [
            _isLoading
                ? const Center(child: CircularProgressIndicator())
                : Expanded(
                    child: siteStocksData.isEmpty
                        ? const Center(
                            child: Text(
                              'No Data Here',
                              style: TextStyle(
                                fontFamily: 'Poppins',
                                fontSize: 16,
                                fontWeight: FontWeight.normal,
                                color: Colors.black,
                              ),
                            ),
                          )
                        : ListView.builder(
                            itemCount: siteStocksData.length,
                            itemBuilder: (context, index) {
                              final data = siteStocksData[index];
                              return Container(
                                margin: const EdgeInsets.only(bottom: 10),
                                width: double.infinity,
                                height: 120,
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
                                                const SizedBox(height: 5),
                                                Text(
                                                  data.name ?? "Nill",
                                                  style: const TextStyle(
                                                    color: Colors.deepOrange,
                                                    fontSize: 18,
                                                    fontWeight: FontWeight.w400,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 10),
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Text(
                                              'Qty: ${data.qty} ${data.unit}',
                                              style: const TextStyle(
                                                color: Colors.black,
                                                fontSize: 15,
                                                fontWeight: FontWeight.w400,
                                              ),
                                            ),
                                            Text(
                                              'Supplied Qty: ${data.totalSuppliedQty ?? 'N/A'}',
                                              style: const TextStyle(
                                                color: Colors.black,
                                                fontSize: 15,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 10),
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Text(
                                              'Price: ${data.price ?? '--'}',
                                              style: const TextStyle(
                                                color: Colors.black,
                                                fontSize: 15,
                                                fontWeight: FontWeight.w400,
                                              ),
                                            ),
                                            Text(
                                              'Amount: ${data.totalAmount ?? ''}',
                                              style: const TextStyle(
                                                color: Colors.black,
                                                fontSize: 15,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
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
