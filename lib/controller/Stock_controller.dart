import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:http/http.dart' as http;

import 'package:retail_audit_app/models/images_model.dart';
import 'package:retail_audit_app/ui/widgets/navigation_bar.dart';

import '../models/Stock_Models.dart';


class StockRepository extends ChangeNotifier {
  List<Stock> orderList = [];
  List<Stock> GetStockList = [];
  List<Items> GetStockItemList = [];
  List<Stock> pendingOrders = [];
  List<StockImages> imagesDataList = [];
  List<Stock> postedOrders = [];
  List<Items> orderDetailItems = [];
  bool isLoading = false;
  int? stock_id;

  setLoader(bool value) {
    isLoading = value;
    notifyListeners();
  }

  String baseUrl = 'http://119.63.139.121:8081/ords/sabroso_ords';
  String PostStock() =>'$baseUrl/flutter-retail-audit/stock-audit'

  ;
  Future<dynamic> AddStock(Stock body,{context}) async {
    try {
      setLoader(true);
      print("request order: ${body.toJson()}");

      final resp = await http.post(
        Uri.parse(PostStock()),
        body: jsonEncode(body),
      );
      if (resp.statusCode == 200) {
        final decodedJson = jsonDecode(resp.body);
        stock_id = decodedJson['stock_mast_id']; // Ensure stock_id is extracted here
        return stock_id; // This should be the stock ID you want

        // Navigator.push(
        //   context,
        //   MaterialPageRoute(
        //       builder: (context) =>
        //       const BootomNavigation()),
        // );
        Fluttertoast.showToast(msg: "Stock added successfully!" );

      } else {
        Fluttertoast.showToast(msg: "Error: ${resp.body}" );

      }
    } catch (e) {
      Fluttertoast.showToast(msg: e.toString() );

    } finally {
      setLoader(false);
    }
  }
  Future<void> imagePutPostData(
      Map<String, dynamic> body, BuildContext context, int? Stock_id) async {
    try {
      setLoader(
          true); // Assuming this function is correctly defined elsewhere in your code

      final response = await http.post(
        Uri.parse(
            'http://119.63.139.121:8081/ords/sabroso_ords/flutter-retail-audit/stock-audit-images?idd=$Stock_id'),
        body: jsonEncode(body),
        headers: {'Content-Type': 'application/json'},
      );
      print('Response: ${response.body}');
      print('Status Code: ${response.statusCode}');
      if (response.statusCode == 200) {
        Fluttertoast.showToast(msg: "Stock created successfully!");
        Navigator.push(context, MaterialPageRoute(builder: (_) {
          return const BootomNavigation();
        }));


        print('Form submitted successfully');
        // Successful response, handle the data here
      } else {
        // Handle error
        Fluttertoast.showToast(msg: "Some Things Went Wrong!");
        print('Form not submitted. Status Code: ${response.statusCode}');
        // print('Error: ${response.reasonPhrase}');
      }
    } catch (error) {
      setLoader(false);
      // Handle network or other errors
      print('Error: $error');
    } finally {
      setLoader(false);
    }
  }


  Future<List<Stock>> getStockData({int? offset}) async {
    try {
      setLoader(true);
      final response = await http.get(
        offset != null
            ? Uri.parse(
            '$baseUrl/flutter-retail-audit/stock-audit?offset=$offset')
            : Uri.parse('$baseUrl/flutter-retail-audit/stock-audit'),
      );

      final decodedJson = jsonDecode(response.body);
      print('Decoded JSON: $decodedJson');

      if (response.statusCode == 200) {
        List<dynamic> dynamicItemList = decodedJson['items'];
        print('First Item from API: ${dynamicItemList.first}');
        GetStockList.clear();
        GetStockList =
            dynamicItemList.map((e) => Stock.fromJson(e)).toList();
        notifyListeners();
        print('GetStockList after update: ${GetStockList.first.SalePerson}');

        return GetStockList;
      }
    } catch (e) {
      print('Exceptioncheck: $e'); // Print the actual exception message
    } finally {
      setLoader(false);
    }

    setLoader(false);
    return GetStockList;
  }

  Future<StockImages> getStockImagesData({String? StockId}) async {
    try {
      setLoader(true);
      final response = await http.get(
        Uri.parse(
            'http://119.63.139.121:8081/ords/sabroso_ords/flutter-retail-audit/stock-audit-images?stock_mast_id=$StockId'),
      );
      final decodedJson = jsonDecode(response.body);

      // ignore: avoid_print
      print('images response: ${response.body}');
      if (response.statusCode == 200) {
        List<dynamic> dynamicItemList = decodedJson['items'];
        imagesDataList.clear();
        imagesDataList =
            dynamicItemList.map((e) => StockImages.fromJson(e)).toList();
        notifyListeners();

        print('retail_id: ${imagesDataList.first.stockId}');
        return imagesDataList[0];
      }
    } catch (e) {
      // ignore: avoid_print
      print('Exception: $e'); // Print the actual exception message
    } finally {
      setLoader(false);
    }

    return imagesDataList[0];
  }

