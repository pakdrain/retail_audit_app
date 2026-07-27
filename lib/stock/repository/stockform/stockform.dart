import 'package:flutter/cupertino.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../Model/itemdata.dart';
import '../../Model/updatestock.dart';
import '../../services/Apiresponse.dart';
import '../../widget/appbar_widget.dart';

class StockFormRepository extends ChangeNotifier {
  bool isLoading = false;
  int? auditId; // 🔹 Store auditId here

  void setLoading(bool v) {
    isLoading = v;
    notifyListeners();
  }

  Future<AuditResponse?> stockformapply(dynamic stockdata) async {
    try {
      print("📦 Sending stockdata: $stockdata");
      setLoading(true);

      final result = await ApiCalls.post(
        url: "http://119.63.139.121:8081/ords/sabroso_ords/audit/insertion",
        body: stockdata,
      );

      print('📩 API Response: $result');

      if (result != null && result['audit_id'] != null) {
        final auditResp = AuditResponse.fromJson(result);
        ShowToast.msg("Audit created: ID ${auditResp.auditId}");
        return auditResp;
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
    return null;
  }



Future<StockResponse?> fetchStockLedger({
    required String branchId,
    required String storeId,
    required String sDate,
    required String eDate,
  }) async {
    final url =
        "http://portal.sabirsgroup.com:8184/ords/sabroso_ords/NEW_MODULE/stock_ledger?branch_id=$branchId&store_id=$storeId&sdate=$sDate&edate=$eDate";
    try {
      final response = await ApiCalls.getdata(url: url, body: {});
      if (response != null) {
        return StockResponse.fromJson(response);
      }
    } catch (e) {
      print("StockLedger Error: $e");
    }
    return null;
  }



  Future<StockResponseupdate?> fetchStockLedgerupdate({
    required String storeId,
  }) async {
    final url =
        "http://119.63.139.121:8081/ords/sabroso_ords/audit/audit_detail_get?stock_id=$storeId";
    try {
      final response = await ApiCalls.getdata(url: url, body: {});
      if (response != null) {
        return StockResponseupdate.fromJson(response);
      }
    } catch (e) {
      print("StockLedger Error: $e");
    }
    return null;
  }

}
class AuditResponse {
  final int auditId;

  AuditResponse({required this.auditId});

  factory AuditResponse.fromJson(Map<String, dynamic> json) {
    return AuditResponse(
      auditId: json['audit_id'] ?? 0,
    );
  }
}
