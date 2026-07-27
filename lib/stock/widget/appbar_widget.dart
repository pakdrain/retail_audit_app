import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'colors.dart';
class CustomStocktakeAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title1;
 CustomStocktakeAppBar({super.key, required this.title1,});
  @override
  Size get preferredSize => const Size.fromHeight(40);
  @override
  Widget build(BuildContext context) {
    return AppBar(
      toolbarHeight: 40,
      leading: IconButton(
        onPressed: () {
          Navigator.pop(context);
        },
        icon: const Icon(
          Icons.arrow_back_ios_new_outlined,
          size: 15,
        ),
      ),
      automaticallyImplyLeading: false,
      iconTheme: const IconThemeData(color: Colors.white),
      backgroundColor: ConstColors.greenColor,
      elevation: 0.0,
      title:  Text(
        title1,
        style: TextStyle(
          color: ConstColors.white,
          fontSize: 16,
          fontWeight: FontWeight.w700,
          fontFamily: 'avenirMedium.ttf',
        ),
      ),
    );
  }
}


class ShowToast {
  static msg(String msg, {Toast? duration}) {
    return Fluttertoast.showToast(
      //  backgroundColor: Colors.red,
      msg: msg,
      toastLength: duration ?? Toast.LENGTH_LONG,
      gravity: ToastGravity.BOTTOM,
      timeInSecForIosWeb:
      duration == Toast.LENGTH_LONG ? 5 : 5,

      fontSize: 16.0,
    );
  }
}