  Future<dynamic> deleteStockMastData(
      BuildContext context, int? StockId) async {
    try {
      setLoader(true);
      notifyListeners();
      final response = await http.delete(
        Uri.parse(
            'http://119.63.139.121:8081/ords/sabroso_ords/flutter-retail-audit/stock-audit?stock_mast_id=$StockId'),
      );
      print(' survey response: ${response.body}');
      if (response.statusCode == 200) {
        Navigator.push(context, MaterialPageRoute(builder: (_) {
          return const BootomNavigation();
        }));
        Fluttertoast.showToast(msg: "Delete Successfully");
        // return surveryDataList;
      } else {
        Fluttertoast.showToast(msg: "Not Delete");
      }
    } catch (e) {
      print('Exception: $e'); // Print the actual exception message
    } finally {
      setLoader(false);
      notifyListeners();
    }

    //return surveryDataList;
  }

  Future<dynamic> deleteStockdetData(
      BuildContext context, int? StockId) async {
    try {
      setLoader(true);
      notifyListeners();
      final response = await http.delete(
        Uri.parse(
            'http://119.63.139.121:8081/ords/sabroso_ords/flutter-retail-audit/stock-audit-detail?stock_mast_id=$StockId'),
      );
      print(' survey response: ${response.body}');
      if (response.statusCode == 200) {
        Navigator.push(context, MaterialPageRoute(builder: (_) {
          return const BootomNavigation();
        }));
        Fluttertoast.showToast(msg: "Delete Successfully");
        // return surveryDataList;
      } else {
        Fluttertoast.showToast(msg: "Not Delete");
      }
    } catch (e) {
      print('Exception: $e'); // Print the actual exception message
    } finally {
      setLoader(false);
      notifyListeners();
    }

    //return surveryDataList;
  }

  Future<dynamic> deleteStockImagesData(
      BuildContext context, int? StockId) async {
    try {
      setLoader(true);
      notifyListeners();
      final response = await http.delete(
        Uri.parse(
            'http://119.63.139.121:8081/ords/sabroso_ords/flutter-retail-audit/stock-audit-images?stock_mast_id=$StockId'),
      );
      print(' survey response: ${response.body}');
      if (response.statusCode == 200) {
        Navigator.push(context, MaterialPageRoute(builder: (_) {
          return const BootomNavigation();
        }));
        Fluttertoast.showToast(msg: "Delete Successfully");
        // return surveryDataList;
      } else {
        Fluttertoast.showToast(msg: "Not Delete");
      }
    } catch (e) {
      print('Exception: $e'); // Print the actual exception message
    } finally {
      setLoader(false);
      notifyListeners();
    }

    //return surveryDataList;
  }

