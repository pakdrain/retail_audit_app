import 'package:flutter/material.dart';

import '../../constants/constants.dart';




class ReusableTextField extends StatelessWidget {
  ReusableTextField({
    this.textDirection,
    this.controller,
    this.onChanged,
    this.title,
    this.label,
    this.prefixIcon,
    this.maxLines,
    this.minLines,
    this.keyBoardType,
    this.isEnable,
    this.onTap,
    this.onFieldSubmitted,
    this.focusNode,
    required this.isReadonly,
    this.validator,
    this.suffixIcon,
    this.disableBorder,
    this.width,
    this.height,
    this.decoration,
    super.key,
  });

  TextDirection? textDirection;
  TextEditingController? controller;
  void Function(String)? onChanged;
  void Function(String)? onFieldSubmitted;
  void Function()? onTap;
  String? Function(String?)? validator;
  String? label;
  String? title;
  IconData? prefixIcon;
  Widget? suffixIcon;
  bool? isEnable;
  FocusNode? focusNode;
  bool? disableBorder;
  int? maxLines;
  int? minLines;
  double? width;
  double? height;
  bool isReadonly;
  TextInputType? keyBoardType;
  InputDecoration? decoration;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (label != null)
          ConstrainedBox(
            constraints: BoxConstraints(
              maxHeight: 24.0, // Max height for the widget
              maxWidth: double.infinity, // Max width for the widget
            ),
            child: Text(
              label!,
              style: TextStyle(
                color: Colors.grey[800],
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

        Container(
          width: width,
          height: height,
          child: TextFormField(
            textAlign: TextAlign.center,
            readOnly: isReadonly,
            key: key,
            enabled: isEnable,
            focusNode: focusNode,
            validator: validator,
            controller: controller,
            onChanged: onChanged,
            minLines: minLines,
            onFieldSubmitted: onFieldSubmitted,
            maxLines: maxLines,
            keyboardType: keyBoardType,
            style: const TextStyle(
              // fontFamily: 'Cairo',
              color: Colors.black,
              fontSize: 12,
            ),

            decoration:
            InputDecoration(
                floatingLabelBehavior: FloatingLabelBehavior.never,
                filled: true,
                isDense: true,
                suffixIcon: suffixIcon,
                contentPadding: const EdgeInsets.only(top: 12),
                // contentPadding: const EdgeInsets.all(0.0),
                // errorStyle: const TextStyle(
                //   // fontFamily: 'Cairo',
                //   color: Colors.red,
                //   fontSize: 14,
                // ),
                fillColor: Colors.white,
                // filled: true,
                // labelText: label,
                // hintText: label,
                label: Text(
                  label ?? '',
                  style: TextStyle(color: Colors.black.withOpacity(0.6)),
                ),
                labelStyle: TextStyle(
                  color: Colors.grey[400],
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
                // focusedBorder: InputBorder.none,
                focusColor: Color(0xffffff),

                border: OutlineInputBorder(
                    borderSide: BorderSide(color: ConstColors.black,width: 1.0)
                )
              //   border: OutlineInputBorder(
              // )
              // border: const OutlineInputBorder(
              // //   borderRadius: BorderRadius.all(
              // //     Radius.circular(8.0),
              // //
              // //   ),
              // //   borderSide: BorderSide(
              // //     color: ConstColors.white,
              // //     width: 1.0,
              // //   ),
              // ),
              // enabledBorder: disableBorder == true
              //     ? OutlineInputBorder(
              //     borderRadius: BorderRadius.circular(10)
              // )
              //     : const OutlineInputBorder(
              //         borderRadius: BorderRadius.all(Radius.circular(8.0)),
              //         borderSide: BorderSide(color: Colors.black54, width: 1),
              //       ),
              // disabledBorder: disableBorder == true
              //     ? const OutlineInputBorder(borderSide: BorderSide.none)
              //     : const OutlineInputBorder(
              //         borderRadius: BorderRadius.all(Radius.circular(8.0)),
              //         borderSide: BorderSide(color: Colors.black54, width: 1),
              //       ),
              // errorBorder: const OutlineInputBorder(
              //   borderRadius: BorderRadius.all(Radius.circular(8.0)),
              //   borderSide: BorderSide(color: Colors.red, width: 1),
              // ),
              // enabled: true,
              // focusedBorder: disableBorder == true
              //     ? const OutlineInputBorder(borderSide: BorderSide.none)
              //     : const OutlineInputBorder(
              //         borderRadius: BorderRadius.all(Radius.circular(8.0)),
              //         borderSide: BorderSide(color: ConstColors.grey, width: 1),
              //       ),
            ),
          ),
        ),
      ],
    );
  }
}