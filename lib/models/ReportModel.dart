class REPORTMODEL {
  int? stockId;
  String? auditNo;
  int? cashBalance;
  int? imprest;
  int? differ;
  int? observation;
  String? branchName;

  REPORTMODEL(
      {this.stockId,
        this.auditNo,
        this.cashBalance,
        this.imprest,
        this.differ,
        this.observation,
        this.branchName});

  REPORTMODEL.fromJson(Map<String, dynamic> json) {
    stockId = json['stock_id'];
    auditNo = json['audit_no'];
    cashBalance = json['cash_balance'];
    imprest = json['imprest'];
    differ = json['differ'];
    observation = json['observation'];
    branchName = json['branch_name'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['stock_id'] = this.stockId;
    data['audit_no'] = this.auditNo;
    data['cash_balance'] = this.cashBalance;
    data['imprest'] = this.imprest;
    data['differ'] = this.differ;
    data['observation'] = this.differ;
    data['branch_name'] = this.observation;
    return data;
  }
}