  Future<List<Items>> getStockDetData({int? stockId}) async {
    try {
      setLoader(true);
      final response = await http.get(
        Uri.parse('http://119.63.139.121:8081/ords/sabroso_ords/flutter-retail-audit/stock-audit-detail?stock_mast_id=$stockId'),
      );

      final decodedJson = jsonDecode(response.body);

      // ignore: avoid_print
      print(' survey response: ${response.body}');
      if (response.statusCode == 200) {
        List<dynamic> dynamicItemList = decodedJson['items'];
        GetStockItemList.clear();
        GetStockItemList =
            dynamicItemList.map((e) => Items.fromJson(e)).toList();
        notifyListeners();

        return GetStockItemList;
      }
    } catch (e) {
      print('Exceptioncheck: $e'); // Print the actual exception message
    } finally {
      setLoader(false);
    }

    setLoader(false);
    return GetStockItemList;
  }
}
// import 'dart:convert';
//
// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import 'package:fluttertoast/fluttertoast.dart';
// import 'package:http/http.dart' as http;
//
// import 'package:retail_audit_app/models/images_model.dart';
// import 'package:retail_audit_app/ui/widgets/navigation_bar.dart';
//
// import '../models/Stock_Models.dart';
//
//
// class StockRepository extends ChangeNotifier {
//   List<Stock> orderList = [];
//   List<Stock> GetStockList = [];
//   List<Items> GetStockItemList = [];
//   List<Stock> pendingOrders = [];
//   List<StockImages> imagesDataList = [];
//   List<Stock> postedOrders = [];
//   List<Items> orderDetailItems = [];
//   bool isLoading = false;
//   int? stock_id;
//
//   setLoader(bool value) {
//     isLoading = value;
//     notifyListeners();
//   }
//
//   String baseUrl = 'http://119.63.139.121:8081/ords/sabroso_ords';
//   String PostStock() =>'$baseUrl/flutter-retail-audit/stock-audit';
//
//   Future<dynamic> AddStock(Stock body,{context}) async {
//     try {
//       setLoader(true);
//       print("request order: ${body.toJson()}");
//
//       final resp = await http.post(
//         Uri.parse(PostStock()),
//         body: jsonEncode(body),
//       );
//       if (resp.statusCode == 200) {
//         final decodedJson = jsonDecode(resp.body);
//         stock_id = decodedJson['stock_mast_id']; // Ensure stock_id is extracted here
//         return stock_id; // This should be the stock ID you want
//
//         // Navigator.push(
//         //   context,
//         //   MaterialPageRoute(
//         //       builder: (context) =>
//         //       const BootomNavigation()),
//         // );
//         Fluttertoast.showToast(msg: "Stock added successfully!" );
//
//       } else {
//         Fluttertoast.showToast(msg: "Error: ${resp.body}" );
//
//       }
//     } catch (e) {
//       Fluttertoast.showToast(msg: e.toString() );
//
//     } finally {
//       setLoader(false);
//     }
//   }
//   Future<void> imagePutPostData(
//       Map<String, dynamic> body, BuildContext context, int? Stock_id) async {
//     try {
//       setLoader(
//           true); // Assuming this function is correctly defined elsewhere in your code
//
//       final response = await http.post(
//         Uri.parse(
//             'http://119.63.139.121:8081/ords/sabroso_ords/flutter-retail-audit/stock-audit-images?idd=$Stock_id'),
//         body: jsonEncode(body),
//         headers: {'Content-Type': 'application/json'},
//       );
//       print('Response: ${response.body}');
//       print('Status Code: ${response.statusCode}');
//       if (response.statusCode == 200) {
//         Fluttertoast.showToast(msg: "Stock created successfully!");
//         Navigator.push(context, MaterialPageRoute(builder: (_) {
//           return const BootomNavigation();
//         }));
//
//
//         print('Form submitted successfully');
//         // Successful response, handle the data here
//       } else {
//         // Handle error
//         Fluttertoast.showToast(msg: "Some Things Went Wrong!");
//         print('Form not submitted. Status Code: ${response.statusCode}');
//         // print('Error: ${response.reasonPhrase}');
//       }
//     } catch (error) {
//       setLoader(false);
//       // Handle network or other errors
//       print('Error: $error');
//     } finally {
//       setLoader(false);
//     }
//   }
//
//
//   Future<List<Stock>> getStockData({int? offset}) async {
//     try {
//       setLoader(true);
//       final response = await http.get(
//         offset != null
//             ? Uri.parse(
//             '$baseUrl/flutter-retail-audit/stock-audit?offset=$offset')
//             : Uri.parse('$baseUrl/flutter-retail-audit/stock-audit'),
//       );
//
//       final decodedJson = jsonDecode(response.body);
//       print('Decoded JSON: $decodedJson');
//
//       if (response.statusCode == 200) {
//         List<dynamic> dynamicItemList = decodedJson['items'];
//         print('First Item from API: ${dynamicItemList.first}');
//         GetStockList.clear();
//         GetStockList =
//             dynamicItemList.map((e) => Stock.fromJson(e)).toList();
//         notifyListeners();
//         print('GetStockList after update: ${GetStockList.first.SalePerson}');
//
//         return GetStockList;
//       }
//     } catch (e) {
//       print('Exceptioncheck: $e'); // Print the actual exception message
//     } finally {
//       setLoader(false);
//     }
//
//     setLoader(false);
//     return GetStockList;
//   }
//
//   Future<StockImages> getStockImagesData({String? StockId}) async {
//     try {
//       setLoader(true);
//       final response = await http.get(
//         Uri.parse(
//             'http://119.63.139.121:8081/ords/sabroso_ords/flutter-retail-audit/stock-audit-images?stock_mast_id=$StockId'),
//       );
//       final decodedJson = jsonDecode(response.body);
//
//       // ignore: avoid_print
//       print('images response: ${response.body}');
//       if (response.statusCode == 200) {
//         List<dynamic> dynamicItemList = decodedJson['items'];
//         imagesDataList.clear();
//         imagesDataList =
//             dynamicItemList.map((e) => StockImages.fromJson(e)).toList();
//         notifyListeners();
//
//         print('retail_id: ${imagesDataList.first.stockId}');
//         return imagesDataList[0];
//       }
//     } catch (e) {
//       // ignore: avoid_print
//       print('Exception: $e'); // Print the actual exception message
//     } finally {
//       setLoader(false);
//     }
//
//     return imagesDataList[0];
//   }
//
//   Future<dynamic> deleteStockMastData(
//       BuildContext context, int? StockId) async {
//     try {
//       setLoader(true);
//       notifyListeners();
//       final response = await http.delete(
//         Uri.parse(
//             'http://119.63.139.121:8081/ords/sabroso_ords/flutter-retail-audit/stock-audit?stock_mast_id=$StockId'),
//       );
//       print(' survey response: ${response.body}');
//       if (response.statusCode == 200) {
//         Navigator.push(context, MaterialPageRoute(builder: (_) {
//           return const BootomNavigation();
//         }));
//         Fluttertoast.showToast(msg: "Delete Successfully");
//         // return surveryDataList;
//       } else {
//         Fluttertoast.showToast(msg: "Not Delete");
//       }
//     } catch (e) {
//       print('Exception: $e'); // Print the actual exception message
//     } finally {
//       setLoader(false);
//       notifyListeners();
//     }
//
//     //return surveryDataList;
//   }
//
//   Future<dynamic> deleteStockdetData(
//       BuildContext context, int? StockId) async {
//     try {
//       setLoader(true);
//       notifyListeners();
//       final response = await http.delete(
//         Uri.parse(
//             'http://119.63.139.121:8081/ords/sabroso_ords/flutter-retail-audit/stock-audit-detail?stock_mast_id=$StockId'),
//       );
//       print(' survey response: ${response.body}');
//       if (response.statusCode == 200) {
//         Navigator.push(context, MaterialPageRoute(builder: (_) {
//           return const BootomNavigation();
//         }));
//         Fluttertoast.showToast(msg: "Delete Successfully");
//         // return surveryDataList;
//       } else {
//         Fluttertoast.showToast(msg: "Not Delete");
//       }
//     } catch (e) {
//       print('Exception: $e'); // Print the actual exception message
//     } finally {
//       setLoader(false);
//       notifyListeners();
//     }
//
//     //return surveryDataList;
//   }
//
//   Future<dynamic> deleteStockImagesData(
//       BuildContext context, int? StockId) async {
//     try {
//       setLoader(true);
//       notifyListeners();
//       final response = await http.delete(
//         Uri.parse(
//             'http://119.63.139.121:8081/ords/sabroso_ords/flutter-retail-audit/stock-audit-images?stock_mast_id=$StockId'),
//       );
//       print(' survey response: ${response.body}');
//       if (response.statusCode == 200) {
//         Navigator.push(context, MaterialPageRoute(builder: (_) {
//           return const BootomNavigation();
//         }));
//         Fluttertoast.showToast(msg: "Delete Successfully");
//         // return surveryDataList;
//       } else {
//         Fluttertoast.showToast(msg: "Not Delete");
//       }
//     } catch (e) {
//       print('Exception: $e'); // Print the actual exception message
//     } finally {
//       setLoader(false);
//       notifyListeners();
//     }
//
//     //return surveryDataList;
//   }
//
//   Future<List<Items>> getStockDetData({int? stockId}) async {
//     try {
//       setLoader(true);
//       final response = await http.get(
//         Uri.parse('http://119.63.139.121:8081/ords/sabroso_ords/flutter-retail-audit/stock-audit-detail?stock_mast_id=$stockId'),
//       );
//
//       final decodedJson = jsonDecode(response.body);
//
//       // ignore: avoid_print
//       print(' survey response: ${response.body}');
//       if (response.statusCode == 200) {
//         List<dynamic> dynamicItemList = decodedJson['items'];
//         GetStockItemList.clear();
//         GetStockItemList =
//             dynamicItemList.map((e) => Items.fromJson(e)).toList();
//         notifyListeners();
//
//         return GetStockItemList;
//       }
//     } catch (e) {
//       print('Exceptioncheck: $e'); // Print the actual exception message
//     } finally {
//       setLoader(false);
//     }
//
//     setLoader(false);
//     return GetStockItemList;
//   }
// // Future<dynamic> updateOrder(CustomerOrder order,{context}) async {
// //   try {
// //     setLoader(true);
// //
// //     final resp = await http.put(
// //       Uri.parse(EndPoints.customerOrder()),
// //       body: jsonEncode(order),
// //     );
// //     print("statuscodde: ${resp.statusCode} res: ${resp.body}");
// //     if (resp.statusCode == 200) {
// //       ShowToast.msg('Order updated!');
// //       // await getCustomerOrdersAll();
// //       notifyListeners();
// //       // Provider.of<OrderRepository>(context, listen: false)
// //       //     .getPendingOrders();
// //       //AppNav.pushAndRemoveUntil(Get.context!, page: OrderPendingCard());
// //
// //       Get.back();
// //     } else {
// //       ShowToast.msg("Error: ${resp.body}");
// //     }
// //   } catch (e) {
// //     ShowToast.msg(e.toString());
// //   } finally {
// //     setLoader(false);
// //   }
// // }
// //
//
//
//
//
//
//
// }