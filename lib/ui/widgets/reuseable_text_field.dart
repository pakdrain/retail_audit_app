import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:retail_audit_app/constants/constants.dart';
// ignore: must_be_immutable
class ReusableTextField extends StatelessWidget {
  ReusableTextField(
      {super.key,
      this.controllerField,
      required this.readonly,
      this.hintText,
      this.label,
      this.prefixicon,
      this.sufixicon,
      this.textheight,
      this.maxvalue,
      this.validator,
      this.keybord,
      this.onChanged,
      this.onSaved,
      this.radiusValue,
      this.inputFormatters,this.formatter,this.initial,this.auto});

  String? label;
  String? hintText;
  // ignore: prefer_typing_uninitialized_variables
  var sufixicon;
  var prefixicon;
  bool readonly = true;
  int? maxvalue;
  String? errorText;
  dynamic keybord;
  String? Function(String?)? validator;
  double? textheight;
  double? radiusValue;
  TextEditingController? controllerField;
String? initial;
dynamic auto;
  Function(String)? onChanged;
  Function(String?)? onSaved;
  final List<TextInputFormatter>? inputFormatters;
  final NumberFormat? formatter;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
       // boxShadow: [
        //   BoxShadow(
        //     color: Colors.grey.shade300,
        //     blurRadius: 16,
        //     offset: const Offset(0, 2), // Shadow position
        //   ),
        // ],
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: TextFormField(
        style: TextStyle(height: textheight),
        controller: controllerField,
        readOnly: readonly,
        maxLines: maxvalue,
        validator: validator,
        initialValue:initial,
        keyboardType: keybord,
        onChanged: onChanged,
        onSaved: onSaved,
        autovalidateMode:auto,
        decoration: InputDecoration(
          labelText: label,
          labelStyle: TextStyle(fontFamily: 'avenirMedium.ttf'),
          prefixIcon: prefixicon,
          suffixIcon: sufixicon,
          isDense: true,

          contentPadding:
              const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          floatingLabelStyle:
              const TextStyle(color: ConstColors.black, fontSize: 18),
          hintText: hintText,
          hintStyle: TextStyle(fontFamily: 'avenirMedium.ttf'),

          border: InputBorder.none,
          focusedBorder: InputBorder.none,
          enabledBorder: InputBorder.none,
          errorBorder: InputBorder.none,
          disabledBorder: InputBorder.none,
          // border: OutlineInputBorder(
          //     borderSide: const BorderSide(color: ConstColors.white),
          //     borderRadius: BorderRadius.circular(radiusValue!)),
          // enabledBorder: OutlineInputBorder(
          //     borderSide: const BorderSide(color: Colors.black),
          //     borderRadius: BorderRadius.circular(radiusValue!)),
        ),
      ),
    );
  }
}
