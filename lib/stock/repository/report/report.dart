import 'package:flutter/cupertino.dart';
import 'package:retail_audit_app/stock/Model/report.dart';
import '../../Model/cashdata.dart';
import '../../Model/itemdata.dart';
import '../../services/Apiresponse.dart';
import '../../widget/appbar_widget.dart';


class ReportformRepository extends ChangeNotifier {
  bool isLoading = false;
  setLoading(bool v) {
    isLoading = v;
    notifyListeners();
  }

  // Future<bool> Cashformapply(dynamic stockdata) async {
  //   try {
  //     print("📦 Sending cashdata: $stockdata");
  //     setLoading(true);
  //
  //     final result = await ApiCalls.post(
  //       url: "http://119.63.139.121:8081/ords/sabroso_ords/audit/insertion",
  //       body: stockdata,
  //     );
  //
  //     print('📩 API Response: $result');
  //
  //     if (result != null && result['Status'] == 2) {
  //       ShowToast.msg(result['Message'] ?? 'Success');
  //       return true;
  //     } else if (result != null && result['Message'] != null) {
  //       ShowToast.msg(result['Message']);
  //     } else {
  //       ShowToast.msg('Unexpected response from server');
  //     }
  //   } catch (e) {
  //     ShowToast.msg('Error: ${e.toString()}');
  //   } finally {
  //     setLoading(false);
  //   }
  //   return false;
  // }

  Future<ReportResponse?> fetchreportLedger({
    required String branchId,
    required String sDate,
    required String eDate,
  }) async {
    final url =
        "http://119.63.139.121:8081/ords/sabroso_ords/audit/AUDIT_TAKE_FORM_GET_MASTER?branch_id=$branchId&sdate=$sDate&edate=$eDate";
    try {
      final response = await ApiCalls.getdata(url: url, body: {});
      if (response != null) {
        return ReportResponse.fromJson(response);
      }
    } catch (e) {
      print("StockLedger Error: $e");
    }
    return null;
  }

}