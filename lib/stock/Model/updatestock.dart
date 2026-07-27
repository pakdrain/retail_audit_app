class StockResponseupdate {
  final List<StockItemModel> items;

  StockResponseupdate({required this.items});

  factory StockResponseupdate.fromJson(Map<String, dynamic> json) {
    return StockResponseupdate(
      items: (json['items'] as List<dynamic>)
          .map((item) => StockItemModel.fromJson(item))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'items': items.map((item) => item.toJson()).toList(),
    };
  }
}

class StockItemModel {
  final int stockDetailId;
  final int itemId;
  final String itemDesc;
  final String uom;
  final double? weightInKg;
  final double physicalQty;
  final double sale;
  final double returnQty;
  final double expireQty;
  final double damageQty;
  final double? total;
  final int stockMasterId;
  final double closingBalance;
  final double? totalStock;
  final double differenceStock;

  StockItemModel({
    required this.stockDetailId,
    required this.itemId,
    required this.itemDesc,
    required this.uom,
    this.weightInKg,
    required this.physicalQty,
    required this.sale,
    required this.returnQty,
    required this.expireQty,
    required this.damageQty,
    this.total,
    required this.stockMasterId,
    required this.closingBalance,
    this.totalStock,
    required this.differenceStock,
  });

  factory StockItemModel.fromJson(Map<String, dynamic> json) {
    double _toDouble(dynamic v) {
      if (v == null) return 0.0;
      if (v is int) return v.toDouble();
      if (v is double) return v;
      return double.tryParse(v.toString()) ?? 0.0;
    }

    return StockItemModel(
      stockDetailId: json['stock_detail_id'] ?? 0,
      itemId: json['item_id'] ?? 0,
      itemDesc: json['item_desc'] ?? '',
      uom: json['uom'] ?? '',
      weightInKg: _toDouble(json['weight_in_kg']),
      physicalQty: _toDouble(json['physical_qty']),
      sale: _toDouble(json['sale']),
      returnQty: _toDouble(json['return_qty']),
      expireQty: _toDouble(json['expire_qty']),
      damageQty: _toDouble(json['damage_qty']),
      total: json['total'] != null ? _toDouble(json['total']) : null,
      stockMasterId: json['stock_master_id'] ?? 0,
      closingBalance: _toDouble(json['closing_balance']),
      totalStock: json['total_stock'] != null
          ? _toDouble(json['total_stock'])
          : null,
      differenceStock: _toDouble(json['difference_stock']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'stock_detail_id': stockDetailId,
      'item_id': itemId,
      'item_desc': itemDesc,
      'uom': uom,
      'weight_in_kg': weightInKg,
      'physical_qty': physicalQty,
      'sale': sale,
      'return_qty': returnQty,
      'expire_qty': expireQty,
      'damage_qty': damageQty,
      'total': total,
      'stock_master_id': stockMasterId,
      'closing_balance': closingBalance,
      'total_stock': totalStock,
      'difference_stock': differenceStock,
    };
  }
}
