import 'package:construction_admin/const.dart';
import 'package:construction_admin/routes/routes.dart';
import 'package:construction_admin/widget/material_button_design.dart';
import 'package:construction_admin/widget/snackbar.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ChangePassword extends StatefulWidget {
  final String mobileNo;
  const ChangePassword({super.key, required this.mobileNo});

  @override
  State<ChangePassword> createState() => _ChangePasswordState();
}

class _ChangePasswordState extends State<ChangePassword> {
  bool _obscureText = true;
  bool _obscureText1 = true;
  final _formKey = GlobalKey<FormState>();
  TextEditingController pin = TextEditingController();
  TextEditingController cPin = TextEditingController();
  TextEditingController otp = TextEditingController();

  Future resetPin(String pin,otp) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String token = prefs.getString('authToken') ?? "";
    try {
      Response response = await post(
          Uri.parse('$baseUrl/auth/reset_confirm/'),
          headers: {
            'Authorization': "Token $token",
          },
          body: {
            'phone_number':widget.mobileNo,
            'otp':otp,
            'new_pin': pin
          }
      );
      debugPrint('Response status code: ${response.statusCode}');
      debugPrint('Response body: ${response.body}');
      if (response.statusCode == 200) {
        CustomSnackBar.show(
          context: context,
          text: 'Pin Change Successfully',
          iconData: Icons.check_circle,
          backgroundColor: Colors.white,
        );
       // const CustomSnackBar(text: 'Pin Change Successfully.',iconData: Icons.check_circle,);
        debugPrint('successful');
        Navigator.pushNamedAndRemoveUntil(context,
            ConstructionAdminRoutes.bottomNavBarRoute, (route) => false);
        clear();
      }
      else if(response.statusCode == 400){
        CustomSnackBar.show(
          context: context,
          text: 'Invalid OTP',
          iconData: Icons.error_outline,
          backgroundColor: Colors.white,
        );
        //CustomSnackBar(text: 'Invalid OTP',iconData: Icons.close,color: Colors.red,);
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
    pin.clear();
    cPin.clear();
    otp.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        title: const Text(
          'Change Pin',
          style: TextStyle(
            fontFamily: 'Poppins',
            color: Colors.black,
            fontSize: 21.0,
            fontWeight: FontWeight.w600,
          ),
        ),
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios_new,
            color: Colors.black,
          ),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
          child: Column(
            children: [
              Hero(
                tag: "login",
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15.0),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(30.0),
                    child: Image.asset('images/changePin.png'),
                  ),
                ),
              ),
              Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      const SizedBox(
                        height: 20,
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 30),
                        child: TextFormField(
                          validator: (value) {
                            RegExp regex = RegExp(r'^[0-9]+$');

                            if (value == null ||
                                value.isEmpty) {
                              return 'Enter the OTP';
                            } else if (!regex.hasMatch(value)) {
                              return 'OTP must contain only numeric digits';
                            }
                            return null;
                          },
                          controller: otp,
                          keyboardType: TextInputType.phone,
                          style:
                          const TextStyle(fontFamily: 'Poppins', color: Colors.black),
                          decoration: InputDecoration(
                              contentPadding: const EdgeInsets.symmetric(
                                  horizontal: 20, vertical: 15),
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
                              hintText: "Enter the Otp",
                              hintStyle: const TextStyle(
                                  fontFamily: 'Poppins', color: Colors.black),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(5),
                              )),
                        ),
                      ),
                      const SizedBox(
                        height: 20,
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 30),
                        child: TextFormField(
                          validator: (value) {
                            RegExp regex = RegExp(r'^[a-zA-ZÀ-ÿ]+$');
                            if (value == null ||
                                value.isEmpty ) {
                              return 'Enter the Password';
                            } else if (!regex.hasMatch(value)) {
                              return 'Password must contain only numeric digits';
                            }
                            return null;
                          },
                          keyboardType: TextInputType.number,
                          controller: pin,
                          style: const TextStyle(
                              fontFamily: 'Poppins', color: Colors.black),
                          decoration: InputDecoration(
                            contentPadding: const EdgeInsets.symmetric(
                                horizontal: 20, vertical: 15),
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
                            hintText: "Password",
                            hintStyle: const TextStyle(
                                fontFamily: 'Poppins', color: Colors.black),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(5),
                            ),
                            suffixIcon: IconButton(
                              onPressed: () {
                                setState(() {
                                  _obscureText1 =
                                  !_obscureText1; // Toggle the password visibility
                                });
                              },
                              icon: Icon(
                                _obscureText1
                                    ? Icons.visibility_off
                                    : Icons.visibility,
                                color: Colors.black,
                              ),
                            ),
                          ),
                          obscureText: _obscureText1,
                        ),
                      ),
                      const SizedBox(
                        height: 20,
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 30),
                        child: TextFormField(
                          validator: (value) {
                            RegExp regex = RegExp(r'^[a-zA-ZÀ-ÿ]+$');

                            if (value == null ||
                                value.isEmpty) {
                              return 'Enter the Confirm Password';
                            } else if (!regex.hasMatch(value)) {
                              return 'Confirm Password must contain only numeric digits';
                            }
                            return null;
                          },
                          keyboardType: TextInputType.number,
                          controller: cPin,
                          style: const TextStyle(
                              fontFamily: 'Poppins', color: Colors.black),
                          decoration: InputDecoration(
                            contentPadding: const EdgeInsets.symmetric(
                                horizontal: 20, vertical: 15),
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
                            hintText: "Confirm Password",
                            hintStyle: const TextStyle(
                                fontFamily: 'Poppins', color: Colors.black),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(5),
                            ),
                            suffixIcon: IconButton(
                              onPressed: () {
                                setState(() {
                                  _obscureText =
                                  !_obscureText; // Toggle the password visibility
                                });
                              },
                              icon: Icon(
                                _obscureText
                                    ? Icons.visibility_off
                                    : Icons.visibility,
                                color: Colors.black,
                              ),
                            ),
                          ),
                          obscureText: _obscureText,
                        ),
                      ),
                      const SizedBox(
                        height: 50,
                      ),
                      MaterialButtonDesign(
                          height: 50,
                          width: 300,
                          text: 'Confirm',
                          onTap: () {
                            if(_formKey.currentState!.validate()){
                              if(pin.text == cPin.text){
                                resetPin(pin.text.toString(),otp.text.toString());
                              }
                              else{
                                debugPrint('ddddd');
                                CustomSnackBar.show(
                                  context: context,
                                  text: 'Password and confirmation Password do not match.',
                                  iconData: Icons.error_outline,
                                  backgroundColor: Colors.white,
                                );
                                //const CustomSnackBar(text: 'Password and confirmation Password do not match.',iconData: Icons.close,color: Colors.red,);
                              }
                            }
                          }),
                    ],
                  ))
            ],
          ),
        ),
      ),
    );
  }
}
