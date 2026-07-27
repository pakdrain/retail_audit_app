import 'package:http/http.dart' as http;
import 'dart:convert';
import '../Model/branchdata.dart';
import '../Model/divisondata.dart';
import '../Model/storedata.dart';

class ApiCalls {
///
  static Future<dynamic> post(
      {required String url, required Map<String, dynamic> body}) async {
    var uri = Uri.parse(url);
    print('URL: $url');
    print('Request Body2: $body');
    try {
      final response = await http.post(
        uri,
        body: jsonEncode(body),
        headers: {
          "Content-Type": "application/json",
        },
      ).timeout(const Duration(seconds: 99), onTimeout: () {
        throw "Request timed out";
      });

      print("Response Status: ${response.statusCode}");
      print("Response Body: ${response.body}");

      if (response.statusCode == 200) {
        try {
          final jsonData = jsonDecode(response.body);

          if (jsonData is Map<String, dynamic>) {
            return jsonData;
          } else {
            print("Error: Unexpected response format");
            return null;
          }
        } catch (e) {
          print("Error parsing JSON response: ${e.toString()}");
          return null;
        }
      } else {
        print("Error: Received non-200 status code: ${response.statusCode}");
        return null;
      }
    } catch (e) {
      print('Errorcheck: ${e.toString()}');
      return null;
    }
  }


  ///get
  static Future<dynamic> getdata({
    required String url,
    required Map<String, dynamic> body,
  }) async {
    var uri = Uri.parse(url);
    print("🌐 API Callre: $url");
    print("📤 Request Bodyre: $body");

    try {
      final response = await http.get(
        uri,

        headers: {
          "Content-Type": "application/json",
        },
      ).timeout(const Duration(seconds: 1200), onTimeout: () {
        throw "⏳ Request timed outr";
      });

      print("📡 Response Status Coder: ${response.statusCode}");
      print("📡 Response Headersr: ${response.headers}");
      print("📡 Response Bodymapped: ${response.body}");

      if (response.statusCode == 200) {
        final jsonData = jsonDecode(response.body);
        print("📡 Decoded JSON Response: ${jsonEncode(jsonData)}");
        return jsonData; // Return the raw JSON response
      } else {
        print("❌ Error: Received non-200 status code: ${response.statusCode}");
        print("❌ Response Body: ${response.body}");
        return null;
      }
    } catch (e) {
      print('🔥 Exception: ${e.toString()}');
      return null;
    }
  }



  static Future<Divisondata?> Diviondata({required String url}) async {
    try {
      final fullUrl = "$url"; // correct use of the passed `url` variable
      print('Full URL: $fullUrl');

      final response = await http.get(
        Uri.parse(fullUrl),
        headers: {
          "Content-Type": "application/json",
        },
      ).timeout(const Duration(seconds: 100), onTimeout: () {
        throw "Request timed out";
      });

      print("Response Status: ${response.statusCode}");
      print("Response Body: ${response.body}");

      if (response.statusCode == 200) {
        final jsonData = jsonDecode(response.body);
        return Divisondata.fromJson(jsonData);
      } else {
        print("Error: Received non-200 status code: ${response.statusCode}");
        return null;
      }
    } catch (e) {
      print('Error: ${e.toString()}');
      return null;
    }
  }
  ///branch
  static Future<BranchResponse?> BranchData({required String url, required String  divisionId}) async {
    try {
      final fullUrl = "$url=$divisionId";
      print('Full URL: $fullUrl');

      final response = await http.get(
        Uri.parse(fullUrl),
        headers: {
          "Content-Type": "application/json",
        },
      ).timeout(const Duration(seconds: 100), onTimeout: () {
        throw "Request timed out";
      });

      print("Response Status: ${response.statusCode}");
      print("Response Body: ${response.body}");

      if (response.statusCode == 200) {
        final jsonData = jsonDecode(response.body);
        return BranchResponse.fromJson(jsonData);
      } else {
        print("Error: Received non-200 status code: ${response.statusCode}");
        return null;
      }
    } catch (e) {
      print('Error: ${e.toString()}');
      return null;
    }
  }
  ////store
  static Future<StoreResponse?> storeData({required String url, required String branchid}) async {
    try {
      final fullUrl = "$url=$branchid";  // ✅ Fix here
      print('Full URL: $fullUrl');

      final response = await http.get(
        Uri.parse(fullUrl),
        headers: {
          "Content-Type": "application/json",
        },
      ).timeout(const Duration(seconds: 100), onTimeout: () {
        throw "Request timed out";
      });

      print("Response Status: ${response.statusCode}");
      print("Response Body: ${response.body}");

      if (response.statusCode == 200) {
        final jsonData = jsonDecode(response.body);
        return StoreResponse.fromJson(jsonData);
      } else {
        print("Error: Received non-200 status code: ${response.statusCode}");
        return null;
      }
    } catch (e) {
      print('Error: ${e.toString()}');
      return null;
    }
  }

}
