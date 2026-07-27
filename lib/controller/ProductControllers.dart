

import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

// class ProductsController extends ChangeNotifier {
//   // final List<Map<String, String>> _products = [
//   //   {
//   //     'name': 'CRISPY CHICKEN STRIPS 600g',
//   //     'uom': 'PKT',
//   //     'cbal': '500',
//   //     'tstock': '300',
//   //     'diff': '200',
//   //     'price': '400',
//   //     'Physical Stock': '102',
//   //     'return': '12',
//   //     'Sale': '1',
//   //     'damaged': '9',
//   //     "expire": "1"
//   //   },
//   //   {
//   //     'name': 'Nuggets 1000',
//   //     'uom': 'PKT',
//   //     'cbal': '500',
//   //     'tstock': '300',
//   //     'diff': '200',
//   //     'price': '300',
//   //     'Physical Stock': '802',
//   //     'return': '08',
//   //     'Sale': '13',
//   //     'damaged': '14',
//   //     "expire": "3"
//   //   },
//   //   {
//   //     'name': 'Kabab 500',
//   //     'uom': 'PKT',
//   //     'cbal': '500',
//   //     'tstock': '0',
//   //     'diff': '0',
//   //     'price': '600',
//   //     'Physical Stock': '602',
//   //     'return': '07',
//   //     'Sale': '5',
//   //     'damaged': '3',
//   //     "expire": "6"
//   //   },
//   //   {
//   //     'name': 'Kabab 1000',
//   //     'uom': 'PKT',
//   //     'cbal': '508',
//   //     'tstock': '0',
//   //     'diff': '0',
//   //     'price': '700',
//   //     'Physical Stock': '902',
//   //     'return': '04',
//   //     'Sale': '30',
//   //     'damaged': '1',
//   //     "expire": "10"
//   //   },
//   //   {
//   //     'name': 'Donets 500',
//   //     'uom': 'PKT',
//   //     'cbal': '590',
//   //     'tstock': '0',
//   //     'diff': '0',
//   //     'price': '800',
//   //     'Physical Stock': '120',
//   //     'return': '03',
//   //     'Sale': '2',
//   //     'damaged': '7',
//   //     "expire": "5"
//   //   },
//   // ];
//
//   List<Map<String, String>> get products => _products;
//
//   void addProduct(Map<String, String> product) {
//     Product_model.add(product);
//     notifyListeners();
//   }
//
//   void removeProduct(int index) {
//     _products.removeAt(index);
//     notifyListeners();
//   }
// }

import 'package:http/http.dart' as http;
import 'package:retail_audit_app/models/IMprestPostModel.dart';
import 'package:retail_audit_app/models/ItemsDetail_Model.dart';
import 'package:retail_audit_app/ui/StockTake/Imprest/Imprest.dart';
import 'dart:convert';

import '../models/StocktakePostModel.dart';
import '../ui/StockTake/Report/ReportHome.dart';
import '../ui/StockTake/SocktakeHome/stocktake report.dart';

