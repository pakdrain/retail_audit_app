import 'package:flutter/cupertino.dart';
import 'colors.dart';

class MyTextStyles {
  static const extraSmallText = TextStyle(
    fontSize: 11,
    fontWeight: FontWeight.w500,
    color: ConstColors.white,
    // fontFamily: 'Lato Thin',
  );
  static const smallText = TextStyle(
    fontSize: 10,
    fontWeight: FontWeight.w500,
    color: ConstColors.white,
    fontFamily: "AssistantMEDIUM",
  );
  static const mediumText = TextStyle(
    fontSize: 12.5,
    fontWeight: FontWeight.w500,
    color: ConstColors.white,
    fontFamily: "AssistantMEDIUM",
  );
  static const mediumText1 = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w500,
    color: ConstColors.white,
    fontFamily: "AssistantBOLD",

    overflow: TextOverflow.ellipsis,
  );

  static const largeText = TextStyle(
    fontSize: 15,
    fontWeight: FontWeight.w400,
    color: ConstColors.white,
    fontFamily: "BebasNeue",
  );
  static const extraLargeTextl = TextStyle(
    fontSize: 33,
    fontFamily: "BebasNeue",
    fontWeight: FontWeight.w400,
    color: ConstColors.white,

    // fontFamily: 'Madimi One',
  );
  static const extraLargeText = TextStyle(
    fontSize: 33,
    fontFamily: "AssistantBOLD",
    fontWeight: FontWeight.w400,
    color: ConstColors.white,

    // fontFamily: 'Madimi One',
  );
}