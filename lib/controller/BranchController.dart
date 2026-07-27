import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:http/http.dart' as http;
import '../models/CashSalemodelget.dart';
import '../models/DivisionModel.dart';
import '../models/MasterBranchdetails.dart';

class BranchController extends ChangeNotifier{
  bool isLoading = false;
  setLoader(bool value) {
    isLoading = value;
    notifyListeners(); // Notify UI updates
  }
  MasterBranchdetails? selectedBranch;
  List<BranchModel> BranchList = [];
  List<MasterBranchdetails> reportmaster = [];
  Future<List<BranchModel>> getAuditorBranchReport() async {
    const int maxRetries = 3;
    int retryCount = 0;

    while (retryCount < maxRetries) {
      try {
        setLoader(true);

        // Check for internet connectivity here if needed
        final response = await http
            .get(
          Uri.parse(
              'http://portal.sabirsgroup.com:8184/ords/sabroso_ords/NEW_MODULE/Branches?region=18'),
        )
            .timeout(
            const Duration(seconds: 10)); // Set a timeout for the request

        final decodedJson = jsonDecode(response.body);

        if (response.statusCode == 200) {
          // Extract the 'items' from the response
          List<dynamic> remarksData = decodedJson['items'];

          // Map each item to the Remarks model
          BranchList =
              remarksData.map((e) => BranchModel.fromJson(e)).toList();
          print("Branchlist ::::::$BranchList");

          notifyListeners(); // Notify listeners to update UI
          return BranchList;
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
  Future<List<BranchModel>> getAuditorBranch({required Region}) async {
    const int maxRetries = 3;
    int retryCount = 0;

    while (retryCount < maxRetries) {
      try {
        setLoader(true);

        // Check for internet connectivity here if needed
        final response = await http
            .get(
          Uri.parse(
              'http://portal.sabirsgroup.com:8184/ords/sabroso_ords/NEW_MODULE/Branches?region=$Region'),
        )
            .timeout(
            const Duration(seconds: 10)); // Set a timeout for the request

        final decodedJson = jsonDecode(response.body);

        if (response.statusCode == 200) {
          // Extract the 'items' from the response
          List<dynamic> remarksData = decodedJson['items'];

          // Map each item to the Remarks model
          BranchList =
              remarksData.map((e) => BranchModel.fromJson(e)).toList();
          print("Branchlist ::::::$BranchList");

          notifyListeners(); // Notify listeners to update UI
          return BranchList;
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
  Future<List<MasterBranchdetails>> getMasterReport({ required Branch_id ,required fromdate,required todate}) async {
    const int maxRetries = 3;
    int retryCount = 0;

    while (retryCount < maxRetries) {
      try {
        setLoader(true);

        // Check for internet connectivity here if needed
        final uri = Uri.parse(
          'http://119.63.139.121:8081/ords/sabroso_ords/audit/AUDIT_TAKE_FORM_GET_MASTER?branch_id=$Branch_id&sdate=$fromdate&edate=$todate',
        );
        final response = await http
            .get(
          uri,
        );
        print("The url of this link is  :::: $uri");
        final decodedJson = jsonDecode(response.body);
print("decoded json response:::$decodedJson");
        if (response.statusCode == 200) {
          // Extract the 'items' from the response
          List<dynamic> remarksData = decodedJson['items'];

          // Map each item to the Remarks model
          reportmaster =
              remarksData.map((e) => MasterBranchdetails.fromJson(e)).toList();

          // reportmaster.sort((a, b) {
          //   bool aIsCapital = a.stockId.toString().toLowerCase() == 'capital';
          //   bool bIsCapital = b.stockId.toString().toLowerCase() == 'capital';
          //
          //   if (aIsCapital && !bIsCapital) return -1;
          //   if (!aIsCapital && bIsCapital) return 1;
          //
          //   return b.stockId.toString().compareTo(a.stockId.toString()); // Stock ID descending
          // });

          print("Branchlist ::::::$reportmaster");

          notifyListeners(); // Notify listeners to update UI
          return reportmaster;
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