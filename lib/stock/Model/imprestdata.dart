class ImprestModel {
  final dynamic stockId;
  final String imprestBalance;
  final String cashInHand;
  final String difference;
  final int imprestId;
  final List<ImprestItem> items;

  ImprestModel({
    required this.stockId,
    required this.imprestBalance,
    required this.cashInHand,
    required this.difference,
    required this.imprestId,
    required this.items,
  });

  factory ImprestModel.fromJson(Map<String, dynamic> json) {
    return ImprestModel(
      stockId: json['stock_id'] ?? 0,
      imprestBalance: json['imprest_balance']?.toString() ?? "0",
      cashInHand: json['cash_in_hand']?.toString() ?? "0",
      difference: json['difference']?.toString() ?? "0",
      imprestId: json['imprest_id'] ?? 0,
      items: (json['items'] as List<dynamic>?)
          ?.map((item) => ImprestItem.fromJson(item))
          .toList() ??
          [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'stock_id': stockId,
      'imprest_balance': imprestBalance,
      'cash_in_hand': cashInHand,
      'difference': difference,
      'imprest_id': imprestId,
      'items': items.map((e) => e.toJson()).toList(),
    };
  }
}

class ImprestItem {
  final int amount;
  final String description;
  final int imprestDetId;
  final int imprestId;
  final String? image1; // NEW FIELD

  ImprestItem({
    required this.amount,
    required this.description,
    required this.imprestDetId,
    required this.imprestId,
    this.image1,
  });

  factory ImprestItem.fromJson(Map<String, dynamic> json) {
    return ImprestItem(
      amount: json['amount'] ?? 0,
      description: json['description'] ?? "",
      imprestDetId: json['imprest_det_id'] ?? 0,
      imprestId: json['imprest_id'] ?? 0,
      image1: json['image1'], // base64 or null
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'amount': amount,
      'description': description,
      'imprest_det_id': imprestDetId,
      'imprest_id': imprestId,
      'image1': image1,
    };
  }
}
