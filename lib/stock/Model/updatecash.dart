class CashSaleResponse {
  final int? masterOperation;
  final List<CashSaleItem>? items;

  CashSaleResponse({this.masterOperation, this.items});

  factory CashSaleResponse.fromJson(Map<String, dynamic> json) {
    return CashSaleResponse(
      masterOperation: json['master_operation'],
      items: (json['items'] as List<dynamic>?)
          ?.map((e) => CashSaleItem.fromJson(e))
          .toList(),
    );
  }
}

class CashSaleItem {
  final int? stockId;
  final String? operation;
  final int? auditNo;
  final int? customerId;
  final String? customerName;
  final double? cashBalance;
  final String? imprest;
  final String? difference;
  final int? cashSaleId;
  final double? total;
  final List<CashSaleDetail>? detailsItems;

  CashSaleItem({
    this.stockId,
    this.operation,
    this.auditNo,
    this.customerId,
    this.customerName,
    this.cashBalance,
    this.imprest,
    this.difference,
    this.cashSaleId,
    this.total,
    this.detailsItems,
  });

  factory CashSaleItem.fromJson(Map<String, dynamic> json) {
    // 👇 handle all possible key spellings (including typo `datailstems`)
    final List<dynamic> detailsList = (json['datailstems'] ??
            json['detailsitems'] ??
            json['detailsItems'] ??
            [])
        as List;

    return CashSaleItem(
      stockId: int.tryParse(json['stock_id']?.toString() ?? ''),
      operation: json['OPERATION']?.toString(),
      auditNo: int.tryParse(json['audit_no']?.toString() ?? ''),
      customerId: int.tryParse(json['customer_id']?.toString() ?? ''),
      customerName: json['customer_name']?.toString(),
      cashBalance: double.tryParse(json['cash_balance']?.toString() ?? "0"),
      imprest: json['imprest']?.toString(),
      difference: json['difference']?.toString(),
      cashSaleId: int.tryParse(json['cash_sale_id']?.toString() ?? ''),
      total: double.tryParse(json['total']?.toString() ?? "0"),
      detailsItems: detailsList
          .map((e) => CashSaleDetail.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }
}

class CashSaleDetail {
  final String? operation;
  final double? amount;
  final String? description;
  final int? cashDetId;
  final int? cashSaleId;
  final String? image1;

  CashSaleDetail({
    this.operation,
    this.amount,
    this.description,
    this.cashDetId,
    this.cashSaleId,
    this.image1,
  });

  factory CashSaleDetail.fromJson(Map<String, dynamic> json) {
    return CashSaleDetail(
      operation: json['OPERATION']?.toString(),
      amount: double.tryParse(json['amount']?.toString() ?? "0"),
      description: json['description']?.toString(),
      cashDetId: int.tryParse(json['cash_det_id']?.toString() ?? ''),
      cashSaleId: int.tryParse(json['cash_sale_id']?.toString() ?? ''),
      image1: json['image1']?.toString(),
    );
  }
}
