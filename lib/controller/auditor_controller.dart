
import 'dart:convert';
import 'package:flutter/cupertino.dart';
import 'package:http/http.dart' as http;
import 'package:retail_audit_app/models/survey_models.dart';

import '../models/Auditor_model.dart';
import '../models/availability_model.dart';
import '../services/shared_pref_service.dart';

class AuditorController extends ChangeNotifier {
  String? userId = AppPreferences.getString(
      AppPreferences.userID);
  String baseUrl = 'http://119.63.139.121:8081/ords/sabroso_ords';
  bool isLoading = false;
  List<SurveyDetails> auditorSDetail = [];
  List<AvailabilityDetail> auditorADetails = [];
  List<Survey_salesPerson> surveySp = [];
  List<SurveyDetails> surveySpdata = [];
  List<Survey_customer> surveyCus = [];
  List<Availability_Sp> AvailabiltySp = [];
  List<Availability_cust> AvailabiltyCus = [];
  setLoader(bool value) {
    isLoading = value;
    notifyListeners();
  }
  Future<List<SurveyDetails>> getAuditorSDetail({Map<String, dynamic>? queryParams}) async {
    try {
      setLoader(true); // Assuming setLoader indicates data is being fetched
      String endPoint = 'http://119.63.139.121:8081/ords/sabroso_ords/flutter-retail-audit/survey_details?auditor_id=$userId';

      // Construct URI with optional query parameters
      final uri = queryParams != null
          ? Uri.parse(endPoint).replace(queryParameters: queryParams)
          : Uri.parse(endPoint);

      final response = await http.get(uri);

      // Check for successful response (status code 200)
      if (response.statusCode == 200) {
        final decodedJson = jsonDecode(response.body);

        // Print response for debugging (optional)
        print('Auditor S response: ${response.body}');

        // Extract and convert data
        List<dynamic> dynamicItemList = decodedJson['items'];
        List<SurveyDetails> auditorSDetai = dynamicItemList.map((e) => SurveyDetails.fromJson(e)).toList();

        // Clear and update data list (might be unnecessary depending on implementation)
        auditorSDetail.clear();
        auditorSDetail.addAll(auditorSDetai);

        notifyListeners(); // Update UI if applicable

        print('Auditor S detais: ${auditorSDetail.length}');

        return auditorSDetail;
      } else {
        // Handle non-200 status codes (e.g., show an error message)
        print('Error: ${response.statusCode}');
      }
    } catch (e) {
      // Handle exceptions and print the error message
      print('Exception: $e');
    } finally {
      setLoader(false); // Ensure loader is set to false regardless of outcome
    }

    // Consider returning an empty list or null on error for better handling
    // return []; // Or return null;
    return auditorSDetail; // You might want to adjust this based on your error handling strategy
  }

