import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:retail_audit_app/models/ar_customers_models.dart';

import '../models/CustomerDbmsdettails.dart';
import '../models/CustomerDetails_model.dart';
import '../models/cust_details_format.dart';
import '../models/status.dart';

class CustomersDetailsController extends ChangeNotifier {
  bool isLoading = false;

  List<CustomerDetails> customerDetailsList = [];
  CustomerDetails customerDetail = CustomerDetails();
  CustomerDbmsDetails customerDetail1 = CustomerDbmsDetails();
  List<custname> custname1 = [];
  String baseUrl = 'http://portal.sabirsgroup.com:8184/ords/sabroso_ords';

  setLoader(bool value) {
    isLoading = value;
    notifyListeners();
  }


  final String baseUrl1 = "http://203.99.177.139:8080/ords/sabroso_ords/flutter-retail-audit";

  Future<List<CustomerStatus>> fetchCustomerStatus() async {
    try {
      final url = Uri.parse("$baseUrl1/types");
      final response = await http.post(
        url,
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "operation": 1,
          "status_type": "CUSTOMER STATUS",
        }),
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = jsonDecode(response.body);
        final CustomerStatusResponse statusResponse =
        CustomerStatusResponse.fromJson(data);

        return statusResponse.items;
      } else {
        throw Exception("Failed to fetch data: ${response.statusCode}");
      }
    } catch (e) {
      throw Exception("Error fetching customer status: $e");
    }
  }



///
  /// satisfication

  Future<List<CustomerStatus>> fetchitemsStatus() async {
    try {
      final url = Uri.parse("$baseUrl1/types");
      final response = await http.post(
        url,
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "operation": 1,
          "status_type": "ITEMS",
        }),
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = jsonDecode(response.body);
        final CustomerStatusResponse statusResponse =
        CustomerStatusResponse.fromJson(data);
print("statusResponse: ${statusResponse.items}");
        return statusResponse.items;
      } else {
        throw Exception("Failed to fetch dataee: ${response.statusCode}");
      }
    } catch (e) {
      throw Exception("Error fetching customer status: $e");
    }
  }

///
  Future<List<CustomerStatus>> fetchCustomersatisficationStatus() async {
    try {
      final url = Uri.parse("$baseUrl1/types");
      final response = await http.post(
        url,
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "operation": 1,
          "status_type": "CUSTOMER SATISFACTION",
        }),
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = jsonDecode(response.body);
        final CustomerStatusResponse statusResponse =
        CustomerStatusResponse.fromJson(data);

        return statusResponse.items;
      } else {
        throw Exception("Failed to fetch data: ${response.statusCode}");
      }
    } catch (e) {
      throw Exception("Error fetching customer status: $e");
    }
  }
  ///
  Future<List<CustomerStatus>> fetchauditvistorStatus() async {
    try {
      final url = Uri.parse("$baseUrl1/types");
      final response = await http.post(
        url,
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "operation": 1,
          "status_type": "AUDITOR VISIT",
        }),
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = jsonDecode(response.body);
        final CustomerStatusResponse statusResponse =
        CustomerStatusResponse.fromJson(data);

        return statusResponse.items;
      } else {
        throw Exception("Failed to fetch data: ${response.statusCode}");
      }
    } catch (e) {
      throw Exception("Error fetching customer status: $e");
    }
  }
  /////
  Future<List<CustomerStatus>> fetchsaleofficerStatus() async {
    try {
      final url = Uri.parse("$baseUrl1/types");
      final response = await http.post(
        url,
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "operation": 1,
          "status_type": "SALE OFFICER VISIT",
        }),
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = jsonDecode(response.body);
        final CustomerStatusResponse statusResponse =
        CustomerStatusResponse.fromJson(data);

        return statusResponse.items;
      } else {
        throw Exception("Failed to fetch data: ${response.statusCode}");
      }
    } catch (e) {
      throw Exception("Error fetching customer status: $e");
    }
  }
