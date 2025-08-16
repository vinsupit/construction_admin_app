// import 'package:flutter/material.dart';
//
// class CustomSnackBar extends StatelessWidget {
//   final String text;
//   final IconData? iconData;
//   final Color? color;
//   const CustomSnackBar({super.key, required this.text, this.iconData, this.color});
//
//   @override
//   Widget build(BuildContext context) {
//     return const SizedBox.shrink();
//   }
//
//   void show(BuildContext context) {
//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(
//         content: SizedBox(
//           width: MediaQuery.of(context).size.width * 0.8,
//           child: Row(
//             children: [
//               Icon(iconData, color: color ?? Colors.green),
//               const SizedBox(
//                 width: 10.0,
//               ),
//               Flexible(
//                 child: Text(
//                   text,
//                   style: const TextStyle(color:  Colors.black),
//                 ),
//               ),
//             ],
//           ),
//         ),
//         backgroundColor: Colors.white70,
//         duration: const Duration(seconds: 2),
//         behavior: SnackBarBehavior.floating,
//         shape: RoundedRectangleBorder(
//           borderRadius: BorderRadius.circular(10),
//           side: const BorderSide(color: Colors.white, width: 1),
//         ), // Rounded corners
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';

class CustomSnackBar extends StatelessWidget {
  final String text;
  final IconData? iconData;
  final Color textColor;
  final Color backgroundColor;
  final Duration duration;
  final SnackBarAction? action;

  const CustomSnackBar({
    Key? key,
    required this.text,
    this.iconData,
    this.textColor = Colors.white,
    this.backgroundColor = Colors.red,
    this.duration = const Duration(seconds: 2),
    this.action,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox.shrink(); // Placeholder widget
  }

  static void show({
    required BuildContext context,
    required String text,
    IconData? iconData,
    Color textColor = Colors.black,
    Color backgroundColor = Colors.red,
    Duration duration = const Duration(seconds: 2),
    SnackBarAction? action,
  }) {
    final snackBar = SnackBar(
      content: Row(
        children: <Widget>[
          if (iconData != null) Icon(iconData, color: textColor),
          if (iconData != null) const SizedBox(width: 8),
          Expanded(
            child: Text(
              text,
              style: TextStyle(color: textColor, fontSize: 18),
            ),
          ),
        ],
      ),
      backgroundColor: Colors.white70,
      duration: duration,
      behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
          side: const BorderSide(color: Colors.white, width: 1),
        ), // R

    );

    ScaffoldMessenger.of(context).showSnackBar(snackBar);
  }
}