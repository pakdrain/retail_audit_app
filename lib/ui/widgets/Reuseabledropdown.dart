import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';

class ReusableDropDownField extends StatelessWidget {
  final String? dropDownValue;
  final List<String> dropDownList;
  final String label;
  final Function(String?) onChange;

  const ReusableDropDownField({
    Key? key,
    required this.dropDownValue,
    required this.dropDownList,
    required this.label,
    required this.onChange,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 5),
        DropdownButtonHideUnderline(
          child: DropdownButton2<String>(
            isExpanded: true,
            hint: Text(
              "Select $label",
              style: const TextStyle(fontSize: 14),
            ),
            value: dropDownValue,
            onChanged: (newValue) => onChange(newValue),
            items: dropDownList
                .map((item) => DropdownMenuItem<String>(
              value: item,
              child: Text(
                item,
                overflow: TextOverflow.ellipsis,
              ),
            ))
                .toList(),
            buttonStyleData: ButtonStyleData(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(5),
                border: Border.all(color: Colors.grey),
                color: Colors.white,
              ),
            ),
            dropdownStyleData: DropdownStyleData(
              maxHeight: 300,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(5),
                color: Colors.white,
              ),
            ),
            iconStyleData: const IconStyleData(
              icon: Icon(Icons.arrow_drop_down, size: 24),
            ),
          ),
        ),
      ],
    );
  }
}
