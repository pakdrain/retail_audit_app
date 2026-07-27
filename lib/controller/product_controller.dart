import 'package:flutter/cupertino.dart';
import 'package:retail_audit_app/controller/Apiresponses.dart';

import '../models/product_models.dart';




class ProductController extends ChangeNotifier {
  List<Products> products = [];
  List<Products> productSea = [];
  List<Products> productsList = [];
  List<Products> stockReturnProducts = [];
  bool isLoading = false;
  Products product=Products();
  setLoader(bool value) {
    isLoading = value;
    notifyListeners();
  }
  String baseUrl = 'http://portal.sabirsgroup.com:8184/ords/sabroso_ords/flut_retail_audit';
  String productEndPoint({String? query, int? offset}) =>
      query == null
          ? '$baseUrl/inv-items?offset=$offset'
          : '$baseUrl/inv-items?search_term=$query'
  ;

  String productEndPointsearch({String? query, int? offset, required String empNo,created_branch}) =>
      query == null
          ? '$baseUrl/items?emp_no=$empNo&offset=$offset&price_from=0&created_branch=$created_branch'
          : '$baseUrl/items?search_term=$query&emp_no=$empNo&price_from=0&created_branch=$created_branch'
  ;
  Future<List<Products>> getAllProducts({int? offset, String? query}) async {
    // final empNo = AppPreferences.getString(AppPreferences.empNo);
    // final branch = AppPreferences.getString(AppPreferences.branch);
    try {
      setLoader(true);
      final result = await ApiCalls.get(
        url:
        productEndPoint(query: query, offset: offset ?? 0),
        // headers: {'Content-Type': "Application/json"},
      );
      products.clear();
      List<dynamic> dynamicList = result['items'];
      products = dynamicList.map((e) => Products.fromJson(e)).toList();
      print("items length: ${products.length}");

      return products;
    } catch (e) {
      debugPrint(e.toString());
      // ShowToast.msg('Products not retrieved!');
    } finally {
      setLoader(false);
    }
    return [];
  }
  Future<List<Products>> getAllProduct({String? query}) async {
    try {
      setLoader(true);
      final result = await ApiCalls.get(url: productEndPoint(query: query ?? "", offset: 0));

      products.clear();
      List<dynamic> dynamicList = result['items'];
      products = dynamicList.map((e) => Products.fromJson(e)).toList();

      return products;
    } catch (e) {
      debugPrint(e.toString());
    } finally {
      setLoader(false);
    }
    return [];
  }


  Future<List<Products>> getAllProductSea({int? offset, String? query}) async {
    // final empNo = AppPreferences.getString(AppPreferences.empNo);
    // final branch = AppPreferences.getString(AppPreferences.branch);

    try {
      setLoader(true);
      final result = await ApiCalls.get(
        url:
        productEndPointsearch(query: query, offset: offset ?? 0, empNo: "006965",created_branch: "0047"),
        headers: {'Content-Type': "Application/json"},
      );
      productSea.clear();
      List<dynamic> dynamicList = result['items'];
      productSea = dynamicList.map((e) => Products.fromJson(e)).toList();
      print("items length: ${productSea.length}");

      return productSea;
    } catch (e) {
      debugPrint(e.toString());
      // ShowToast.msg('Products not retrieved!');
    } finally {
      setLoader(false);
    }
    return [];
  }



}