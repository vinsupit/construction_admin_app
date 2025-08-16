import 'package:flutter/material.dart';


class ImageAlertBox{
  static void showModelDesignImage(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          shape: const RoundedRectangleBorder(),
          title: const Text('Model design'),
          content: SingleChildScrollView(
            child: SizedBox(
                width: double.maxFinite,
                child: Image.asset('images/model.png')

            ),
          ),
          actions: [
            ElevatedButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              style: ElevatedButton.styleFrom(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(5),
                  ),
                  backgroundColor: const Color.fromARGB(255, 18, 19, 82)),
              child: const Text(
                'Close',
                style: TextStyle(
                    color: Colors.white,
                    fontFamily: 'Poppins',
                    fontSize: 15,
                    fontWeight: FontWeight.w800),
              ),
            )
          ],
        );
      },
    );
  }
  static void showAggeamentsImage(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          shape: const RoundedRectangleBorder(),
          title: const Text('Aggeaments'),
          content: SingleChildScrollView(
            child: SizedBox(
                width: double.maxFinite,
                child: Image.asset('images/aggeaments.png')

            ),
          ),
          actions: [
            ElevatedButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              style: ElevatedButton.styleFrom(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(5),
                  ),
                  backgroundColor: const Color.fromARGB(255, 18, 19, 82)),
              child: const Text(
                'Close',
                style: TextStyle(
                    color: Colors.white,
                    fontFamily: 'Poppins',
                    fontSize: 15,
                    fontWeight: FontWeight.w800),
              ),
            )
          ],
        );
      },
    );
  }
}