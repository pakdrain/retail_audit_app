import 'package:flutter/material.dart';
import 'package:retail_audit_app/constants/constants.dart';

// ignore: must_be_immutable
class ReusableButtons extends StatelessWidget {
  ReusableButtons(
      {super.key, required this.onPressed, this.icon, this.name, this.colors});
  String? name;
  Widget? icon;
  dynamic colors;
  void Function()? onPressed;
  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        padding: const EdgeInsets.fromLTRB(6, 3, 0, 3),
        shape:RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)
        ),
        side: BorderSide(color: Colors.white,width: 3),
      backgroundColor: ConstColors.yellowColor,
      //  backgroundColor: colors, // Background color
      ),
      onPressed: onPressed,
     // icon: icon!,
     // label:
      child :Text(
        name!,
        style: const TextStyle(color: ConstColors.black, fontSize: 18,fontFamily: 'avenirMedium.ttf'),
      ),
    );
  }
}
