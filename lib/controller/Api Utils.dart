import 'dart:convert';
import 'dart:developer';

import 'package:flutter/cupertino.dart';
import 'package:http/http.dart' as http;

class ApiUtils {
  static String jsonToParams(Map<String, dynamic> jsonData) {
    List<String> params = [];
    jsonData.forEach((key, value) {
      if (value != null) {
        params.add('$key=${Uri.encodeQueryComponent(value.toString())}');
      }
    });
    String encodedParams = params.join('&');
    return encodedParams;
  }

  static void hideKeyboard(BuildContext context) {
    FocusScope.of(context).requestFocus(FocusNode());
  }

  static void printResponse(http.Response response) {
    log('\nResponse status: ${response.statusCode}\n');

    // print('Headers:');
    // response.headers.forEach((name, values) {
    //   print('$name: $values');
    // });

    log('\n\nResponse body:\n\n');
    try {
      dynamic jsonResponse = json.decode(response.body);
      print(jsonEncode(jsonResponse));
    } catch (e) {
      print(response.body);
    }
    log('\n\n----------------------\n\n');
  }

  static String? showApiResponse(response) {
    try {
      dynamic jsonResponse = json.decode(response.body);

      if (jsonResponse != null &&
          jsonResponse is Map &&
          jsonResponse.containsKey("message")) {
        print("API Response Message: ${jsonResponse["message"]}");
        return jsonResponse["message"];
      }
    } catch (e) {
      print("Error decoding JSON response: $e");
      return response;
    }
    return null;
  }
}