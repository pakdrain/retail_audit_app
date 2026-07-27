import 'package:flutter/material.dart';

import '../../constants/constants.dart';
class MyIconButton extends StatelessWidget {
  MyIconButton(
      {this.isLoading,
        required this.onPressed,
        this.title,
        required this.icon,
        this.titleColor,
        this.backGroundColor,
        this.iconColor,
        this.padding,
        this.iconSize,
        super.key});

  void Function() onPressed;
  IconData? icon;
  String? title;
  Color? backGroundColor;
  Color? iconColor;
  Color? titleColor;
  double? iconSize;
  double? padding;
  bool? isLoading;

  @override
  Widget build(BuildContext context) {
    bool loading = isLoading ?? false;
    return SizedBox(
      child: Column(
        children: [
          Stack(
            children: [
              IconButton(
                style: TextButton.styleFrom(
                  backgroundColor: backGroundColor,
                  padding: EdgeInsets.all(padding ?? 4),
                  shape: const RoundedRectangleBorder(
                    borderRadius: BorderRadius.all(
                      Radius.circular(50),
                    ),
                  ),
                ),
                onPressed: onPressed,
                icon: !loading
                    ? Icon(icon, color: iconColor, size: 30)
                    : const SizedBox(
                  height: 30,
                  width: 30,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: ConstColors.purpleColor,
                  ),
                ),
              ),
            ],
          ),
          title != null
              ? Padding(
            padding: const EdgeInsets.all(4.0),
            child: Text(
              title!,
              style: TextStyle(fontSize: 11,
                fontWeight: FontWeight.w500,
                color: ConstColors.white,),
            ),
          )
              : const SizedBox.shrink(),
        ],
      ),
    );
  }
}