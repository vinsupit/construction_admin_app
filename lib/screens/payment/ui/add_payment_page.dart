import 'dart:io';
import 'package:construction_admin/const.dart';
import 'package:construction_admin/routes/routes.dart';
import 'package:construction_admin/screens/Accounts/api_service/pettycase_sservice.dart';
import 'package:construction_admin/screens/Accounts/data/GetPaymentData.dart';
import 'package:construction_admin/widget/appbar_design.dart';
import 'package:construction_admin/widget/card_text_field_design.dart';
import 'package:construction_admin/widget/material_button_design.dart';
import 'package:construction_admin/widget/snackbar.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;

class AddPaymentPage extends StatefulWidget {
  final String projectId;
  const AddPaymentPage({super.key, required this.projectId});

  @override
  State<AddPaymentPage> createState() => _AddPaymentPageState();
}

class _AddPaymentPageState extends State<AddPaymentPage> {
  final TextEditingController date = TextEditingController();
  final TextEditingController receiptno = TextEditingController();
  final TextEditingController paymethod = TextEditingController();
  final TextEditingController payamount = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  File? _image;
  @override
  void initState() {
    getPaymentList();
    super.initState();
  }

  String imageUrl = '';
  String selectedImagePath = '';
  String? _paymentSelectedItem;
  List<String> _paymentStatusNames = [];
  Map<String, int> _paymentStatusMap = {};

