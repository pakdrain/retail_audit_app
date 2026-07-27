import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;


import '../models/ar_customers_models.dart';

class ArCustomersController extends ChangeNotifier {
  List<ArCustomers> arCustomersList = [];
  List<ArCustomers> filteredSalePersons = [];

  List<CityOfCustomers> cityLists = [];
  bool isLoading = false;
  String baseUrl = 'http://portal.sabirsgroup.com:8184/ords/sabroso_ords';
  String url = 'http://portal.sabirsgroup.com:8184/ords/sabroso_ords';
  setLoader(bool value) {
    isLoading = value;
    // notifyListeners();
  }

  Future<dynamic> getCustomerData({
    int? salesPersonId,
  }) async {
    try {
      setLoader(true);
      final response = await http.get(
        Uri.parse(
            '$baseUrl/flut_retail_audit/ar_customers?sp_id=$salesPersonId'),
      );

      final decodedJson = jsonDecode(response.body);

      // ignore: avoid_print
      print(' availability response: ${response.body}');
      if (response.statusCode == 200) {
        List<dynamic> dynamicItemList = decodedJson['items'];
        arCustomersList.clear();
        arCustomersList =
            dynamicItemList.map((e) => ArCustomers.fromJson(e)).toList();
        notifyListeners();

        print('customer l: ${arCustomersList.length}');
        return arCustomersList;
      }
    } catch (e) {
      // ignore: avoid_print
      print('Exception: $e'); // Print the actual exception message
    } finally {
      setLoader(false);
    }

    setLoader(false);
    return arCustomersList;
  }

  Future<dynamic> getCloseCustomerData({
    String? city,
    int? regions,
    String? customerType,
    int? customer_id,
  }) async {
    try {
      final customeUrl = customerType != null
          ? '$baseUrl/flut_retail_audit/close_ar_customer?region=$regions&city=$city&customer_type=$customerType'
          : '$baseUrl/flut_retail_audit/close_ar_customer?region=$regions&city=$city';
      setLoader(true);
      print(' survey url: $customeUrl');

      final response = await http.get(
        Uri.parse(customeUrl),
      );

      final decodedJson = jsonDecode(response.body);

      // ignore: avoid_print
      print('close customer data: ${response.body}');
      if (response.statusCode == 200) {
        List<dynamic> dynamicItemList = decodedJson['items'];
        arCustomersList.clear();
        arCustomersList =
            dynamicItemList.map((e) => ArCustomers.fromJson(e)).toList();
        notifyListeners();
        print('availabilty data: ${arCustomersList.length}');
        return arCustomersList;
      }
    } catch (e) {
      // ignore: avoid_print
      print('Exception: $e'); // Print the actual exception message
    } finally {
      setLoader(false);
    }

    setLoader(false);
    return arCustomersList;
  }

  Future<dynamic> getCityOfCustomers({
    int? regions,
  }) async {
    try {
      setLoader(true);

      String url;
      if (regions != null) {
        url =
        'http://119.63.139.121:8081/ords/sabroso_ords/flutter-retail-audit/city_ar_customer?region=$regions';
      } else {
        url =
        'http://119.63.139.121:8081/ords/sabroso_ords/flutter-retail-audit/city_ar_customer';
      }

      final response = await http.get(Uri.parse(url));

      print(' city response: ${response.body}');

      if (response.statusCode == 200) {
        List<dynamic> dynamicItemList =
        json.decode(response.body)['items']; // Decode the JSON response
        cityLists.clear();
        cityLists =
            dynamicItemList.map((e) => CityOfCustomers.fromJson(e)).toList();
        notifyListeners();

        print('city : ${cityLists.length}');
        return cityLists;
      } else {
        // Handle non-200 status codes
        print('Error: ${response.statusCode}');
      }
    } catch (e) {
      print('Exception: $e'); // Print the actual exception message
    } finally {
      setLoader(false);
    }

    return cityLists;
  }


  List<SubCustomerModel> subCustomerList = [];

  Future<dynamic> getSubCustomers({
    int? parentId,
  }) async {
    try {
      setLoader(true);

      final response = await http.get(
        Uri.parse(
            '$baseUrl/HR-ADMIN/Sub_Customers?parent_id=$parentId'),
      );

      final decodedJson = jsonDecode(response.body);

      print('Sub customer response: ${response.body}');

      if (response.statusCode == 200) {
        List<dynamic> dynamicItemList = decodedJson['items'];

        subCustomerList.clear();

        subCustomerList =
            dynamicItemList.map((e) => SubCustomerModel.fromJson(e)).toList();

        notifyListeners();

        return subCustomerList;
      }
    } catch (e) {
      print('Exception: $e');
    } finally {
      setLoader(false);
    }

    return subCustomerList;
  }
}


class SubCustomerModel {
  int? subCustomerId;
  String? customerName;
  dynamic extraPrice;
  int? parentId;
  int? createdBy;
  String? createdDate;
  int? updatedBy;
  String? updatedDate;

  SubCustomerModel({
    this.subCustomerId,
    this.customerName,
    this.extraPrice,
    this.parentId,
    this.createdBy,
    this.createdDate,
    this.updatedBy,
    this.updatedDate,
  });

  factory SubCustomerModel.fromJson(Map<String, dynamic> json) {
    return SubCustomerModel(
      subCustomerId: json['sub_customer_id'],
      customerName: json['customer_name'],
      extraPrice: json['extra_price'],
      parentId: json['parent_id'],
      createdBy: json['created_by'],
      createdDate: json['created_date'],
      updatedBy: json['updated_by'],
      updatedDate: json['updated_date'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "sub_customer_id": subCustomerId,
      "customer_name": customerName,
      "extra_price": extraPrice,
      "parent_id": parentId,
      "created_by": createdBy,
      "created_date": createdDate,
      "updated_by": updatedBy,
      "updated_date": updatedDate,
    };
  }
}