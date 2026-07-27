import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:http/http.dart' as http;

import '../models/DivisionModel.dart';


class StoreController extends ChangeNotifier{
  List<StoreModel> StoreList = [];
  bool isLoading = false;
  setLoader(bool value) {
    isLoading = value;
    notifyListeners(); // Notify UI updates
  }
  Future<List<StoreModel>> getAuditorStore({required Branch_id}) async {
    const int maxRetries = 3;
    int retryCount = 0;

    while (retryCount < maxRetries) {
      try {
        setLoader(true);

        final response = await http
            .get(
          Uri.parse(
              'http://portal.sabirsgroup.com:8184/ords/sabroso_ords/NEW_MODULE/store?branch_id=$Branch_id'),
        )
            .timeout(
            const Duration(seconds: 10)); // Set a timeout for the request

        final decodedJson = jsonDecode(response.body);

        if (response.statusCode == 200) {
          // Extract the 'items' from the response
          List<dynamic> remarksData = decodedJson['items'];

          // Map each item to the Remarks model
          StoreList = remarksData.map((e) => StoreModel.fromJson(e)).toList();

          print("StoreList ::::::$StoreList");

          notifyListeners(); // Notify listeners to update UI
          return StoreList;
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