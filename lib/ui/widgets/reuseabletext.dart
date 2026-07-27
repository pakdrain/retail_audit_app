import 'package:flutter/material.dart';

// ignore: must_be_immutable
class ResuableText extends StatelessWidget {
  ResuableText({this.hintText, this.dataText, super.key});
  dynamic hintText;
  dynamic dataText;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 45,
      width: MediaQuery.of(context).size.width * 0.43,
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade300,
            blurRadius: 16,
            offset: const Offset(0, 2), // Shadow position
          ),
        ],
        color: Colors.white,
        // border: Border.all(color: Colors.black54),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            hintText,
            style: const TextStyle(fontSize: 16,fontFamily: 'avenirMedium',),
          ),
          const SizedBox(height: 5),
          Text(dataText,style: TextStyle(fontFamily: 'avenirMedium',),),
        ],
      ),
    );
  }
}
