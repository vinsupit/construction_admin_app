import 'package:construction_admin/const.dart';
import 'package:construction_admin/routes/routes.dart';
import 'package:construction_admin/widget/material_button_design.dart';
import 'package:construction_admin/widget/snackbar.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart';
import 'package:pinput/pinput.dart';
import 'package:shared_preferences/shared_preferences.dart';

class PinPage extends StatefulWidget {
  const PinPage({super.key});

  @override
  State<PinPage> createState() => _PinPageState();
}

class _PinPageState extends State<PinPage> {
  TextEditingController txt1 = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  Future<Map<String, dynamic>?> pin(pin) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String authToken = prefs.getString('authToken') ?? "";

    try {
      Response response = await post(Uri.parse('$baseUrl/auth/logintoken/'),
          body: {'token': authToken, 'pin': pin});
      debugPrint('Response status code: ${response.statusCode}');
      debugPrint('Response body: ${response.body}');
      if (response.statusCode == 200) {
        debugPrint('successful');
        Navigator.pushReplacementNamed(context, ConstructionAdminRoutes.bottomNavBarRoute);
        clear();
      } else if (response.statusCode == 401) {
        CustomSnackBar.show(
          context: context,
          text: 'Invalid PIN',
          iconData: Icons.error_outline,
          backgroundColor: Colors.white,
        );
        //const CustomSnackBar(text: 'Invalid PIN',iconData:Icons.close,color: Colors.red,);
      } else {
        debugPrint('failed');
      }
    } catch (e) {
      debugPrint(e.toString());
    }
    return null;
  }

  void clear() {
    txt1.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20,vertical: 20),
          child:
          Form(
            key:_formKey,
            child: Column(
              children: [
                const SizedBox(height: 50,),
                Container(
                  height: 260,
                  width: 390,
                  decoration: const BoxDecoration(
                      image: DecorationImage(
                          image: AssetImage(
                            'images/pin.png',
                          ))
                  ),
                ),
                const SizedBox(height: 20),
                const Text(
                  'Enter Your Pin',
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontWeight: FontWeight.bold,
                    fontSize: 30.0,
                    color:Color.fromARGB(255, 18, 19, 83),
                  ),
                ),
                const SizedBox(
                  height: 30,
                ),
                const SizedBox(
                  height: 30,
                ),
                Pinput(
                  controller: txt1,
                  keyboardType: TextInputType.number,
                  length: 4,
                  showCursor: true,
                  defaultPinTheme: PinTheme(
                    width: 55,
                    height: 55,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(5),
                      border: Border.all(
                        color:const Color.fromARGB(255, 18, 19, 83),
                      ),
                    ),
                    textStyle: const TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 25,
                      fontWeight: FontWeight.w600,
                      color:Color.fromARGB(255, 18, 19, 83),
                    ),
                  ),
                  validator: (value) {
                    if (value == null || value.length != 4) {
                      return 'Enter your four digit pin';
                    }
                    return null;
                  },
                  onCompleted: (value) {
                    setState(() {});
                  },
                ),

                const SizedBox(
                  height: 50.0,
                ),
                MaterialButtonDesign(height: 50, width: 170, text: 'Login', onTap: (){
                  if (_formKey.currentState!.validate()) {
                    pin(txt1.text.toString());
                  }


                }),
                const SizedBox(
                  height: 10,
                ),
                TextButton(
                  child: const Text(
                    'Forgot Pin',
                    style: TextStyle(
                        fontFamily: 'Poppins',
                        fontWeight: FontWeight.bold,
                        fontSize: 15.0,
                        color: Colors.black),
                  ),
                  onPressed: () {
                    Navigator.pushNamed(context, ConstructionAdminRoutes.pinMobileNoRoute);
                  },
                ),
                const SizedBox(
                  height: 20,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
