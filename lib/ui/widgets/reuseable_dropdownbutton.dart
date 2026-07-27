import 'package:flutter/material.dart';
import 'package:retail_audit_app/constants/constants.dart';

// ignore: must_be_immutable
class ReusableDropDownField extends StatefulWidget {
  ReusableDropDownField({
    required this.dropDownValue,
    required this.dropDownList,
    required this.onChange,
    this.hintText,
    this.label,
    super.key,
    //required List<String> dropDownLists,
  });

  List<String> dropDownList = [];
  void Function(dynamic)? onChange;
  dynamic dropDownValue = '';
  String? hintText;
  String? label;
  String? height;
  int? width;

  @override
  State<ReusableDropDownField> createState() => _ReusableDropDownFieldState();
}

class _ReusableDropDownFieldState extends State<ReusableDropDownField> {
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        // boxShadow: [
        //   BoxShadow(
        //     color: Colors.grey.shade300,
        //     blurRadius: 16,
        //     offset: const Offset(0, 2),
        //   ),
        // ],
        //color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: DropdownButtonFormField<String>(
          iconSize: 22,
          decoration: InputDecoration(
            contentPadding:
                const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
            hintText: widget.hintText,
            label: Text("${widget.label}"),
            filled: true,
            fillColor: Colors.white,
            border: InputBorder.none,
            focusedBorder: InputBorder.none,
            enabledBorder: InputBorder.none,
            errorBorder: InputBorder.none,
            disabledBorder: InputBorder.none,
            floatingLabelStyle: const TextStyle(
                color: ConstColors.black,
                fontSize: 16,
                fontFamily: 'avenirMedium.ttf'),
          ),
          value: widget.dropDownValue,
          onChanged: widget.onChange,
          items:
              widget.dropDownList.map<DropdownMenuItem<String>>((String value) {
            return DropdownMenuItem<String>(
              value: value,
              child: Text(value),
            );
          }).toList(),
        ),
      ),
    );
  }
}

class ReusableDropDownField1 extends StatefulWidget {
  ReusableDropDownField1({
    required this.dropDownValue,
    required this.dropDownList,
    required this.onChange,
    this.hintText,
    this.label,
    this.height = 50,
    this.width = 0.76,
    super.key,
  });

  List<String> dropDownList = [];
  void Function(dynamic)? onChange;
  dynamic dropDownValue = '';
  String? hintText;
  String? label;
  double? height;
  double? width;

  @override
  State<ReusableDropDownField1> createState() => _ReusableDropDownField1State();
}

class _ReusableDropDownField1State extends State<ReusableDropDownField1> {
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: DropdownButtonFormField<String>(
        iconSize: 25,
        decoration: InputDecoration(
          contentPadding:
              const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
          hintText: widget.hintText,
          label: Text(widget.label ?? ''),
          filled: true,
          fillColor: Colors.white,
          border: InputBorder.none,
          floatingLabelStyle: const TextStyle(
            color: Colors.black,
            fontSize: 18,
          ),
        ),
        value: widget.dropDownValue,
        onChanged: widget.onChange,
        items:
            widget.dropDownList.map<DropdownMenuItem<String>>((String value) {
          return DropdownMenuItem<String>(
            value: value,
            child: SizedBox(
              width: size.width * (widget.width ?? 0.76),
              height: widget.height,
              child: Text(value),
            ),
          );
        }).toList(),
      ),
    );
  }
}
