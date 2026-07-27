class CashStock {
  final List<Item> items;

  CashStock({required this.items});

  factory CashStock.fromJson(Map<String, dynamic> json) {
    return CashStock(
      items: (json['items'] as List)
          .map((e) => Item.fromJson(e))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'items': items.map((e) => e.toJson()).toList(),
    };
  }
}

class Item {
  final int customerNo;
  final String customerName;
  final double? cashSale;
  final double? difference;
  final double? imprest;

  Item({
    required this.customerNo,
    required this.customerName,
    this.cashSale,
    this.difference,
    this.imprest,
  });

  factory Item.fromJson(Map<String, dynamic> json) {
    return Item(
      customerNo: json['customer_no'],
      customerName: json['customer_name'],
      cashSale: json['cash_sale'] != null ? (json['cash_sale'] as num).toDouble() : null,
      difference: json['difference'] != null ? (json['difference'] as num).toDouble() : null,
      imprest: json['imprest'] != null ? (json['imprest'] as num).toDouble() : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'customer_no': customerNo,
      'customer_name': customerName,
      'cash_sale': cashSale,
      'difference': difference,
      'imprest': imprest,
    };
  }
}
