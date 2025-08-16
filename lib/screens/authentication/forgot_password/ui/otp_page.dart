import 'package:construction_admin/routes/routes.dart';
import 'package:construction_admin/widget/material_button_design.dart';
import 'package:flutter/material.dart';

class OtpPage extends StatefulWidget {
  const OtpPage({super.key});

  @override
  State<OtpPage> createState() => _OtpPageState();
}

class _OtpPageState extends State<OtpPage> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  TextEditingController otp = TextEditingController();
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
                    child: Image.asset('images/otp.png'),
                  ),
                ),
              ),
              const Padding(
                padding: EdgeInsets.all(30.0),
                child: Text(
                  'Please enter the OTP sent to your Mobile Number',
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    color: Colors.black,
                    fontWeight: FontWeight.w600,
                    fontSize: 16.0,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
              const SizedBox(
                height: 20,
              ),
              Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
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
                          controller: otp,
                          keyboardType: TextInputType.phone,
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
                              hintText: "Enter the otp",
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
                          height: 30,
                          width: 300,
                          text: 'Verify',
                          onTap: () {
                            Navigator.pushReplacementNamed(
                                context, ConstructionAdminRoutes.changePasswordRoute);
                          })
                    ],
                  ))
            ],
          ),
        ),
      ),
    );
  }
}
