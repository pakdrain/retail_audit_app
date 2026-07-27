class ReportItem {
  final int stockId;
  final String datee;
  final String auditNo;
  final double cashBalance;
  final double imprest;
  final double observation;
  final String branchName;
  final String filFromDate;
  final String filToDate;
  final String strFilFromDate;
  final String strFilToDate;
  final String branchId;

  ReportItem({
    required this.stockId,
    required this.datee,
    required this.auditNo,
    required this.cashBalance,
    required this.imprest,
    required this.observation,
    required this.branchName,
    required this.filFromDate,
    required this.filToDate,
    required this.strFilFromDate,
    required this.strFilToDate,
    required this.branchId,
  });

  factory ReportItem.fromJson(Map<String, dynamic> json) {
    return ReportItem(
      stockId: json['stock_id'] ?? 0,
      datee: json['datee'] ?? '',
      auditNo: json['audit_no'] ?? '',
      cashBalance: (json['cash_balance'] ?? 0).toDouble(),
      imprest: (json['imprest'] ?? 0).toDouble(),
      observation: (json['observation'] ?? 0).toDouble(),
      branchName: json['branch_name'] ?? '',
      filFromDate: json['fil_from_date'] ?? '',
      filToDate: json['fil_to_date'] ?? '',
      strFilFromDate: json['str_fil_from_date'] ?? '',
      strFilToDate: json['str_fil_to_date'] ?? '',
      branchId: json['branch_id']?.toString() ?? '',   // ✅ handle int/string
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'stock_id': stockId,
      'datee': datee,
      'audit_no': auditNo,
      'cash_balance': cashBalance,
      'imprest': imprest,
      'observation': observation,
      'branch_name': branchName,
      'fil_from_date': filFromDate,
      'fil_to_date': filToDate,
      'str_fil_from_date': strFilFromDate,
      'str_fil_to_date': strFilToDate,
      'branch_id': branchId,   // ✅ added in JSON
    };
  }
}

class ReportResponse {
  final List<ReportItem> items;

  ReportResponse({required this.items});

  factory ReportResponse.fromJson(Map<String, dynamic> json) {
    return ReportResponse(
      items: (json['items'] as List<dynamic>? ?? [])
          .map((item) => ReportItem.fromJson(item))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'items': items.map((item) => item.toJson()).toList(),
    };
  }
}
