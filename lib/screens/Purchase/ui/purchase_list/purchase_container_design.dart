import 'package:construction_admin/screens/Purchase/ui/purchase_list/alert_design.dart';
import 'package:flutter/material.dart';

class PurchaseContainerDesign extends StatefulWidget {
  final String date;
  final String vendorName;
  final String paidAmount;
  final String invoiceNo;
  final String purchaseAmount;
  final String pendingAmount;
  final String status;
  final String purchaseListId;
  const PurchaseContainerDesign({super.key, required this.date, required this.vendorName, required this.paidAmount, required this.invoiceNo, required this.purchaseAmount, required this.pendingAmount, required this.status, required this.purchaseListId});

  @override
  State<PurchaseContainerDesign> createState() => _PurchaseContainerDesignState();
}

class _PurchaseContainerDesignState extends State<PurchaseContainerDesign> {

  Color _getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'delivered':
        return Colors.green;
      case 'ordered':
        return Colors.blue;
      case 'dispatched':
        return Colors.pink;
      case 'pending':
        return Colors.black;
      case 'canceled':
        return Colors.red;
      default:
        return Colors.orange;
    }
  }
  @override
  Widget build(BuildContext context) {
    return  Container(
      margin: const EdgeInsets.only(bottom: 10),
      width: double.infinity,
      height: 160,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(5),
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
        padding: const EdgeInsets.all(5.0),
        child: Column(
          children: [
            Row(
              mainAxisAlignment:
              MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment:
                  CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.vendorName,
                      style: const TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                        color: Colors.red,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      'Date : ${widget.date}',
                      style: const TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                        color: Colors.black,
                      ),
                    ),

                    const SizedBox(height: 5),
                    Text(
                      'Invoice No : ${widget.invoiceNo}',
                      style: const TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                        color: Colors.black,
                      ),
                    ),

                  ],
                ),
                SizedBox(width: 10,),
                Column(
                  crossAxisAlignment:
                  CrossAxisAlignment.start,
                  children: [

                    Text(
                      'Paid Amount : ${widget.paidAmount}',
                      style: const TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                        color: Colors.black,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      'Pending Amount : ${widget.pendingAmount}',
                      style: const TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                        color: Colors.black,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      'Purchase Amount : ${widget.purchaseAmount}',
                      style: const TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                        color: Colors.black,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 10),
            const Divider(thickness: 2),
            Row(
              mainAxisAlignment:
              MainAxisAlignment.end,
              children: [
                MaterialButton(
                  color: _getStatusColor(widget.status),
                  height: 35,
                  shape: RoundedRectangleBorder(
                    borderRadius:
                    BorderRadius.circular(5.0),
                  ),
                  onPressed: () {},
                  child:  Text(
                    widget.status,
                    style: const TextStyle(
                      color:Colors.white),
                  ),
                ),
                const SizedBox(width: 20),
                MaterialButton(
                  color: const Color(0XFFa11405),
                  height: 35,
                  shape: RoundedRectangleBorder(
                    borderRadius:
                    BorderRadius.circular(5.0),
                  ),
                  onPressed: () {
                    _showDropdownDialog();
                  },
                  child: const Text(
                    'change Status',
                    style: TextStyle(
                        color: Colors.white),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
  void _showDropdownDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return DropdownDialog(purchaseListId: widget.purchaseListId,) ;
        },
    );
  }
}
