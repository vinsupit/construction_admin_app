import 'package:flutter/material.dart';

enum NameLabel {
  none('Inventory'),
  raj('Raj'),
  diya('Diya'),
  deva('Deva'),
  yuva('Yuva');

  const NameLabel(this.label);
  final String label;
}

NameLabel? selectedName = NameLabel.none;

class BuildTypeDropdown extends StatefulWidget {
  @override
  State<BuildTypeDropdown> createState() => _BuildTypeDropdownState();
}

class _BuildTypeDropdownState extends State<BuildTypeDropdown> {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 130), // Add padding
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(5),
        border: Border.all(color: Colors.black, width: 2),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<NameLabel>(
          value: selectedName,
          style: const TextStyle(color: Colors.black, fontSize: 18),
          icon: const Icon(
            Icons.keyboard_arrow_down,
            size: 35,
            color: Colors.black,
          ),
          items: NameLabel.values.map((NameLabel name) {
            return DropdownMenuItem<NameLabel>(
              value: name,
              child: Text(
                name.label,
                style: const TextStyle(color: Colors.black),
              ),
            );
          }).toList(),
          onChanged: (NameLabel? newValue) {
            setState(() {
              selectedName = newValue ?? NameLabel.none;
            });
            // Perform additional actions here if needed
          },
        ),
      ),
    );
  }
}