  void _showDatePicker(BuildContext context) async {
    final DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2200),
    );

    if (pickedDate != null) {
      String formattedDate = DateFormat('yyyy-MM-dd').format(pickedDate);
      setState(() {
        date.text = formattedDate;
      });
    }
  }

  final ImagePicker _picker = ImagePicker();



  Future<void> _pickImage() async {
    try {
      final pickedFile = await _picker.pickImage(source: ImageSource.gallery);
      setState(() {
        if (pickedFile != null) {
          _image = File(pickedFile.path);
          selectedImagePath = pickedFile.path;
        }
      });
    } catch (e) {
      debugPrint("Image picker error: $e");
    }
  }

  void PostPaymentMethod(
      String date,
      String receiptno,
      String project,
      String payment_method,
      String payment_amount,
      File? img,
      BuildContext context,
      ) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String token = prefs.getString('authToken') ?? "";
    try {
      var request = http.MultipartRequest(
        'POST',
        Uri.parse('$baseUrl/clientcashpay/${widget.projectId}/'),
      )
        ..headers['Authorization'] = 'Token $token'
        ..fields['date'] = date
        ..fields['receipt_number'] = receiptno
        ..fields['project'] = project
        ..fields['payment_method'] = payment_method
        ..fields['payment_amount'] = payment_amount;

      if (img != null) {
        request.files.add(
          await http.MultipartFile.fromPath('img', img.path),
        );
      }

      var streamedResponse = await request.send();
      var response = await http.Response.fromStream(streamedResponse);
      debugPrint('Response status code: ${response.statusCode}');
      if (response.statusCode == 201) {
        debugPrint('Payment Api Success');
       // Navigator.pop(context);
        Navigator.pushReplacementNamed(
            context,
            ConstructionAdminRoutes.paymentRoute,
            arguments: {'projectId': widget.projectId}
        );
        CustomSnackBar.show(
          context: context,
          text: 'Payment  Successfully.',
          iconData: Icons.check_circle_outlined,
        );
      } else if (response.statusCode == 500) {
        debugPrint('else response code : ${response.statusCode}');
        CustomSnackBar.show(
          context: context,
          text: 'Enter Your Correct Details',
          iconData: Icons.check_circle_outlined,
        );
      } else {
        debugPrint('response code : ${response.body}');
        debugPrint('response code : ${response.statusCode}');
        debugPrint('Payment Failed');
        CustomSnackBar.show(
          context: context,
          text: 'Payment Details Failed',
          iconData: Icons.check_circle_outlined,
        );
      }
    } catch (e, stack) {
      debugPrint(e.toString());
      debugPrint(stack.toString());
    }
  }
  Future<void> getPaymentList() async {
    try {
      AddPettyCashServices api = AddPettyCashServices();
      List<GetPaymentData>? responseData = await api.fetchPaymentList();
      if (responseData != null) {
        setState(() {
          _paymentStatusNames = responseData.map((data) => data.name!).toList();
          _paymentStatusMap = {
            for (var data in responseData) data.name!: data.id!.toInt()
          };
          if (_paymentStatusNames.isNotEmpty) {
            _paymentSelectedItem = _paymentStatusNames[0];
          }
          debugPrint('$_paymentStatusNames');
        });
      }
    } catch (e) {
      debugPrint('Error: $e');
    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const AppBarDesign(
        text: 'Add  Payment ',
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _headingText('Date : '),
                Card(
                  elevation: 5.0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  color: Colors.grey.shade200,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: TextFormField(
                          controller: date,
                          readOnly: true,
                          decoration: const InputDecoration(
                            border: InputBorder.none,
                            contentPadding: EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 15,
                            ),
                          ),
                          style: const TextStyle(
                            fontSize: 16.0,
                            color: Colors.black,
                          ),
                        ),
                      ),
                      IconButton(
                        icon: const Icon(
                          Icons.calendar_today_rounded,
                          color: Colors.black54,
                        ),
                        onPressed: () {
                          _showDatePicker(context);
                        },
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 10),
                _headingText('Receipt Number : '),
                CardTextField(
                  controller: receiptno,
                  hintText: '',
                  keyboardType: TextInputType.number,
                  validatorText: 'Enter Receipt Number',
                ),
                const SizedBox(height: 10),
                _headingText('Payment Method : '),
                Card(
                  color: Colors.grey.shade200,
                  elevation: 5,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: DropdownButtonHideUnderline(
                      child: DropdownButton<String>(
                        isExpanded: true,
                        value: _paymentSelectedItem,
                        onChanged: (String? newValue) {
                          setState(() {
                            _paymentSelectedItem = newValue!;
                          });
                        },
                        items: _paymentStatusNames.map<DropdownMenuItem<String>>((String value) {
                          return DropdownMenuItem<String>(
                            value: value,
                            child: Text(value),
                          );
                        }).toList(),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                _headingText('Payment Amount:'),
                CardTextField(
                  controller: payamount,
                  hintText: '',
                  keyboardType: TextInputType.number,
                  validatorText: 'Enter Amount',
                ),
                const SizedBox(height: 10),
                _headingText('Receipt : '),
                MaterialButton(
                  minWidth: 400,
                  onPressed: () async {
                    await selectImage();
                  },
                  color: Colors.white,
                  elevation: 2,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 15,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.upload_file, color: Colors.black),
                      SizedBox(width: 8),
                      Text(
                        'Upload Image',
                        style: TextStyle(color: Colors.black),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 10),
                selectedImagePath == ''
                    ? const Text('No image selected.')
                    : Center(child: Image.file(File(selectedImagePath))),
                const SizedBox(height: 30),
                Center(
                  child: MaterialButtonDesign(
                    height: 40,
                    width: 250,
                    text: 'Save',
                    onTap: () {
                      if (_formKey.currentState!.validate()) {
                        if(_paymentSelectedItem!=null)
                        {
                          int? paymentStatusId = _paymentStatusMap[_paymentSelectedItem!];
                          PostPaymentMethod(
                            date.text.toString(),
                            receiptno.text.toString(),
                            widget.projectId.toString(),
                            paymentStatusId.toString(),
                            payamount.text.toString(),
                            selectedImagePath != ''
                                ? File(selectedImagePath)
                                : null,
                            context,
                          );
                        }
                      } else {
                        const Center(
                          child: Text('failed'),
                        );
                      }
                    },
                  ),
                ),
                const SizedBox(height: 30),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _headingText(String text) {
    return Text(
      text,
      style: const TextStyle(
        color: Colors.black,
        fontSize: 18,
        fontWeight: FontWeight.w400,
      ),
    );
  }

  Future selectImage() {
    return showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          shape: const RoundedRectangleBorder(),
          backgroundColor: Colors.white,
          child: Container(
            height: 170,
            child: Padding(
              padding: const EdgeInsets.all(12.0),
              child: Column(
                children: [
                  const Text(
                    'Select Image From!',
                    style: TextStyle(fontSize: 17, fontWeight: FontWeight.w600),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      GestureDetector(
                        onTap: () async {
                          selectedImagePath = await selectImageFromGallery();
                          if (selectedImagePath != '') {
                            Navigator.pop(context);
                            setState(() {});
                          } else {
                            CustomSnackBar.show(
                              context: context,
                              text: 'No Image Selected !',
                              iconData: Icons.check_circle_outlined,
                            );
                          }
                        },
                        child: Card(
                          elevation: 5,
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Column(
                              children: [
                                Image.asset(
                                  'images/gallery.png',
                                  height: 60,
                                  width: 60,
                                ),
                                const Text(
                                  'Gallery',
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      GestureDetector(
                        onTap: () async {
                          selectedImagePath = await selectImageFromCamera();
                          if (selectedImagePath != '' ) {
                            Navigator.pop(context);
                            setState(() {});
                          } else {
                            CustomSnackBar.show(
                              context: context,
                              text: 'No Image Captured !',
                              iconData: Icons.check_circle_outlined,
                            );
                          }
                        },
                        child: Card(
                          elevation: 5,
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Column(
                              children: [
                                Image.asset(
                                  'images/camera.png',
                                  height: 60,
                                  width: 60,
                                ),
                                const Text(
                                  'Camera',
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  )
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  selectImageFromGallery() async {
    XFile? file = await ImagePicker().pickImage(
      source: ImageSource.gallery,
      imageQuality: 10,
    );
    return file?.path ?? '';
  }

  selectImageFromCamera() async {
    XFile? file = await ImagePicker().pickImage(
      source: ImageSource.camera,
      imageQuality: 10,
    );
    return file?.path ?? '';
  }
}