class ProductsController extends ChangeNotifier {
  List<Product_model> products = [];
  List<MasterDetail> products1 = [];
  int ?data;
  bool isLoading = false;
  String baseUrl = 'http://203.99.177.139:8080/ords/sabroso_ords';
  // List<Product_model> get products => _products;
  setLoader(bool value) {
    isLoading = value;
    notifyListeners(); // Notify UI updates
  }
  Future<List<Object>> getAuditorDivision({
     String? branch_id,
     String? store_id,
     String? item_code_1,
     String? item_code_2,
     String? sdate,
    String ? edate
  }) async {
    // if (branch_id!.length == 0 || branch_id.isEmpty ||
    //     store_id!.length == 0 || store_id.isEmpty ||
    //     sdate!.length == 0 || sdate.isEmpty) {
    //   return await getdetailsproductbyid(); // 🔁 call second API directly
    // }
    const int maxRetries = 3;
    int retryCount = 0;
    final baseurl='http://portal.sabirsgroup.com:8184/ords/sabroso_ords/NEW_MODULE/stock_ledger';
    while (retryCount < maxRetries) {
      try {
        isLoading = true;
        notifyListeners();
        setLoader(true);


        Map<String, String?> params;
        print("item_code_1 کی ویلیو: $item_code_1");
        print("item_code_2 کی ویلیو: $item_code_2");

        bool bothAtLeastFive = (item_code_1?.length ?? 0) >= 5 && (item_code_2?.length ?? 0) >= 5;

        if (bothAtLeastFive) {
          params = {
            "branch_id": "$branch_id",
            "store_id": "$store_id",
            "item_code_1": item_code_1,
            "item_code_2": item_code_2,
            "sdate": "$sdate",
            "edate": "$edate"
          };
          print("✅ Params (both codes length == 5): $params");
        } else {
          params = {
            "branch_id": "$branch_id",
            "store_id": "$store_id",
            "sdate": "$sdate",
            "edate": "$edate"
          };
          print("⚠️ Params (either code missing or length != 5): $params");
        }


        print("$params:::");
        Uri uri = Uri.parse(baseurl).replace(
          queryParameters: Map.fromEntries(
            params.entries.where((e) => e.value != null),
          ),
        );
        // Uri uri = Uri.parse(baseurl).replace(
        //   queryParameters: Map.fromEntries(
        //     params.entries.where((e) => e.value != null),
        //   ),
        // );
        // final uri = Uri.http(
        //   'portal.sabirsgroup.com:8184',
        //   '/ords/sabroso_ords/NEW_MODULE/stock_ledger',
        //   queryParameters,
        // );

        print('Calling URI: $uri');

        final response = await http.get(uri).timeout(
          const Duration(seconds: 2000),
        );

        print("Status Code: ${response.statusCode}");
        print("Body: ${response.body}");

        if (response.statusCode == 200) {
          final decodedJson = jsonDecode(response.body);
          final remarksData = decodedJson['items'] as List;
          products = remarksData.map((e) => Product_model.fromJson(e)).toList();
          products.sort((a, b) {
            bool aIsCapital = a.closingBalance.toString().toLowerCase() == 'capital';
            bool bIsCapital = b.closingBalance.toString().toLowerCase() == 'capital';

            if (aIsCapital && !bIsCapital) return -1;
            if (!aIsCapital && bIsCapital) return 1;

            return b.closingBalance.toString().compareTo(a.closingBalance.toString()); // Stock ID descending
          });

          notifyListeners();
          return products;
        } else {
          print('Error: ${response.statusCode} - ${response.body}');
          throw Exception('Failed to load data');
        }
      } catch (e) {
        retryCount++;
        print('Attempt $retryCount failed: $e');
        await Future.delayed(const Duration(seconds: 2));
        if (retryCount == maxRetries) return [];
      } finally {
        setLoader(false);
      }
    }

    return [];
  }
  Future<List<MasterDetail>> getdetailsproductbyid({
    String? Stock_id,
  }) async {
    const int maxRetries = 3;
    int retryCount = 0;

    while (retryCount < maxRetries) {
      try {
        isLoading = true;
        notifyListeners();
        setLoader(true);

        final queryParameters = {
          'stock_id': Stock_id ?? '',
        };

        final uri = Uri.http(
          '119.63.139.121:8081',
          '/ords/sabroso_ords/audit/audit_detail_get',
          {'stock_id': Stock_id ?? ''},
        );


        print('Calling URI Details: $uri');

        final response = await http.get(uri).timeout(
          const Duration(seconds: 200),
        );

        print("Status Code: ${response.statusCode}");
        print("Body: ${response.body}");

        if (response.statusCode == 200) {
          final decodedJson = jsonDecode(response.body);
          final remarksData = decodedJson['items'] as List;
          products1 = remarksData.map((e) => MasterDetail.fromJson(e)).toList();

          products1.sort((a, b) {
            bool aIsCapital = a.closingBalance.toString().toLowerCase() == 'capital';
            bool bIsCapital = b.closingBalance.toString().toLowerCase() == 'capital';

            if (aIsCapital && !bIsCapital) return -1;
            if (!aIsCapital && bIsCapital) return 1;

            return b.closingBalance.toString().compareTo(a.closingBalance.toString()); // Stock ID descending
          });
          notifyListeners();
          print("Products list comming :::::::::: $decodedJson");
          return products1;
        } else {
          print('Error: ${response.statusCode} - ${response.body}');
          throw Exception('Failed to load data');
        }
      } catch (e) {
        retryCount++;
        print('Attempt $retryCount failed: $e');
        await Future.delayed(const Duration(seconds: 2));
        if (retryCount == maxRetries) return [];
      } finally {
        setLoader(false);
      }
    }

    return [];
  }

