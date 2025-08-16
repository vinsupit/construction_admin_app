import 'package:construction_admin/screens/quotation/ui/quotation_details.dart';
import 'package:flutter/material.dart';

class QuotationContainerDesign extends StatefulWidget {
  final Map<String, dynamic> quotation;

  QuotationContainerDesign({
    Key? key,
    required this.quotation,
  }) : super(key: key);

  @override
  State<QuotationContainerDesign> createState() => _QuotationContainerDesignState();
}

class _QuotationContainerDesignState extends State<QuotationContainerDesign> {
  int? qid;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.5),
            spreadRadius: 2,
            blurRadius: 4,
            offset: const Offset(0, 3),
          ),
        ],
        borderRadius: BorderRadius.circular(5),
        color: Colors.white,
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 4),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Icon(
                  Icons.calendar_month_outlined,
                  color: Colors.deepOrange.shade800,
                ),
                const SizedBox(width: 4),
                Text(
                  '${widget.quotation['start_date']}',
                  style: const TextStyle(
                      fontFamily: 'Poppins', color: Colors.black, fontSize: 16),
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
            Text(
              '${widget.quotation['site_name']}',
              style: const TextStyle(
                fontSize: 16,
                fontFamily: 'Poppins',
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 10,),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Quotation No: ${widget.quotation['quatation_id']}',
                  style: const TextStyle(
                      fontSize: 16,
                      fontFamily: 'Poppins',
                      fontWeight: FontWeight.w400),
                ),
                widget.quotation['get_quotation_items'].isNotEmpty ? IconButton(
                  icon: Icon(
                    Icons.visibility,
                    color: Colors.deepOrange.shade800,
                  ),
                  onPressed: () {
                    print('Quotation ID: ${widget.quotation['id']}');
                    print('Quotation Data: ${widget.quotation}');
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (context) => QuotationDetails(
                          quotation: widget.quotation,  qid: widget.quotation['id'],
                        ),
                      ),
                    );
                  },
                ): const Text(''),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