//
  Future<List<CustomerStatus>> fetchpromotorStatus() async {
      try {
        final url = Uri.parse("$baseUrl1/types");
        final response = await http.post(
          url,
          headers: {"Content-Type": "application/json"},
          body: jsonEncode({
            "operation": 1,
            "status_type": "PROMOTER AT SHOP",
          }),
        );

        if (response.statusCode == 200) {
          final Map<String, dynamic> data = jsonDecode(response.body);
          final CustomerStatusResponse statusResponse =
          CustomerStatusResponse.fromJson(data);

          return statusResponse.items;
        } else {
          throw Exception("Failed to fetch data: ${response.statusCode}");
        }
      } catch (e) {
        throw Exception("Error fetching customer status: $e");
      }
    }

  Future<List<CustomerStatus>> fetchobservationreamrksStatus() async {
    try {
      final url = Uri.parse("$baseUrl1/types");
      final response = await http.post(
        url,
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "operation": 1,
          "status_type": "OBSERVATION REMARKS",
        }),
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = jsonDecode(response.body);
        final CustomerStatusResponse statusResponse =
        CustomerStatusResponse.fromJson(data);

        return statusResponse.items;
      } else {
        throw Exception("Failed to fetch data: ${response.statusCode}");
      }
    } catch (e) {
      throw Exception("Error fetching customer status: $e");
    }
  }


  Future<List<CustomerStatus>> fetchfreezerremarksStatus() async {
    try {
      final url = Uri.parse("$baseUrl1/types");
      final response = await http.post(
        url,
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "operation": 1,
          "status_type": "FREEZER REMARKS",
        }),
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = jsonDecode(response.body);
        final CustomerStatusResponse statusResponse =
        CustomerStatusResponse.fromJson(data);

        return statusResponse.items;
      } else {
        throw Exception("Failed to fetch data: ${response.statusCode}");
      }
    } catch (e) {
      throw Exception("Error fetching customer status: $e");
    }
  }



  Future<CustomerDetails> getCustomerDetailData({int? customerId}) async {
    try {
      setLoader(true);
      final response = await http.get(
        Uri.parse(
            '$baseUrl/flut_retail_audit/customer-details?customer_id=$customerId'),
      );

      final decodedJson = jsonDecode(response.body);

      // ignore: avoid_print
      print('CD response: ${response.body}');
      if (response.statusCode == 200) {
        List<dynamic> dynamicItemList = decodedJson['items'];
        final customer = dynamicItemList[0];

        print('customer Details: $customer');
        // return customerDetailsList;
        customerDetail = CustomerDetails.fromJson(customer);

        return customerDetail;
      }
    } catch (e) {
      // ignore: avoid_print
      print('Exception: $e'); // Print the actual exception message
    } finally {
      setLoader(false);
    }

    setLoader(false);

    return customerDetail;
  }
  Future<CustomerDbmsDetails> getDbmsCustomerDetailData({int? customerId}) async {
    try {
      setLoader(true);
      final response = await http.get(
        Uri.parse(
            'http://46.165.212.14:8080/ords/dbms/retail-audit/customer-details?customer_id=$customerId'),
      );

      final decodedJson = jsonDecode(response.body);

      // ignore: avoid_print
      print('CD response: ${response.body}');
      if (response.statusCode == 200) {
        List<dynamic> dynamicItemList = decodedJson['items'];
        final customer = dynamicItemList[0];

        print('customer Details: $customer');
        // return customerDetailsList;
        customerDetail1 = CustomerDbmsDetails.fromJson(customer);

        return customerDetail1;
      }
    } catch (e) {
      // ignore: avoid_print
      print('Exception: $e'); // Print the actual exception message
    } finally {
      setLoader(false);
    }

    setLoader(false);

    return customerDetail1;
  }

  Future<dynamic> getdbmsCustomerData({
    int? salesPersonId,
  }) async {
    try {
      setLoader(true);
      final response = await http.get(
        Uri.parse(
            'http://46.165.212.14:8080/ords/dbms/retail-audit/customers?sp_id=$salesPersonId'),
      );

      final decodedJson = jsonDecode(response.body);

      // ignore: avoid_print
      print(' availability response: ${response.body}');
      if (response.statusCode == 200) {
        List<dynamic> dynamicItemList = decodedJson['items'];
        custname1.clear();
        custname1 =
            dynamicItemList.map((e) => custname.fromJson(e)).toList();
        notifyListeners();

        print('customer l: ${custname1.length}');
        return custname1;
      }
    } catch (e) {
      // ignore: avoid_print
      print('Exception: $e'); // Print the actual exception message
    } finally {
      setLoader(false);
    }

    setLoader(false);
    return custname1;
  }
}