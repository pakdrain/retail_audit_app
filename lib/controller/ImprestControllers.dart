import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:http/http.dart'as http;


import '../models/ImprestModelClass.dart';

class ImprestControllers extends ChangeNotifier{
  bool isLoading = false;




  List<ImprestModel> Itemsfrom = [];

  setLoader(bool value) {
    isLoading = value;
    notifyListeners(); // Notify UI updates
  }
  Future<List<ImprestModel>> getImprestlist({String ? edate,String? sdate,String? branch_id}) async {
    const int maxRetries = 3;
    int retryCount = 0;

    while (retryCount < maxRetries) {
      try {
        setLoader(true);
  final link='http://portal.sabirsgroup.com:8184/ords/sabroso_ords/NEW_MODULE/imprest?sdate=$sdate&edate=$edate&branch_id=$branch_id';
        // Check for internet connectivity here if needed
        print("Url Calling ::::::::$link");
        final response = await http
            .get(
          Uri.parse(
              link),
        )
            .timeout(
            const Duration(seconds: 10)); // Set a timeout for the request

        final decodedJson = jsonDecode(response.body);

        if (response.statusCode == 200) {
          // Extract the 'items' from the response
          List<dynamic> remarksData = decodedJson['items'];

          // Map each item to the Remarks model
          Itemsfrom =
              remarksData.map((e) => ImprestModel.fromJson(e)).toList();
          print("Itemsfromlist ::::::$Itemsfrom");

          notifyListeners(); // Notify listeners to update UI
          return Itemsfrom;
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
  Future<ImprestModel?> getImprestMasterlist({int? Stock_id}) async {
    const int maxRetries = 3;
    int retryCount = 0;

    while (retryCount < maxRetries) {
      try {
        setLoader(true);
        final link = 'http://119.63.139.121:8081/ords/sabroso_ords/audit/imprest?stock_id=$Stock_id';
        print("Url Calling ::::::::$link");

        final response = await http.get(Uri.parse(link)).timeout(
          const Duration(seconds: 40),
        );

        if (response.statusCode == 200) {
          final decodedJson = jsonDecode(response.body);

          // ✅ Here: directly decode to single ImprestModel
          final imprestModel = ImprestModel.fromJson(decodedJson);
          print("ImprestModel received: $imprestModel");

          notifyListeners();
          return imprestModel;
        } else {
          print('Error: ${response.statusCode} - ${response.body}');
          throw Exception('Failed to load data: ${response.statusCode}');
        }
      } catch (e) {
        retryCount++;
        print('Attempt $retryCount: Exception: $e');
        await Future.delayed(const Duration(seconds: 2));

        if (retryCount == maxRetries) {
          return null; // Return null if it ultimately fails
        }
      } finally {
        setLoader(false);
      }
    }

    return null;
  }

  // Future<List<ImprestModel>> getImprestMasterlist({int ? stock_id}) async {
  //   const int maxRetries = 3;
  //   int retryCount = 0;
  //
  //   while (retryCount < maxRetries) {
  //     try {
  //       setLoader(true);
  //       final link='http://119.63.139.121:8081/ords/sabroso_ords/audit/imprest?stock_id=$stock_id';
  //       // Check for internet connectivity here if needed
  //       print("Url Calling ::::::::$link");
  //       final response = await http
  //           .get(
  //         Uri.parse(
  //             link),
  //       )
  //           .timeout(
  //           const Duration(seconds: 10)); // Set a timeout for the request
  //
  //
  //
  //       // if (response.statusCode == 200) {
  //       //   // Extract the 'items' from the response
  //       //   //List<dynamic> remarksData = decodedJson['items'];
  //       //   final decodedJson = jsonDecode(response.body);
  //       //   print("decodedjson is $decodedJson");
  //       //   final List<dynamic> itemsJson = decodedJson['items'];  // ✅ FIX HERE
  //       //   Itemsfrom = itemsJson.map((e) => ImprestModel.fromJson(e)).toList();
  //       //
  //       //   // // Map each item to the Remarks model
  //       //   // Itemsfrom =
  //       //   //     decodedJson.map((e) => ImprestModel.fromJson(e)).toList();
  //       //   print("Itemsfromlist ::::::$Itemsfrom");
  //       //
  //       //   notifyListeners(); // Notify listeners to update UI
  //       //   return Itemsfrom;
  //       // }
  //       if (response.statusCode == 200) {
  //         final decodedJson = jsonDecode(response.body);
  //         print("decodedjson is $decodedJson");
  //
  //         // ✅ Convert single object to list
  //         Itemsfrom = [ImprestModel.fromJson(decodedJson)];
  //
  //         print("Itemsfromlist ::::::$Itemsfrom");
  //
  //         notifyListeners();
  //         return Itemsfrom;
  //       }
  //     } catch (e) {
  //       retryCount++;
  //       print('Attempt $retryCount: Exception: $e'); // Log exception message
  //
  //       // Optional: You can introduce a delay before retrying
  //       await Future.delayed(const Duration(seconds: 2));
  //
  //       if (retryCount == maxRetries) {
  //         // Return an empty list after max retries
  //         return [];
  //       }
  //     } finally {
  //       setLoader(false);
  //     }
  //   }
  //   return [];
  // }
}