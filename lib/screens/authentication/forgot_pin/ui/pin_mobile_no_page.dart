import 'package:construction_admin/const.dart';
import 'package:construction_admin/routes/routes.dart';
import 'package:construction_admin/widget/material_button_design.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart';
import 'package:shared_preferences/shared_preferences.dart';

class PinMobileNoPage extends StatefulWidget {

  const PinMobileNoPage({super.key,});

  @override
  State<PinMobileNoPage> createState() => _PinMobileNoPageState();
}

class _PinMobileNoPageState extends State<PinMobileNoPage> {
  TextEditingController mobileNo = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  Future mobile(String phone) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String token = prefs.getString('authToken') ?? "";
    try {
      Response response = await post(
          Uri.parse('$baseUrl/auth/generate_otp/?pin=true'),
          headers: {
            'Authorization': "Token $token",
          },
          body: { 'phone_number':phone});
      debugPrint('Response status code: ${response.statusCode}');
      debugPrint('Response body: ${response.body}');
      if (response.statusCode == 200) {
        debugPrint('successful');
        Navigator.pushNamed(context, ConstructionAdminRoutes.changePinRoute,arguments: {'mobileNo': mobileNo.text.toString()});
        clear();
      }
      else {
        debugPrint('failed');
      }
    } catch (e) {
      debugPrint(e.toString());
    }
    return null;
  }

  void clear(){
    mobileNo.clear();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 20),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  IconButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      icon: const Icon(
                        Icons.arrow_back_ios_new,
                        size: 25,
                      ))
                ],
              ),
              //  const SizedBox(height: 20.0),
              Hero(
                tag: "login",
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15.0),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(30.0),
                    child: Image.asset('images/mobile.png'),
                  ),
                ),
              ),
              const SizedBox(height: 50,),
              Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    const Text(
                      'Enter Mobile Number',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 20.0,
                        fontFamily: 'Poppins',
                        color: Colors.black,
                      ),
                    ),
                    const SizedBox(height: 35.0),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 30),
                      child: TextFormField(
                        validator: (value) {
                          RegExp regex = RegExp(r'^[0-9]+$');

                          if (value == null ||
                              value.isEmpty ||
                              value.length != 10) {
                            return 'Enter 10 Digit Mobile No';
                          } else if (!regex.hasMatch(value)) {
                            return 'Mobile No must contain only numeric digits';
                          }
                          return null;
                        },
                        controller: mobileNo,
                        keyboardType: TextInputType.phone,
                        style:
                            const TextStyle(fontFamily: 'Poppins', color: Colors.black),
                        decoration: InputDecoration(
                            contentPadding: const EdgeInsets.symmetric(
                                horizontal: 20, vertical: 15),
                            prefixIcon: const Icon(
                              Icons.phone,
                              size: 30,
                              color: Color.fromARGB(255, 18, 19, 83),
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(5),
                              borderSide: const BorderSide(
                                color: Colors.black,
                              ),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(5),
                              borderSide: const BorderSide(
                                color: Colors.black,
                              ),
                            ),
                            hintText: "Phone No",
                            hintStyle: const TextStyle(
                                fontFamily: 'Poppins', color: Colors.black),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(5),
                            )),
                      ),
                    ),
                    const SizedBox(
                      height: 55,
                    ),
                    MaterialButtonDesign(
                        height: 30, width: 300, text: 'Verify', onTap: () {
                         if(_formKey.currentState!.validate() ){
                           mobile(mobileNo.text.toString());
                         }
                        })
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
