import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter/material.dart';
import 'package:retail_audit_app/models/DivisionModel.dart';
import 'package:retail_audit_app/models/auditoremarks.dart';
import 'package:retail_audit_app/ui/widgets/reuseable_dropdownbutton.dart';

import '../models/regionmode.dart';

class RegionController extends ChangeNotifier {
  bool isLoading = false;




  setLoader(bool value) {
    isLoading = value;
    notifyListeners(); // Notify UI updates
  }

  List<RegionModel> regionsList = [];
  Future<List<RegionModel>> getAuditorRegion() async {
    const int maxRetries = 3;
    int retryCount = 0;

    while (retryCount < maxRetries) {
      try {
        setLoader(true);

        // Check for internet connectivity here if needed
        final response = await http
            .get(
          Uri.parse(
              'http://portal.sabirsgroup.com:8184/ords/sabroso_ords/NEW_MODULE/Region'),
        )
            .timeout(
            const Duration(seconds: 10)); // Set a timeout for the request

        final decodedJson = jsonDecode(response.body);

        if (response.statusCode == 200) {
          // Extract the 'items' from the response
          List<dynamic> remarksData = decodedJson['items'];

          // Map each item to the Remarks model
          regionsList =
              remarksData.map((e) => RegionModel.fromJson(e)).toList();
          print(" Regionslist::::::$regionsList");

          notifyListeners(); // Notify listeners to update UI
          return regionsList;
        } else {
          // Log the status code and response for debugging
          print('Error: ${response.statusCode} - ${response.body}');
          throw Exception('Failed to load data: ${response.statusCode}');
        }
      } catch (e) {
        retryCount++;
        print('Attempt $retryCount: Exception: $e'); // Log exception message

        // Optional: You can introduce a delay before retrying
        await Future.delayed(const Duration(seconds: 2));

        if (retryCount == maxRetries) {
          // Return an empty list after max retries
          return [];
        }
      } finally {
        setLoader(false);
      }
    }
    return [];
  }
}

// import 'dart:convert';
// import 'package:flutter/material.dart';
// import 'package:http/http.dart'as http;
// import '../models/regionmode.dart';
//
// class RegionController extends ChangeNotifier{
//   bool isLoading = false;
//   setLoader(bool value) {
//     isLoading = value;
//     notifyListeners(); // Notify UI updates
//   }
//   List<RegionModel> regionsList = [];
//   Future<List<RegionModel>> getAuditorRegion() async {
//     const int maxRetries = 3;
//     int retryCount = 0;
//
//     while (retryCount < maxRetries) {
//       try {
//         setLoader(true);
//
//         // Check for internet connectivity here if needed
//         final response = await http
//             .get(
//           Uri.parse(
//               'http://portal.sabirsgroup.com:8184/ords/sabroso_ords/NEW_MODULE/Region'),
//         )
//             .timeout(
//             const Duration(seconds: 10)); // Set a timeout for the request
//
//         final decodedJson = jsonDecode(response.body);
//
//         if (response.statusCode == 200) {
//           // Extract the 'items' from the response
//           List<dynamic> remarksData = decodedJson['items'];
//
//           // Map each item to the Remarks model
//           regionsList =
//               remarksData.map((e) => RegionModel.fromJson(e)).toList();
//           print(" Regionslist::::::$regionsList");
//
//           notifyListeners(); // Notify listeners to update UI
//           return regionsList;
//         } else {
//           // Log the status code and response for debugging
//           print('Error: ${response.statusCode} - ${response.body}');
//           throw Exception('Failed to load data: ${response.statusCode}');
//         }
//       } catch (e) {
//         retryCount++;
//         print('Attempt $retryCount: Exception: $e'); // Log exception message
//
//         // Optional: You can introduce a delay before retrying
//         await Future.delayed(const Duration(seconds: 2));
//
//         if (retryCount == maxRetries) {
//           // Return an empty list after max retries
//           return [];
//         }
//       } finally {
//         setLoader(false);
//       }
//     }
//     return [];
//   }
// }
