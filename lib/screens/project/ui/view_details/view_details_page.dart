import 'package:construction_admin/screens/project/ui/view_details/alert_box.dart';
import 'package:construction_admin/widget/appbar_design.dart';
import 'package:construction_admin/widget/card_text_field_design.dart';
import 'package:construction_admin/widget/material_button_design.dart';
import 'package:flutter/material.dart';

class ViewDetailsPage extends StatefulWidget {
  const ViewDetailsPage({super.key});

  @override
  State<ViewDetailsPage> createState() => _ViewDetailsPageState();
}

class _ViewDetailsPageState extends State<ViewDetailsPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const AppBarDesign(
        text: 'View Project',
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _headingText('Start Date'),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 0.0),
                child: SizedBox(
                  width: 400,
                  child: CardTextField(
                    readonly: false,
                    hintText: 'June 22, 2024',
                    keyboardType: TextInputType.streetAddress,
                    validatorText: 'Enter your Address ',
                  ),
                ),
              ),
              const SizedBox(
                height: 20,
              ),
              _headingText('End Date'),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 0.0),
                child: SizedBox(
                  width: 400,
                  child: CardTextField(
                    readonly: false,
                    hintText: 'June 22, 2024',
                    keyboardType: TextInputType.streetAddress,
                    validatorText: 'Enter your Address ',
                  ),
                ),
              ),
              const SizedBox(
                height: 20,
              ),
              _headingText('Client Name'),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 0.0),
                child: SizedBox(
                  width: 400,
                  child: CardTextField(
                    readonly: false,
                    hintText: 'client 1',
                    keyboardType: TextInputType.streetAddress,
                    validatorText: 'Enter your Address ',
                  ),
                ),
              ),
              const SizedBox(
                height: 20,
              ),
              _headingText('Contact No'),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 0.0),
                child: SizedBox(
                  width: 400,
                  child: CardTextField(
                    readonly: false,
                    hintText: '7657587568678',
                    keyboardType: TextInputType.streetAddress,
                    validatorText: 'Enter your Address ',
                  ),
                ),
              ),
              const SizedBox(
                height: 20,
              ),
              _headingText('Project Name'),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 0.0),
                child: SizedBox(
                  width: 400,
                  child: CardTextField(
                    readonly: false,
                    hintText: 'Shop Building',
                    keyboardType: TextInputType.streetAddress,
                    validatorText: 'Enter your Address ',
                  ),
                ),
              ),
              const SizedBox(
                height: 20,
              ),
              _headingText('Site Location'),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 0.0),
                child: SizedBox(
                  width: 400,
                  child: CardTextField(
                    readonly: false,
                    hintText: 'tenkasi',
                    keyboardType: TextInputType.streetAddress,
                    validatorText: 'Enter your Address ',
                  ),
                ),
              ),
              const SizedBox(
                height: 20,
              ),
              _headingText('Engineer Name'),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 0.0),
                child: SizedBox(
                  width: 400,
                  child: CardTextField(
                    readonly: false,
                    hintText: 'Selvi',
                    keyboardType: TextInputType.streetAddress,
                    validatorText: 'Enter your Address ',
                  ),
                ),
              ),
              const SizedBox(
                height: 20,
              ),
              _headingText('Category'),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 0.0),
                child: SizedBox(
                  width: 400,
                  child: CardTextField(
                    readonly: false,
                    hintText: 'ADMIN',
                    keyboardType: TextInputType.streetAddress,
                    validatorText: 'Enter your Address ',
                  ),
                ),
              ),
              const SizedBox(
                height: 20,
              ),
              _headingText('Estimation'),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 0.0),
                child: SizedBox(
                  width: 400,
                  child: CardTextField(
                    readonly: false,
                    hintText: '657567.00',
                    keyboardType: TextInputType.streetAddress,
                    validatorText: 'Enter your Address ',
                  ),
                ),
              ),
              const SizedBox(
                height: 20,
              ),
              _headingText('Priority'),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 0.0),
                child: SizedBox(
                  width: 400,
                  child: CardTextField(
                    readonly: false,
                    hintText: 'high',
                    keyboardType: TextInputType.streetAddress,
                    validatorText: 'Enter your Address ',
                  ),
                ),
              ),
              const SizedBox(
                height: 20,
              ),
              _headingText('Description'),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 0.0),
                child: SizedBox(
                  width: 400,
                  child: CardTextField(
                    readonly: false,
                    keyboardType: TextInputType.streetAddress,
                    validatorText: 'Enter your Address ',
                  ),
                ),
              ),
              const SizedBox(
                height: 20,
              ),
              _headingText('Terms & Conditions'),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 0.0),
                child: SizedBox(
                  width: 400,
                  child: CardTextField(
                    readonly: false,
                    keyboardType: TextInputType.streetAddress,
                    validatorText: 'Enter your Address ',
                  ),
                ),
              ),
              const SizedBox(
                height: 20,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    children: [
                      _headingText('Model Design'),
                      const SizedBox(
                        height: 10,
                      ),
                      InkWell(
                        onTap: (){
                          ImageAlertBox.showModelDesignImage(context);
                        },
                        child: Image.asset(
                          'images/model.png',
                          height: 80,
                          width: 170,
                        ),
                      )
                    ],
                  ),
                  Column(
                    children: [
                      _headingText('Aggeaments'),
                      const SizedBox(
                        height: 10,
                      ),
                      InkWell(
                        onTap: (){
                          ImageAlertBox.showAggeamentsImage(context);
                        },
                        child: Image.asset(
                          'images/aggeaments.png',
                          height: 80,
                          width: 200,
                        ),
                      )
                    ],
                  )
                ],
              ),
              const SizedBox(
                height: 40,
              ),
              Center(
                  child: MaterialButtonDesign(
                      height: 20, width: 150, text: 'Payment', onTap: () {}))
            ],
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
}
