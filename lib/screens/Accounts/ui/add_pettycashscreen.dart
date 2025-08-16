import 'dart:io';
import 'package:construction_admin/screens/Accounts/api_service/pettycase_sservice.dart';
import 'package:construction_admin/screens/Accounts/data/GetEmployeeData.dart';
import 'package:construction_admin/screens/Accounts/data/GetPaymentData.dart';
import 'package:construction_admin/screens/Accounts/data/GetSiteLocationData.dart';
import 'package:construction_admin/widget/appbar_design.dart';
import 'package:construction_admin/widget/card_text_field_design.dart';
import 'package:construction_admin/widget/material_button_design.dart';
import 'package:construction_admin/widget/snackbar.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';

class AddPettyCash extends StatefulWidget {
  const AddPettyCash({super.key});

  @override
  State<AddPettyCash> createState() => _AddPettyCashState();
}

class _AddPettyCashState extends State<AddPettyCash> {
  final TextEditingController date = TextEditingController();
  final TextEditingController particular = TextEditingController();
  final TextEditingController amount = TextEditingController();
  final TextEditingController emp = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  AddPettyCashServices api = AddPettyCashServices();
  String? _locationSelectedItem;
  List<String> _locationStatusNames = [];
  Map<String, int> _locationStatusMap = {};

  String? _employeeSelectedItem;
  List<String> _employeeStatusNames = [];
  Map<String, int> _employeeStatusMap = {};

  String? _paymentSelectedItem;
  List<String> _paymentStatusNames = [];
  Map<String, int> _paymentStatusMap = {};
  File? _image;
  String imageUrl = '';
  String selectedImagePath = '';


  Future<void> getSiteLocationList() async {
    try {

      List<GetSiteLocationData>? responseData = await api.fetchSiteLocationList();
      if (responseData != null) {
        setState(() {
          _locationStatusNames = responseData.map((data) => data.siteLocation!).toList();
          _locationStatusMap = {
            for (var data in responseData) data.siteLocation!: data.id!.toInt()
          };
          if (_locationStatusNames.isNotEmpty) {
            _locationSelectedItem = _locationStatusNames[0];
          }
          debugPrint('$_locationStatusNames');
        });
      }
    } catch (e) {
      debugPrint('Error: $e');
    }
  }

  Future<void> getEmployeeList() async {
    try {
      AddPettyCashServices api = AddPettyCashServices();
      List<GetEmployeeData>? responseData = await api.fetchEmployeeList();
      if (responseData != null) {
        setState(() {
          _employeeStatusNames = responseData.map((data) => data.name!).toList();
          _employeeStatusMap = {
            for (var data in responseData) data.name!: data.id!.toInt()
          };
          if (_employeeStatusNames.isNotEmpty) {
            _employeeSelectedItem = _employeeStatusNames[0];
          }
          debugPrint('$_employeeStatusNames');
        });
      }
    } catch (e) {
      debugPrint('Error: $e');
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
  void initState() {
    super.initState();
    getSiteLocationList();
    getEmployeeList();
    getPaymentList();
  }

  void _showDatePicker(BuildContext context) async {
    final DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2200),
    );

    if (pickedDate != null) {
      String formattedDate = DateFormat('dd/MM/yyy').format(pickedDate);
      setState(() {
        selectedDateText = formattedDate;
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
          debugPrint(' gggg :$_image');
         // File: '/data/user/0/com.example.construction_admin/cache/4d4d56d9-4dac-47fb-aa20-d8f425c4d7ad/IMG_20240611_115626.jpg'
        }
      });
    } catch (e) {
      debugPrint("Image picker error: $e");
    }
  }

  String selectedDateText = '';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const AppBarDesign(
        text: 'Petty Cash Management',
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
                        child: Text(
                          selectedDateText,
                          style: const TextStyle(
                            fontSize: 16.0,
                            color: Colors.black,
                          ),
                        ),
                      ),
                      // Calendar icon button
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
                const SizedBox(
                  height: 10,
                ),
                _headingText('Particular :'),
                CardTextField(
                  controller: particular,
                  hintText: '',
                  keyboardType: TextInputType.text,
                  validatorText: 'Enter your Address ',
                ),
                const SizedBox(
                  height: 10,
                ),
                _headingText('Amount : '),
                CardTextField(
                  controller: amount,
                  hintText: '',
                  keyboardType: TextInputType.number,
                  validatorText: 'Enter your Address ',
                ),
                const SizedBox(
                  height: 10,
                ),
                _headingText('Site Location : '),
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
                        value: _locationSelectedItem,
                        onChanged: (String? newValue) {
                          setState(() {
                            _locationSelectedItem = newValue!;
                          });
                        },
                        items: _locationStatusNames.map<DropdownMenuItem<String>>((String value) {
                          return DropdownMenuItem<String>(
                            value: value,
                            child: Text(value),
                          );
                        }).toList(),
                      ),
                    ),
                  ),
                ),
                const SizedBox(
                  height: 10,
                ),
                _headingText('Employee:'),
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
                        value: _employeeSelectedItem,
                        onChanged: (String? newValue) {
                          setState(() {
                            _employeeSelectedItem = newValue!;
                          });
                        },
                        items: _employeeStatusNames.map<DropdownMenuItem<String>>((String value) {
                          return DropdownMenuItem<String>(
                            value: value,
                            child: Text(value),
                          );
                        }).toList(),
                      ),
                    ),
                  ),
                ),
                const SizedBox(
                  height: 10,
                ),
                _headingText('Payment Method:'),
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
                const SizedBox(
                  height: 10,
                ),
                _headingText('Upload Receipt : '),
                MaterialButton(
                  minWidth: 400,
                  onPressed: () async {
                    await selectImage();
                    setState(() {
                      _pickImage;
                    });
                  },
                  color: Colors.white,
                  elevation: 2,
                  padding:
                  const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.upload_file, color: Colors.black),
                      SizedBox(width: 8),
                      Text('Upload Image',
                          style: TextStyle(color: Colors.black)),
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
                            if (_locationSelectedItem != null && _paymentSelectedItem!=null && _employeeSelectedItem != null) {
                              int? locationStatusId = _locationStatusMap[_locationSelectedItem!];
                              int? employeeStatusId = _employeeStatusMap[_employeeSelectedItem!];
                              int? paymentStatusId = _paymentStatusMap[_paymentSelectedItem!];
                              debugPrint(' $locationStatusId , $employeeStatusId, $paymentStatusId');
                              if (locationStatusId != null && employeeStatusId != null && paymentStatusId != null) {
                                debugPrint('hfhff');
                               api.postPettyCash(selectedDateText.toString(),particular.text.toString(),amount.text.toString(),locationStatusId.toString(),employeeStatusId.toString(),paymentStatusId.toString(), selectedImagePath != ''
                                   ? File(selectedImagePath)
                                   : null ,context);
                              }
                            }

                          }
                        })),
                const SizedBox(
                  height: 30,
                ),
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
          color: Colors.black, fontSize: 18, fontWeight: FontWeight.w400),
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
  Future selectImage() {
    return showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          shape:  RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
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
                                      fontWeight: FontWeight.w600),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      GestureDetector(
                        onTap: () async {
                          selectedImagePath = await selectImageFromCamera();
                          if (selectedImagePath != '') {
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
                                      fontWeight: FontWeight.w600),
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
}
