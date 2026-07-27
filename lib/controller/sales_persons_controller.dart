import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

import 'package:retail_audit_app/models/sales_persons_models.dart';

class SalesPersonsController extends ChangeNotifier {
  List<SalesPersons> salesPersonsList = [];

  bool isLoading = false;
  String baseUrl = 'http://portal.sabirsgroup.com:8184/ords/sabroso_ords';

  setLoader(bool value) {
    isLoading = value;
    notifyListeners();
  }

  Future<dynamic> getSalesPersonData(
    dynamic region,
    dynamic customerType,
  ) async {
    try {
      setLoader(true);
      final response = await http.get(
        Uri.parse(
            '$baseUrl/flut_retail_audit/SM_SALES_PERSONS?region=$region&customer_type=$customerType'),
      );

      final decodedJson = jsonDecode(response.body);

      // ignore: avoid_print
      print('sales person response: ${response.body}');
      if (response.statusCode == 200) {
        List<dynamic> dynamicItemList = decodedJson['items'];
        salesPersonsList =
            dynamicItemList.map((e) => SalesPersons.fromJson(e)).toList();
        notifyListeners();

        print('sales person len: ${salesPersonsList.length}');
        return salesPersonsList;
      }

    } catch (e) {
      // ignore: avoid_print
      print('Exception: $e'); // Print the actual exception message
    } finally
    {
      setLoader(false);
    }
    setLoader(false);

    return salesPersonsList;
  }
}
