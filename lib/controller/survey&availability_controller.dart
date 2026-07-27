import 'dart:convert';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import '../models/survey&availabilit_model.dart';
class BothController extends ChangeNotifier {
  List<Survey_AVailabilityBoth> sABothList = [];
  bool isLoading = false;
  setLoader(bool value) {
    isLoading = value;
    notifyListeners();
  }

  Future<List<Survey_AVailabilityBoth>> getSABothData() async {
    try {
      setLoader(true);
      final response = await http.get(
          Uri.parse('HTTP://119.63.139.121:8081/apex/sabroso_ords/flutter-retail-audit/S_A_Both_Count'));
      final decodedJson = jsonDecode(response.body);

      // ignore: avoid_print
      print(' survey response: ${response.body}');
      if (response.statusCode == 200) {
        List<dynamic> dynamicItemList = decodedJson['items'];
        sABothList.clear();
        sABothList =
            dynamicItemList.map((e) => Survey_AVailabilityBoth.fromJson(e)).toList();
        notifyListeners();

        print('Auditor S details: ${sABothList.first.retailAuditCount}');
        return sABothList;
      }
    } catch (e) {

      print('Exception: $e'); // Print the actual exception message
    } finally {
      setLoader(false);
    }

    setLoader(false);
    return sABothList;
  }

}