  Future<List<AvailabilityDetail>> getAuditorADetail({Map<String, dynamic>? queryParam}) async {
    try {
      setLoader(true); // Assuming setLoader indicates data is being fetched
      String endP = 'http://119.63.139.121:8081/ords/sabroso_ords/flutter-retail-audit/Availability_details?auditor_id=$userId';

      // Construct URI with optional query parameters
      final uri = queryParam != null
          ? Uri.parse(endP).replace(queryParameters: queryParam)
          : Uri.parse(endP);

      final response = await http.get(uri);

      // Check for successful response (status code 200)
      if (response.statusCode == 200) {
        final decodedJson = jsonDecode(response.body);

        // Print response for debugging (optional)
        print('Auditor A response: ${response.body}');

        // Extract and convert data
        List<dynamic> dynamicItemList = decodedJson['items'];
        List<AvailabilityDetail> auditorADetai = dynamicItemList.map((e) => AvailabilityDetail.fromJson(e)).toList();

        // Clear and update data list (might be unnecessary depending on implementation)
        auditorADetails.clear();
        auditorADetails.addAll(auditorADetai);

        notifyListeners(); // Update UI if applicable

        print('Auditor A detais: ${auditorADetails.length}');

        return auditorADetails;
      } else {
        // Handle non-200 status codes (e.g., show an error message)
        print('Error: ${response.statusCode}');
      }
    } catch (e) {
      // Handle exceptions and print the error message
      print('Exception: $e');
    } finally {
      setLoader(false); // Ensure loader is set to false regardless of outcome
    }

    // Consider returning an empty list or null on error for better handling
    // return []; // Or return null;
    return auditorADetails; // You might want to adjust this based on your error handling strategy
  }
//   Future<List<Survey_salesPerson>> getSurveyFilteredData({Map<String, dynamic>? queryParams}) async {
//     try {
//       setLoader(true);
//       String endPoint = 'HTTP://119.63.139.121:8081/apex/sabroso_ords/flutter-retail-audit/Auditor_R_S_Sp?auditor_id=$userId';
// final reqUrl =  Uri.parse("$endPoint").replace(queryParameters: queryParams);
// print("url is: ${reqUrl}");
//       final response = await http.get(reqUrl);
//
//       // Check if the request was successful (status code 200)
//       if (response.statusCode == 200) {
//         final decodedJson = jsonDecode(response.body);
//
//         // Print the response body for debugging purposes
//         print('Survey response: ${response.body}');
//
//         // Extract the 'items' list from the decoded JSON
//         List<dynamic> dynamicItemList = decodedJson['items'];
//
//         // Convert the dynamic list to a list of SurveyData objects
//         List<Survey_salesPerson> surveySpdat =
//         dynamicItemList.map((e) => Survey_salesPerson.fromJson(e)).toList();
//
//         // Clear and update the surveyDataList
//         surveySp.clear();
//         surveySp.addAll(surveySpdat);
//
//         // Notify listeners about the data change
//         notifyListeners();
//
//         // Print the number of survey data items
//         print('Survey data count: ${surveySp.length}');
//
//         return surveySp;
//       } else {
//         // Handle non-200 status codes (e.g., show an error message)
//         print('Error: ${response.statusCode}');
//       }
//     } catch (e) {
//       // Handle exceptions and print the error message
//       print('Exception: $e');
//     } finally {
//       // Ensure that the loader is set to false regardless of success or failure
//       setLoader(false);
//     }
//
//     // Return the surveyDataList even if there's an error
//     return surveySp;
//   }


  Future<List<Survey_salesPerson>> getAuditorSurSP({Map<String, dynamic>? queryParam}) async {
    try {
      setLoader(true); // Assuming setLoader indicates data is being fetched
      String endP = 'HTTP://119.63.139.121:8081/apex/sabroso_ords/flutter-retail-audit/Auditor_R_S_Sp?auditor_id=$userId';

      // Construct URI with optional query parameters
      final uri = queryParam != null
          ? Uri.parse(endP).replace(queryParameters: queryParam)
          : Uri.parse(endP);

      final response = await http.get(uri);

      // Check for successful response (status code 200)
      if (response.statusCode == 200) {
        final decodedJson = jsonDecode(response.body);

        // Print response for debugging (optional)
        print('Survey Sp response: ${response.body}');

        // Extract and convert data
        List<dynamic> dynamicItemList = decodedJson['items'];
        List<Survey_salesPerson> surveySpl = dynamicItemList.map((e) => Survey_salesPerson.fromJson(e)).toList();

        // Clear and update data list (might be unnecessary depending on implementation)
        surveySp.clear();
        surveySp.addAll(surveySpl);

        notifyListeners(); // Update UI if applicable

        print('Survey Spdetais: ${surveySp.length}');

        return surveySp;
      } else {
        // Handle non-200 status codes (e.g., show an error message)
        print('Error: ${response.statusCode}');
      }
    } catch (e) {
      // Handle exceptions and print the error message
      print('Exception: $e');
    } finally {
      setLoader(false); // Ensure loader is set to false regardless of outcome
    }

    // Consider returning an empty list or null on error for better handling
    // return []; // Or return null;
    return surveySp; // You might want to adjust this based on your error handling strategy
  }


