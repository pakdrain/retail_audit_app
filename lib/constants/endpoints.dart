import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;

class ApiCalls {


  static Future<dynamic> get({required String url,
    Map<String, String>? queryParams,
    headers}) async {
    var uri = Uri.parse(url).replace(queryParameters: queryParams);
    print(url);
    final response = await http
        .get(uri, headers: headers)
        .timeout(const Duration(seconds: 15), onTimeout: () {
      throw "Request time out";
    });
    print("response: ${response.body}");
    final jsonData = jsonDecode(response.body);
    // ApiUtils.printResponse(response);
    if (response.statusCode == 200) {
      // if (jsonData['status'] == "Success") {
      return jsonData;
      // } else {
      //   throw jsonData['message'] ?? jsonData;
      // }
    } else {
      print('Get api fail');
      // return null;
    }
  }

////put ki
  static Future<dynamic> put({required String url, body, headers}) async {
    var uri = Uri.parse(url);
    print(url);
    final response = await http
        .put(uri, body: body, headers: headers)
        .timeout(const Duration(seconds: 120), onTimeout: () {
      throw "Request time out";
    });
    // print("response : ${response.body}");
    // print("status : ${response.statusCode}");
    final jsonData = jsonDecode(response.body);

    if (response.statusCode == 200) {
      return jsonData;
      // } else {
      //   throw jsonData['message'] ?? jsonData;
      // }
    } else {
      return null;
    }
  }
}