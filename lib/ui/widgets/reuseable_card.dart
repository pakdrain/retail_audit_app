import 'package:flutter/material.dart';
import 'package:retail_audit_app/constants/constants.dart';

// ignore: must_be_immutable
class ResuableCards extends StatelessWidget {
  ResuableCards({this.text, this.data, super.key});
  String? text;
  String? data;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 100,
      child: Card(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        color: ConstColors.greenColor,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Align(
                alignment: Alignment.topLeft,
                child: Text(
                  text!,
                  style:
                      const TextStyle(fontSize: 20,fontFamily: 'avenirMedium', color: ConstColors.white),
                ),
              ),
            ),
            const SizedBox(height: 8),
            Text(data!,
                style: const TextStyle(fontSize: 20,fontFamily: 'avenirMedium', color: ConstColors.white)),
          ],
        ),
      ),
    );
  }
}
