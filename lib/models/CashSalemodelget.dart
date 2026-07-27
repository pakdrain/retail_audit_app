class Getmodelcashsale {
  int? stockId;
  String? auditNo;
  int? customerId;
  String? customerName;
  String? cashBalance;  // Always a string for consistent formatting
  String? imprest;
  String? difference;
  int? total;
  int? cashSaleId;
  String? cashSale;     // From fallback API (sometimes replaces cashBalance)

  Getmodelcashsale({
    this.stockId,
    this.auditNo,
    this.customerId,
    this.customerName,
    this.cashBalance,
    this.imprest,
    this.difference,
    this.total,
    this.cashSaleId,
    this.cashSale,
  });

  Getmodelcashsale.fromJson(Map<String, dynamic> json) {
    stockId = json['stock_id'];
    auditNo = json['audit_no'];
    customerId = json['customer_id'] ?? json['customer_no'];
    customerName = json['customer_name'];
    cashBalance = json['cash_balance'];
    imprest = json['imprest']?.toString();
    difference = json['difference']?.toString();
    total = json['total'];
    cashSaleId = json['cash_sale_id'];

    // Optional cash_sale field (from master API)
    cashSale = json['cash_sale']?.toString();

    // If cashBalance is null, use fallback cashSale
    if (cashBalance == null && cashSale != null) {
      cashBalance = cashSale;
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['stock_id'] = stockId;
    data['audit_no'] = auditNo;
    data['customer_id'] = customerId;
    data['customer_name'] = customerName;
    data['cash_balance'] = cashBalance;
    data['imprest'] = imprest;
    data['difference'] = difference;
    data['total'] = total;
    data['cash_sale_id'] = cashSaleId;
    data['cash_sale'] = cashSale;
    return data;
  }
}
