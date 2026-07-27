import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:http/http.dart'as http;
import 'package:retail_audit_app/models/Observation_model.dart';
import 'package:retail_audit_app/ui/StockTake/Report/ReportHome.dart';

class ObservationProvider with ChangeNotifier {
   List<ObservationModel> _observations = [];

  List<ObservationModel> get observations => _observations;


  // void addObservation(String text, String? priority) {
  //   if (text.isNotEmpty && priority != null) {
  //     _observations.add({'text': text, 'priority': priority});
  //     notifyListeners();
  //   }
  // }
  Future<List<ObservationModel>> getObservation(int ?Stock_id) async {
    final url = Uri.parse(
        'http://119.63.139.121:8081/ords/sabroso_ords/audit/get_Auditor_Observation?stock_id=$Stock_id');

    try {
      final response = await http.get(url, headers: {
        'Content-Type': 'application/json',
      });

      print("Status Code: ${response.statusCode}");
      print("Response Body: ${response.body}");

      if (response.statusCode == 200) {
        final result=jsonDecode(response.body);
        List<dynamic> dynamicList = result['items'];
        _observations = dynamicList.map((e) => ObservationModel.fromJson(e)).toList();
        print("items length: ${_observations.length}");
        notifyListeners(); // Notify consumers of update
        return _observations;
      } else {
        throw Exception('Failed to load observations: ${response.statusCode}');
      }
    } catch (e) {
      print("Caught error: $e");
      return [];
    }
  }

  Future<void> addObservation(
      {String ?Operation, String ?text, String? priority, int ?stock_id,String? obs_desc,String? remarks}) async {
    if (text!.isNotEmpty && priority != null) {
      // API endpoint
      final url = Uri.parse('http://119.63.139.121:8081/ords/sabroso_ords/audit/insertion');

      // Create data payload
      final observationData = {
        "master_operation": 0,
        "items": [
          {
            "OPERATION": "OBI",
            "stock_id": stock_id,
            "obs_desc": text,
            "priority": priority,
            "remarks":remarks
          }
        ]
      };
print("observation to be pass $observationData");
      try {
        final response = await http.post(
          url,
          headers: {'Content-Type': 'application/json'},
          body: jsonEncode(observationData),
        );

        if (response.statusCode == 200 || response.statusCode == 201) {
          // Add to local list only on successful API call
          // _observations.add(observationData);
          Get.to(ReportHomeScreen());
          Fluttertoast.showToast(msg: 'Observation Added Successfully');
          notifyListeners();
        } else {
          if (kDebugMode) {
            print('Failed to post observation: ${response.body}');
          }
        }
      } catch (error) {
        if (kDebugMode) {
          print('Error posting observation: $error');
        }
      }
    }
  }
   Future<void> UpdateObservation(
       {String ?Operation, String ?text, String? priority, int ?obs_id}) async {
     if (text!.isNotEmpty && priority != null) {
       // API endpoint
       final url = Uri.parse('http://119.63.139.121:8081/ords/sabroso_ords/audit/insertion');

       // Create data payload
       final observationData = {
         "master_operation": 0,
         "items": [
           {
             "OPERATION": "OBU",
             "obs_id": obs_id,
             "obs_desc": text,
             "priority": priority
           }
         ]
       };
       print("observation to be pass $observationData");
       try {
         final response = await http.post(
           url,
           headers: {'Content-Type': 'application/json'},
           body: jsonEncode(observationData),
         );

         if (response.statusCode == 200 || response.statusCode == 201) {
           // Add to local list only on successful API call
           // _observations.add(observationData);
           Fluttertoast.showToast(msg: 'Observation Added Successfully');
           notifyListeners();
         } else {
           if (kDebugMode) {
             print('Failed to post observation: ${response.body}');
           }
         }
       } catch (error) {
         if (kDebugMode) {
           print('Error posting observation: $error');
         }
       }
     }
   }
   Future<void> DeleteObservation(
       {String ?Operation,  int ?obs_id,int ?Stock_id}) async {

     // API endpoint
     final url = Uri.parse('http://119.63.139.121:8081/ords/sabroso_ords/audit/insertion');

     // Create data payload
     final observationData = {
       "master_operation": 0,
       "items": [
         {
           "OPERATION": "OBD",
           "obs_id": obs_id,
           "stock_id": Stock_id
         }
       ]
     };;
     print("observation to be pass for deletion $observationData");
     try {
       final response = await http.post(
         url,
         headers: {'Content-Type': 'application/json'},
         body: jsonEncode(observationData),
       );

       if (response.statusCode == 200 || response.statusCode == 201) {
         // Add to local list only on successful API call
         // _observations.add(observationData);
         Get.to(ReportHomeScreen());
         Fluttertoast.showToast(msg: 'Observation Added Successfully');
         notifyListeners();
       } else {
         if (kDebugMode) {
           print('Failed to post observation: ${response.body}');
         }
       }
     } catch (error) {
       if (kDebugMode) {
         print('Error posting observation: $error');
       }
     }
   }

   }

