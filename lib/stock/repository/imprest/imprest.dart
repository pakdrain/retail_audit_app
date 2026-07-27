import 'package:flutter/cupertino.dart';
import '../../Model/cashdata.dart';
import '../../Model/imprestdata.dart';
import '../../Model/itemdata.dart';
import '../../services/Apiresponse.dart';
import '../../widget/appbar_widget.dart';


class ImprestFormRepository extends ChangeNotifier {
  bool isLoading = false;
  setLoading(bool v) {
    isLoading = v;
    notifyListeners();
  }
  Future<bool> imprestformapplyupdate(dynamic stockdata) async {
    try {
      print("📦 Sending cashdata: $stockdata");
      setLoading(true);

      final result = await ApiCalls.post(
        url: "http://119.63.139.121:8081/ords/sabroso_ords/audit/insertion",
        body: stockdata,
      );
      print('📩 API Response: $result');

      if (result != null && result['Status'] == 2) {
        ShowToast.msg(result['Message'] ?? 'Success');
        return true;
      } else if (result != null && result['Message'] != null) {
        ShowToast.msg(result['Message']);
      } else {
        ShowToast.msg('Unexpected response from server');
      }
    } catch (e) {
      ShowToast.msg('Error: ${e.toString()}');
    } finally {
      setLoading(false);
    }
    return false;
  }
  Future<bool> imprestformapply(dynamic stockdata) async {
    try {
      print("📦 Sending cashdata: $stockdata");
      setLoading(true);
      final result = await ApiCalls.post(
        url: "http://119.63.139.121:8081/ords/sabroso_ords/audit/insertion",
        body: stockdata,
      );
      print('📩 API Response: $result');
      if (result != null && result['Status'] == 2) {
        ShowToast.msg(result['Message'] ?? 'Success');
        return true;
      } else if (result != null && result['Message'] != null) {
        ShowToast.msg(result['Message']);
      } else {
        ShowToast.msg('Unexpected response from server');
      }
    } catch (e) {
      ShowToast.msg('Error: ${e.toString()}');
    } finally {
      setLoading(false);
    }
    return false;
  }
  Future<ImprestModel?> fetchimprestupdate({
    required dynamic stockid,
  }) async {
    final url =
        "http://119.63.139.121:8081/ords/sabroso_ords/audit/imprest?stock_id=$stockid";
    try {
      final response = await ApiCalls.getdata(url: url, body: {});
      if (response != null) {
        return ImprestModel.fromJson(response);
      }
    } catch (e) {
      print("StockLedger Error: $e");
    }
    return null;
  }

}