  Future<List<Survey_customer>> getAuditorSurCustomer({Map<String, dynamic>? queryParam}) async {
    try {
      setLoader(true); // Assuming setLoader indicates data is being fetched
      String endP = 'HTTP://119.63.139.121:8081/apex/sabroso_ords/flutter-retail-audit/Auditor_R_S_Customer?auditor_id=$userId';

      // Construct URI with optional query parameters
      final uri = queryParam != null
          ? Uri.parse(endP).replace(queryParameters: queryParam)
          : Uri.parse(endP);

      final response = await http.get(uri);

      // Check for successful response (status code 200)
      if (response.statusCode == 200) {
        final decodedJson = jsonDecode(response.body);

        // Print response for debugging (optional)
        print('Survey cus response: ${response.body}');

        // Extract and convert data
        List<dynamic> dynamicItemList = decodedJson['items'];
        List<Survey_customer> surveyCusl = dynamicItemList.map((e) => Survey_customer.fromJson(e)).toList();

        // Clear and update data list (might be unnecessary depending on implementation)
        surveyCus.clear();
        surveyCus.addAll(surveyCusl);

        notifyListeners(); // Update UI if applicable

        print('Survey Cus detais: ${surveyCus.length}');

        return surveyCus;
      } else {
        // Handle non-200 status codes (e.g., show an error message)
        print('Error: ${response.statusCode}');
      }
    } catch (e) {
      // Handle exceptions and print the error message
      print('Exception: $e');
    } finally {
      setLoader(false); // Ensure loader is set to false regardless of outcome
    }

    // Consider returning an empty list or null on error for better handling
    // return []; // Or return null;
    return surveyCus; // You might want to adjust this based on your error handling strategy
  }

  Future<List<Availability_Sp>> getAvailabilitySp({Map<String, dynamic>? queryParam}) async {
    try {
      setLoader(true); // Assuming setLoader indicates data is being fetched
      String endP = 'HTTP://119.63.139.121:8081/apex/sabroso_ords/flutter-retail-audit/Auditor_R_A_Sp?auditor_id=$userId';

      // Construct URI with optional query parameters
      final uri = queryParam != null
          ? Uri.parse(endP).replace(queryParameters: queryParam)
          : Uri.parse(endP);

      final response = await http.get(uri);

      // Check for successful response (status code 200)
      if (response.statusCode == 200) {
        final decodedJson = jsonDecode(response.body);

        // Print response for debugging (optional)
        print('Survey Sp response: ${response.body}');

        // Extract and convert data
        List<dynamic> dynamicItemList = decodedJson['items'];
        List<Availability_Sp> AvailabiltySpl = dynamicItemList.map((e) => Availability_Sp.fromJson(e)).toList();

        // Clear and update data list (might be unnecessary depending on implementation)
        AvailabiltySp.clear();
        AvailabiltySp.addAll(AvailabiltySpl);

        notifyListeners(); // Update UI if applicable

        print('Survey Spdetais: ${surveySp.length}');

        return AvailabiltySp;
      } else {
        // Handle non-200 status codes (e.g., show an error message)
        print('Error: ${response.statusCode}');
      }
    } catch (e) {
      // Handle exceptions and print the error message
      print('Exception: $e');
    } finally {
      setLoader(false); // Ensure loader is set to false regardless of outcome
    }

    // Consider returning an empty list or null on error for better handling
    // return []; // Or return null;
    return AvailabiltySp; // You might want to adjust this based on your error handling strategy
  }


  Future<List<Availability_cust>> getAvailabilityCust({Map<String, dynamic>? queryParam}) async {
    try {
      setLoader(true); // Assuming setLoader indicates data is being fetched
      String endP = 'HTTP://119.63.139.121:8081/apex/sabroso_ords/flutter-retail-audit/Auditor_R_A_Customer?auditor_id=$userId';

      // Construct URI with optional query parameters
      final uri = queryParam != null
          ? Uri.parse(endP).replace(queryParameters: queryParam)
          : Uri.parse(endP);

      final response = await http.get(uri);

      // Check for successful response (status code 200)
      if (response.statusCode == 200) {
        final decodedJson = jsonDecode(response.body);

        // Print response for debugging (optional)
        print('Survey Sp response: ${response.body}');

        // Extract and convert data
        List<dynamic> dynamicItemList = decodedJson['items'];
        List<Availability_cust> AvailabiltyCusl = dynamicItemList.map((e) => Availability_cust.fromJson(e)).toList();

        // Clear and update data list (might be unnecessary depending on implementation)
        AvailabiltyCus.clear();
        AvailabiltyCus.addAll(AvailabiltyCusl);

        notifyListeners(); // Update UI if applicable

        print('Survey Spdetais: ${surveySp.length}');

        return AvailabiltyCus;
      } else {
        // Handle non-200 status codes (e.g., show an error message)
        print('Error: ${response.statusCode}');
      }
    } catch (e) {
      // Handle exceptions and print the error message
      print('Exception: $e');
    } finally {
      setLoader(false); // Ensure loader is set to false regardless of outcome
    }

    // Consider returning an empty list or null on error for better handling
    // return []; // Or return null;
    return AvailabiltyCus; // You might want to adjust this based on your error handling strategy
  }


}