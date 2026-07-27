import 'package:flutter/cupertino.dart';
import '../../Model/cashdata.dart';
import '../../Model/itemdata.dart';
import '../../Model/updatecash.dart';
import '../../services/Apiresponse.dart';
import '../../widget/appbar_widget.dart';


class CashFormRepository extends ChangeNotifier {
  bool isLoading = false;
  setLoading(bool v) {
    isLoading = v;
    notifyListeners();
  }

  Future<bool> Cashformapply(dynamic stockdata) async {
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

  Future<CashStock?> fetchCashLedger({
    required String branchId,
    required String sDate,
    required String eDate,
  }) async {
    final url =
        "http://portal.sabirsgroup.com:8184/ords/sabroso_ords/NEW_MODULE/cash_sale?START_DATE=$sDate&END_DATE=$eDate&branch_id=$branchId";
    try {
      final response = await ApiCalls.getdata(url: url, body: {});
      if (response != null) {
        return CashStock.fromJson(response);
      }
    } catch (e) {
      print("StockLedger Error: $e");
    }
    return null;
  }



  Future<CashSaleResponse?> fetchCashLedgerupdate({
    required dynamic stockid,
  }) async {
    final url =
        "http://119.63.139.121:8081/ords/sabroso_ords/audit/get_cash_sale?stock_id=$stockid";
    try {
      final response = await ApiCalls.post(url: url, body: {});
      if (response != null) {
        return CashSaleResponse.fromJson(response);
      }
    } catch (e) {
      print("StockLedger Error: $e");
    }
    return null;
  }


}