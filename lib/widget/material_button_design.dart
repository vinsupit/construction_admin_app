import 'package:flutter/material.dart';

class MaterialButtonDesign extends StatelessWidget {
  final double height;
  final double width;
  final String text;
  final double? size;
  final List<Color>? gradientColors;
  final bool? loading;
  final void Function() onTap;
  final IconData? prefixIcon; // Add a new parameter for the prefix icon

  const MaterialButtonDesign({
    Key? key,
    this.gradientColors,
    this.size,
    required this.height,
    required this.width,
    required this.text,
    required this.onTap,
    this.loading,
    this.prefixIcon, // Initialize the new parameter
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return loading ?? false
        ? const Center(child: CircularProgressIndicator())
        : DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15.0),
        gradient: LinearGradient(
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
          colors: gradientColors ??
              [const Color(0XFF16085c), const Color(0xFF000C1F)],
        ),
      ),
      child: MaterialButton(
        onPressed: onTap,
        height: height,
        minWidth: width,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15.0),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (prefixIcon != null) ...[
              Icon(prefixIcon, color: Colors.white, size: 25.00 ?? 20.0),
              const SizedBox(width: 8), // Space between icon and text
            ],
            Text(
              text,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontFamily: 'Roboto',
                fontWeight: FontWeight.w600,
                fontSize: size ?? 18.0,
                color: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