  Future<String?> postStockTake1(StockTakePostModel model, BuildContext context) async {
    try {
      print("Final Payload: ${jsonEncode(model.toJson())}");
      final res1 = jsonEncode(model.toJson());
      print("modelcheck123456:$res1");

      final response = await http.post(
        Uri.parse('http://119.63.139.121:8081/ords/sabroso_ords/audit/insertion'),
        headers: {
          'Content-Type': 'application/json',
        },
        body: res1,
      );
      print("Response status12: ${response.statusCode}");
      print("Response body12: ${response.body}");

      if (response.statusCode == 200) {
        print('StockTake posted successfully!');
        print('Response afte12r: ${response.body}');
        Fluttertoast.showToast(msg: "Record Updated Successfully");
        final data1 = jsonDecode(response.body);
        String? auditId = data1['audit_id']; // Extract the audit_id
        print("audit_id is ::: $auditId");
        return auditId; // Return the audit_id
      } else {
        Fluttertoast.showToast(msg: "Failed to post StockTake: ${response.statusCode}");
        return null; // Return null on non-200 status
      }
    } catch (e) {
      print('Exception occurred123: $e');
      Fluttertoast.showToast(msg: "Error: $e");
      return null; // Return null on exception
    }
  }
  //checj
  Future<int?> postStockTake(StockTakePostModel model, BuildContext context) async {
    try {
      print("Final Payload: ${jsonEncode(model.toJson())}");
      final res1 = jsonEncode(model.toJson());
      print("modelcheck123456:$res1");

      final response = await http.post(
        Uri.parse('http://119.63.139.121:8081/ords/sabroso_ords/audit/insertion'),
        headers: {
          'Content-Type': 'application/json',
        },
        body: res1,
      );
      print("Response status12: ${response.statusCode}");
      print("Response body12: ${response.body}");

      if (response.statusCode == 200) {
        print('StockTake posted successfully!');
        print('Response afte12r: ${response.body}');
        Fluttertoast.showToast(msg: "Record Updated Successfully");
        final data1 = jsonDecode(response.body);
        int? auditId = data1['audit_id']; // Extract the audit_id
        print("audit_id is ::: $auditId");

        return auditId; // Return the audit_id
      } else {
        Fluttertoast.showToast(msg: "Failed to post StockTake: ${response.statusCode}");
        return null; // Return null on non-200 status
      }
    } catch (e) {
      print('Exception occurred123: $e');
      Fluttertoast.showToast(msg: "Error: $e");
      return null; // Return null on exception
    }
  }
  // Future<dynamic> postStockTake(StockTakePostModel model,BuildContext context,
  //     //int? Stockid,String? sdate,String? Branch_id,String ?Storeid
  //     ) async {
  //   try {
  //     print("Final Payload: ${jsonEncode(model.toJson())}");
  //
  //     final res1 = jsonEncode(model.toJson());
  //     print("modelcheck123456:$res1");
  //     final response = await http.post(
  //       Uri.parse('http://119.63.139.121:8081/ords/sabroso_ords/audit/insertion'),
  //       headers: {
  //         'Content-Type': 'application/json',
  //       },
  //       body: res1,
  //     );
  //     print("Response status12: ${response.statusCode}");
  //     print("Response body12: ${response.body}");
  //
  //     if (response.statusCode == 200) {
  //       print('StockTake posted successfully!');
  //      print('Response afte12r: ${response.body}');
  //       Fluttertoast.showToast(msg: "Recrd Updated SuccessFully");
  //        final data1 = jsonDecode(response.body);
  //        data=data1['audit_id'];
  //        print("data is :::$data");
  //     }
  //   } catch (e) {
  //     print('Exception occurred123: $e');
  //     return null;
  //   }
  // }
  Future<void> postImprest(IMprestPostmodel model,BuildContext context,
      //int? Stockid,String? sdate,String? Branch_id,String ?Storeid
      ) async {
    const String apiUrl = 'http://119.63.139.121:8081/ords/sabroso_ords/audit/insertion'; // 🔁 Replace with your API URL

    try {
      print("modelcheck2233:$model");
      final res = jsonEncode(model.toJson());

      final response = await http.post(
        Uri.parse(apiUrl),
        headers: {
          'Content-Type': 'application/json',
        },
        body: res,

      );
      print("bodycheck2 ${res}");
      print('Response body Beforecheck : ${response.body}');
      if (response.statusCode == 200) {
        print('StockTake posted successfully!');
        print('Response after: ${response.body}');
        Fluttertoast.showToast(msg: "Recrd Updated SuccessFully");
        Navigator.push(context,MaterialPageRoute(builder: (context) => ReportHomeScreen(),));
      }
    } catch (e) {
      print('Exception occurred: $e');
    }
  }
  void addProduct(Product_model product) {
    products.add(product);
    notifyListeners();
  }
  void removeProduct(int index) {
    products.removeAt(index);
    notifyListeners();
  }
}

class Product_model {
  String? itemCode;
  String? itemDesc;
  String? uom;
  double? weigtinkgs;
  int? itemId;
  int? closingBalance;
  int? tStock;
  int? differ;

  Product_model(
      {this.itemCode,
        this.itemDesc,
        this.uom,
        this.weigtinkgs,
        this.itemId,
        this.closingBalance,
        this.tStock,
        this.differ});
  Product_model.fromJson(Map<String, dynamic> json) {
    itemCode = json['item_code'];
    itemDesc = json['item_desc'];
    uom = json['uom'];
    weigtinkgs = json['weight_in_kg'] != null ? (json['weight_in_kg'] as num).toDouble() : null;
    itemId = json['item_    id'] is int ? json['item_id'] : int.tryParse(json['item_id'].toString());
    closingBalance = json['clos_packet_qty'] is int
          ? json['clos_packet_qty']
        : (json['clos_packet_qty'] is double ? (json['clos_packet_qty'] as double).toInt() : null);
    tStock = json['t_stock'] is int
        ? json['t_stock']
        : (json['t_stock'] is double ? (json['t_stock'] as double).toInt() : null);
    differ = json['differ'] is int
        ? json['differ']
        : (json['differ'] is double ? (json['differ'] as double).toInt() : null);
  }


  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['item_code'] = this.itemCode;
    data['item_desc'] = this.itemDesc;
    data['uom'] = this.uom;
    data['weight_in_kg'] = this.weigtinkgs;
    data['item_id'] = this.itemId;
    data['clos_packet_qty'] = this.closingBalance;
    data['t_stock'] = this.tStock;
    data['differ'] = this.differ;
    return data;
  }
}

