import 'package:construction_admin/screens/Purchase/api_services/api_methods.dart';
import 'package:construction_admin/screens/Purchase/data/GetStatusListData.dart';
import 'package:flutter/material.dart';

class DropdownDialog extends StatefulWidget {
 final String purchaseListId;
  const DropdownDialog({
    Key? key, required this.purchaseListId,

  }) : super(key: key);

  @override
  _DropdownDialogState createState() => _DropdownDialogState();
}

class DropdownDialogs extends StatefulWidget {
  final String purchaseListId;
  const DropdownDialogs({
    Key? key,
    required this.purchaseListId,
  }) : super(key: key);

  @override
  _DropdownDialogState createState() => _DropdownDialogState();
}

class _DropdownDialogState extends State<DropdownDialog> {
  String? _selectedItem;
  List<String> _statusNames = [];
  Map<String, int> _statusMap = {};

  Future<void> getStatusList() async {
    try {
      PurchaseListApi api = PurchaseListApi();
      List<GetStatusListData>? responseData = await api.fetchStatusList();
      if (responseData != null) {
        setState(() {
          _statusNames = responseData.map((data) => data.name!).toList();
          _statusMap = {
            for (var data in responseData) data.name!: data.id!.toInt()
          };
          if (_statusNames.isNotEmpty) {
            _selectedItem = _statusNames[0];
          }
          debugPrint('$_statusNames');
        });
      }
    } catch (e) {
      debugPrint('Error: $e');
    }
  }

  @override
  void initState() {
    super.initState();
    getStatusList();
  }

  @override
  Widget build(BuildContext context) {
    return

      AlertDialog(
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(),
      title: const Text('Change Status'),
      content: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(5),
          border: Border.all(color: Colors.black, width: 2),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              isExpanded: true,
              value: _selectedItem,
              onChanged: (String? newValue) {
                setState(() {
                  _selectedItem = newValue!;
                });
              },
              items: _statusNames.map<DropdownMenuItem<String>>((String value) {
                return DropdownMenuItem<String>(
                  value: value,
                  child: Text(value),
                );
              }).toList(),
            ),
          ),
        ),
      ),
      actions: [
        OutlinedButton(
          onPressed: () {
            Navigator.pop(context);
          },
          style: ButtonStyle(
            shape: MaterialStateProperty.all<RoundedRectangleBorder>(
              RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(5.0),
              ),
            ),
          ),
          child: const Text(
            'Cancel',
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: 15,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ),
        ),
        ElevatedButton(
          onPressed: () {
            if (_selectedItem != null) {
              int? statusId = _statusMap[_selectedItem!];
              if (statusId != null) {
                PurchaseListApi purchaseListApi = PurchaseListApi();
                purchaseListApi.postPurchaseStatus(widget.purchaseListId, statusId.toString(),context);
              }
            }
          },
          style: ButtonStyle(
            backgroundColor: MaterialStateProperty.all<Color>(
                const Color.fromARGB(255, 18, 19, 82)),
            shape: MaterialStateProperty.all<RoundedRectangleBorder>(
              RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(5.0),
              ),
            ),
          ),
          child: const Text('Save'),
        ),
      ],
    );
  }
}
