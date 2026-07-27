import 'package:flutter/material.dart';
import 'package:retail_audit_app/constants/constants.dart';
import 'package:retail_audit_app/ui/widgets/scan_widget.dart';
import 'package:retail_audit_app/ui/widgets/scancheckit.dart';

// ignore: must_be_immutable
class ResuableContainer extends StatelessWidget {
  ResuableContainer({this.title, super.key});
  String? title;
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return  Container(
                  decoration:  BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                   //border: Border.all(width: 3,color: ConstColors.white),
                   // borderRadius: BorderRadius.only(bottomRight: Radius.circular(20),topRight: Radius.circular(0),topLeft: Radius.circular(30)),
                    color: ConstColors.yellowColor,
                  ),
                  height: 40,
                  width: size.width * 1,
    child: Align(
                      alignment: Alignment.center,
                      child: Text(
                        title!,
                        style: const TextStyle(color: Colors.black, fontSize: 18),
                      ),)
                );

  }
}

class ResuableContainer1 extends StatelessWidget {
  ResuableContainer1({
    this.title,
    this.showScanIcon = false,
    this.customerId,   // 👈 new parameter
    super.key, this.customername,
  });

  final String? title;
  final bool showScanIcon;
  final int? customerId;
  final String? customername;
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return GestureDetector(
      onTap: showScanIcon
          ? () {
        print('Customer check it ID: $customerId');
        // 👇 Pass customerId when navigating
        AppNav.push(
          context,
          page: LogComplaint(
            customerId: customerId ?? 0, // fallback to 0
            customername: customername ?? '',

          ),
        );
      }
          : null,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          color: ConstColors.yellowColor,
        ),
        height: 40,
        width: size.width,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            Text(
              title ?? '',
              style: const TextStyle(color: Colors.black, fontSize: 18),
            ),
            if (showScanIcon)
              const Icon(Icons.qr_code_2_sharp, color: Colors.black),
          ],
        ),
      ),
    );
  }
}
