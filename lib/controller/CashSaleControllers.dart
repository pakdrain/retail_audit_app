import 'dart:convert';

import 'package:flutter/cupertino.dart';

import '../models/CashSalemodelget.dart';
import 'package:http/http.dart'as http;

class CashSaleController extends ChangeNotifier{
  bool isLoading = false;
  setLoader(bool value) {
    isLoading = value;
    notifyListeners(); // Notify UI updates
  }
  List<Getmodelcashsale> list =[];
  List<Getmodelcashsale> CashSalelist = [];
  Future<List<Getmodelcashsale>> getCashSale(
      {String ?branch_id, String ?START_DATE, String ?END_DATE}) async {
    // if (branch_id!.length == 0 || branch_id.isEmpty ||
    //     START_DATE!.length == 0 || START_DATE.isEmpty ||
    //     END_DATE!.length == 0 || END_DATE.isEmpty) {
    //   return await getMasterCashSale(); // 🔁 call second API directly
    // }

    const int maxRetries = 3;
    int retryCount = 0;

    while (retryCount < maxRetries) {
      try {
        setLoader(true);
        final link = "http://portal.sabirsgroup.com:8184/ords/sabroso_ords/NEW_MODULE/cash_sale?START_DATE=$START_DATE&END_DATE=$END_DATE&branch_id=$branch_id";
        print("Calling API: $link");

        final response = await http.get(Uri.parse(link));
        final decodedJson = jsonDecode(response.body);

        if (response.statusCode == 200) {
          List<dynamic> data = decodedJson['items'];
          list = data.map((e) => Getmodelcashsale.fromJson(e)).toList();
          notifyListeners();
          return list;
        } else {
          print('Error: ${response.statusCode} - ${response.body}');
          throw Exception('Failed to load data');
        }
      } catch (e) {
        retryCount++;
        print('Attempt $retryCount: Exception: $e');
        await Future.delayed(const Duration(seconds: 2));
        if (retryCount == maxRetries) return [];
      } finally {
        setLoader(false);
      }
    }
    return [];
  }

//   Future<List<Getmodelcashsale>> getCashSale({String ?branch_id,String? END_DATE,String ?START_DATE }) async {
//     const int maxRetries = 3;
//     int retryCount = 0;
//     if (branch_id == null || branch_id.isEmpty ||
//         START_DATE == null || START_DATE.isEmpty ||
//         END_DATE == null || END_DATE.isEmpty) {
//       print("⚠️ ");
//       await getMasterCashSale(); // call second API
//     } else {
//       await getCashSale(
//         branch_id: branch_id,
//         START_DATE: START_DATE,
//         END_DATE: END_DATE,
//       ); // call first API
//     }
//     while (retryCount < maxRetries) {
//       try {
//         setLoader(true);
//
//         // Check for internet connectivity here if needed
//         final link="http://portal.sabirsgroup.com:8184/ords/sabroso_ords/NEW_MODULE/cash_sale?START_DATE=$START_DATE&END_DATE=$END_DATE&branch_id=$branch_id";
//         final response = await http
//             .get(
//           Uri.parse(
//               link)
//         ); // Set a timeout for the request
// print("Calling api $link");
//         final decodedJson = jsonDecode(response.body);
//
//         if (response.statusCode == 200) {
//           // Extract the 'items' from the response
//           List<dynamic> remarksData = decodedJson['items'];
//
//           // Map each item to the Remarks model
//           list = remarksData.map((e) => Getmodelcashsale.fromJson(e)).toList();
//           print("Branchlist ::::::$list");
//
//           notifyListeners(); // Notify listeners to update UI
//           return list;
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
  Future<List<Getmodelcashsale>> getMasterCashSale({required stock_id}) async {
    const int maxRetries = 3;
    int retryCount = 0;

    while (retryCount < maxRetries) {
      try {
        setLoader(true);

        // Check for internet connectivity here if needed
        final response = await http
            .get(
          Uri.parse(
              'http://119.63.139.121:8081/ords/sabroso_ords/audit/get_cash_sale?stock_id=$stock_id'),
        )
            .timeout(
            const Duration(seconds: 10)); // Set a timeout for the request

        final decodedJson = jsonDecode(response.body);
        print("Decoded JSON: $decodedJson");

        if (response.statusCode == 200) {
          // Extract the 'items' from the response
          List<dynamic> remarksData = decodedJson['items'];

          // Map each item to the Remarks model
          CashSalelist =
              remarksData.map((e) => Getmodelcashsale.fromJson(e)).toList();
          print("Branchlist ::::::$CashSalelist");

          notifyListeners(); // Notify listeners to update UI
          return CashSalelist;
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