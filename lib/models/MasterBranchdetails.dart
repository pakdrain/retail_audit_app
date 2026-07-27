class MasterBranchdetails {
  int? stockId;
  String? auditNo;
  String? datee;
  double? cashBalance;
  int? imprest;
  double? differ;
  int? observation;
  String? branchName;

  MasterBranchdetails({
    this.stockId,
    this.auditNo,
    this.datee,
    this.cashBalance,
    this.imprest,
    this.differ,
    this.observation,
    this.branchName,
  });

  MasterBranchdetails.fromJson(Map<String, dynamic> json) {
    stockId = json['stock_id'];
    auditNo = json['audit_no']?.toString();
    datee = json['datee'];
    cashBalance = (json['cash_balance'] as num?)?.toDouble(); // <--- fix
    imprest = json['imprest'];
    differ = (json['differ'] as num?)?.toDouble(); // <--- fix
    observation=json['observation'];
    branchName = json['branch_name'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['stock_id'] = stockId;
    data['audit_no'] = auditNo;
    data['datee'] = datee;
    data['cash_balance'] = cashBalance;
    data['imprest'] = imprest;
    data['differ'] = differ;
    data['observation'] = observation;
    data['branch_name'] = branchName;
    return data;
  }
}
