import 'package:flutter/material.dart';

enum SiteLabel {
  none('inventory'),
  raj('Tenkasi'),
  diya('Madurai');

  const SiteLabel(this.label);
  final String label;
}

class BuildSiteDropdown extends StatefulWidget {
  @override
  State<BuildSiteDropdown> createState() => _BuildSiteDropdownState();
}

class _BuildSiteDropdownState extends State<BuildSiteDropdown> {
  SiteLabel? selectedName = SiteLabel.none;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal:40), // Add padding
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(5),
        border: Border.all(color: Colors.black, width: 2),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<SiteLabel>(
          value: selectedName,
          style: const TextStyle(color: Colors.black, fontSize: 18),
          icon: const Icon(
            Icons.keyboard_arrow_down,
            size: 35,
            color: Colors.black,
          ),
          items: SiteLabel.values.map((SiteLabel name) {
            return DropdownMenuItem<SiteLabel>(
              value: name,
              child: Text(
                name.label,
                style: const TextStyle(color: Colors.black),
              ),
            );
          }).toList(),
          onChanged: (SiteLabel? newValue) {
            setState(() {
              selectedName = newValue ?? SiteLabel.none;
            });
          },
        ),
      ),
    );
  }
}
