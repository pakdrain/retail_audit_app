import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:retail_audit_app/constants/constants.dart';

class MyAlertDialogues {
  static simpleCupertinoDialogue(
      {required BuildContext context,
        required String title,
        String? cancel,
        String? yes,
        TextEditingController? controller,
        void Function()? onYes}) {
    return showCupertinoDialog(
      context: context,
      builder: (_) {
        return CupertinoAlertDialog(
          title: Text(
            title,
            style:TextStyle(color: ConstColors.black),
          ),
          content: controller != null
              ? Material(
            child: Padding(
              padding: const EdgeInsets.all(4.0),
              child: TextFormField(
                controller: controller,
                style: TextStyle(color: ConstColors.black),
                maxLines: 20,
                minLines: 6,
                decoration: InputDecoration(
                  hintText: 'He wants to go to the retail customer for a stock take.',
                  hintStyle: TextStyle(color: ConstColors.greyColor),
                ),
              ),
            ),
          )
              : const SizedBox.shrink(),
          actions: [
            CupertinoDialogAction(
              child: Text(
                cancel ?? 'No',
                style: TextStyle(color: ConstColors.greyColor2),
              ),
              onPressed: () {
                Navigator.pop(context);
              },
            ),
            CupertinoDialogAction(
              onPressed: onYes,
              child: Text(
                yes ?? 'Yes',
                style:TextStyle(color: ConstColors.redColor),
              ),
            ),
          ],
        );
      },
    );
  }
}