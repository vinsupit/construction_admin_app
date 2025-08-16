import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:construction_admin/const.dart';
import 'package:construction_admin/routes/routes.dart';
import 'package:construction_admin/widget/material_button_design.dart';
import 'package:construction_admin/widget/snackbar.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({Key? key}) : super(key: key);

  @override
  _LoginPageState createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  bool _obscureText = true;
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  TextEditingController phone = TextEditingController();
  TextEditingController password = TextEditingController();

  @override
  void initState() {
    super.initState();
   checkLoginStatus();
  }

  Future<void> checkLoginStatus() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    bool loggedIn = (prefs.getString('authToken') ?? "").isNotEmpty;
    if (loggedIn) {
      Navigator.pushReplacementNamed(context, ConstructionAdminRoutes.pinRoute);
    }
  }

  void login() async {
    try {
      Response response = await post(
        Uri.parse('$baseUrl/auth/login/'),
        body: {
          'phone_number': phone.text,
          'password': password.text,
        },
      );
      if (response.statusCode == 200) {
        var data = jsonDecode(response.body);
        SharedPreferences prefs = await SharedPreferences.getInstance();
        prefs.setString('authToken', data['token']);
        CustomSnackBar.show(
          context: context,
          text: 'Login Successfully.',
          iconData: Icons.check_circle,
          backgroundColor: Colors.white,
        );
        //const CustomSnackBar(text: 'Login Successfully.', iconData: Icons.check_circle).show(context);
        Navigator.pushReplacementNamed(context, ConstructionAdminRoutes.pinRoute);
      } else if (response.statusCode == 401) {
        CustomSnackBar.show(
          context: context,
          text: 'Invalid credentials.',
          iconData: Icons.error_outline,
          backgroundColor: Colors.white,
        );
       // const CustomSnackBar(text: 'Invalid credentials.', iconData: Icons.close, color: Colors.red).show(context);
      } else if (response.statusCode == 404) {
        CustomSnackBar.show(
          context: context,
          text: 'Enter Correct Mobile No.',
          iconData: Icons.error_outline,
          backgroundColor: Colors.white,
        );
       // const CustomSnackBar(text: 'Enter Correct Mobile No.', iconData: Icons.close, color: Colors.red).show(context);
      } else {
        debugPrint('Failed to post data: ${response.statusCode}');
      }
    } catch (e) {
      debugPrint('Error: $e');
      CustomSnackBar.show(
        context: context,
        text: 'Error',
        iconData: Icons.error_outline,
        backgroundColor: Colors.white,
      );
      //const CustomSnackBar(text: 'Error', iconData: Icons.close, color: Colors.red).show(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SingleChildScrollView(
          child: Column(
            children: [
              const SizedBox(height: 30),
              Image.asset('images/login.png', height: 260, width: 390),
              const SizedBox(height: 10),
              const Text('Welcome', style: TextStyle(fontFamily: 'Poppins', color: Color.fromARGB(255, 18, 19, 83), fontWeight: FontWeight.bold, fontSize: 48)),
              const Text('Sign in to continue', style: TextStyle(fontFamily: 'Poppins', color: Color.fromARGB(255, 18, 19, 83), fontWeight: FontWeight.w300, fontSize: 20)),
              const SizedBox(height: 30),
              Form(
                key: _formKey,
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 30),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      TextFormField(
                        controller: phone,
                        keyboardType: TextInputType.phone,
                        decoration: InputDecoration(
                          contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                          enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(5), borderSide: const BorderSide(color: Colors.black)),
                          focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(5), borderSide: const BorderSide(color: Colors.black)),
                          hintText: "Mobile No",
                          hintStyle: const TextStyle(fontFamily: 'Poppins', color: Colors.black),
                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(5)),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty || value.length != 10 || !RegExp(r'^[0-9]+$').hasMatch(value)) {
                            return 'Enter a valid 10 digit mobile number';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 20),
                      TextFormField(
                        controller: password,
                        keyboardType: TextInputType.text,
                        decoration: InputDecoration(
                          contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                          enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(5), borderSide: const BorderSide(color: Colors.black)),
                          focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(5), borderSide: const BorderSide(color: Colors.black)),
                          hintText: "Password",
                          hintStyle: const TextStyle(fontFamily: 'Poppins', color: Colors.black),
                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(5)),
                          suffixIcon: IconButton(
                            onPressed: () {
                              setState(() {
                                _obscureText = !_obscureText;
                              });
                            },
                            icon: Icon(_obscureText ? Icons.visibility_off : Icons.visibility, color: Colors.black),
                          ),
                        ),
                        obscureText: _obscureText,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Enter your password';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 20),
                      Align(
                        alignment: Alignment.centerRight,
                        child: TextButton(
                          onPressed: () {
                            Navigator.pushNamed(context, ConstructionAdminRoutes.passwordMobileNoRoute);
                          },
                          child: const Text('Forgot Password', style: TextStyle(fontFamily: 'Poppins', color: Colors.deepOrange, fontSize: 15)),
                        ),
                      ),
                      const SizedBox(height: 20),
                      MaterialButtonDesign(
                        height: 50,
                        width: double.infinity,
                        text: 'Login',
                        onTap: () {
                          if (_formKey.currentState!.validate()) {
                            login();
                          }
                        },
                      ),
                      const SizedBox(height: 40),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Image.asset('images/logo.png', height: 11, width: 11),
                          const SizedBox(width: 6),
                          const Text("Powered by Vinsup", style: TextStyle(fontFamily: 'Poppins', fontSize: 9, fontWeight: FontWeight.bold, color: Colors.black)),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
