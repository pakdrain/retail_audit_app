import 'package:intl/intl.dart';

class ValueFormatter {
  static String formatPrice(dynamic price) {
    // Convert the input to double if it's a string
    double priceValue;
    if (price is String) {
      priceValue = double.tryParse(price) ??
          0.0; // Handle conversion and fallback to 0.0 if invalid
    } else if (price is double) {
      priceValue = price;
    } else {
      throw ArgumentError("Unsupported price type: ${price.runtimeType}");
    }

    // Format the number with a locale-specific pattern
    String formattedNumber = NumberFormat.currency(
      locale: 'en_US', // For Indian number formatting
      symbol: '', // No currency symbol
      decimalDigits: 0, // No decimal places
    ).format(priceValue);

    return formattedNumber;
  }
}



class ValueFormatter1 {
  static String formatPrice(dynamic price) {
    // Convert the input to double if it's a string
    double priceValue;
    if (price is String) {
      priceValue = double.tryParse(price) ??
          0.0; // Handle conversion and fallback to 0.0 if invalid
    } else if (price is double) {
      priceValue = price;
    } else {
      throw ArgumentError("Unsupported price type: ${price.runtimeType}");
    }

    // Format the number with a locale-specific pattern
    String formattedNumber = NumberFormat.currency(
      locale: 'en_US', // For Indian number formatting
      symbol: '', // No currency symbol
      decimalDigits: 2, // No decimal places
    ).format(priceValue);

    return formattedNumber;
  }
}