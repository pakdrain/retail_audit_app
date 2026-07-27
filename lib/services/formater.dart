import 'package:intl/intl.dart';

class ValueFormatter {
  static String formatPrice(num price) {
    // Convert number to string and remove decimal values
    String formattedNumber =
    NumberFormat.decimalPattern().format(price.floor());
    return formattedNumber;
    }
}