import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:retail_audit_app/models/ReportModel.dart';
import 'package:http/http.dart'as http;

class ReportHomeController extends ChangeNotifier{
  bool isLoading = false;
  setLoader(bool value) {
    isLoading = value;
    notifyListeners(); // Notify UI updates
  }
  List<REPORTMODEL> MasterBranchList=[];
  Future<List<REPORTMODEL>> getMasterBranch({int ?Stock}) async {
    const int maxRetries = 3;
    int retryCount = 0;

    while (retryCount < maxRetries) {
      try {
        setLoader(true);

        // Check for internet connectivity here if needed
        final response = await http
            .get(
          Uri.parse(
              'http://119.63.139.121:8081/ords/sabroso_ords/audit/AUDIT_TAKE_FORM_GET_MASTER'),
        )
            .timeout(
            const Duration(seconds: 10)); // Set a timeout for the request

        final decodedJson = jsonDecode(response.body);

        if (response.statusCode == 200) {
          // Extract the 'items' from the response
          List<dynamic> remarksData = decodedJson['items'];

          // Map each item to the Remarks model
          MasterBranchList =
              remarksData.map((e) => REPORTMODEL.fromJson(e)).toList();
          print("Branchlist ::::::$MasterBranchList");

          notifyListeners(); // Notify listeners to update UI
          return MasterBranchList;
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