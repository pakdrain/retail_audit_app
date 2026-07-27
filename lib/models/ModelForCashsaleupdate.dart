class CashSaleModel {
  int? stockId;
  String? auditNo;
  int? customerId;
  String? customerName;
  String? cashBalance;
  String? imprest;
  String? difference;
  Null? total;
  int? cashSaleId;

  CashSaleModel(
      {this.stockId,
        this.auditNo,
        this.customerId,
        this.customerName,
        this.cashBalance,
        this.imprest,
        this.difference,
        this.total,
        this.cashSaleId});

  CashSaleModel.fromJson(Map<String, dynamic> json) {
    stockId = json['stock_id'];
    auditNo = json['audit_no'];
    customerId = json['customer_id'];
    customerName = json['customer_name'];
    cashBalance = json['cash_balance'];
    imprest = json['imprest'];
    difference = json['difference'];
    total = json['total'];
    cashSaleId = json['cash_sale_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['stock_id'] = this.stockId;
    data['audit_no'] = this.auditNo;
    data['customer_id'] = this.customerId;
    data['customer_name'] = this.customerName;
    data['cash_balance'] = this.cashBalance;
    data['imprest'] = this.imprest;
    data['difference'] = this.difference;
    data['total'] = this.total;
    data['cash_sale_id'] = this.cashSaleId;
    return data;
  }
}
