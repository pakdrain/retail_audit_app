class StockResponse {
  final List<StockItemModel> items;

  StockResponse({required this.items});

  factory StockResponse.fromJson(Map<String, dynamic> json) {
    return StockResponse(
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
  final String itemCode;
  final String itemDesc;
  final String uom;
  final int itemId;
  final double weightInKg;
  final int closPacketQty;
  int tStock;
  int differ;

  StockItemModel({
    required this.itemCode,
    required this.itemDesc,
    required this.uom,
    required this.itemId,
    required this.weightInKg,
    required this.closPacketQty,
    this.tStock = 0,
    this.differ = 0,
  });

  factory StockItemModel.fromJson(Map<String, dynamic> json) {
    return StockItemModel(
      itemCode: json['item_code'] ?? '',
      itemDesc: json['item_desc'] ?? '',
      uom: json['uom'] ?? '',
      itemId: json['item_id'] ?? 0,
      weightInKg: (json['weight_in_kg'] ?? 0).toDouble(),
      closPacketQty: (json['clos_packet_qty'] ?? 0).toDouble().toInt(),
      tStock: (json['t_stock'] ?? 0).toDouble().toInt(),
      differ: (json['differ'] ?? 0).toDouble().toInt(),
    );
  }


  Map<String, dynamic> toJson() {
    return {
      'item_code': itemCode,
      'item_desc': itemDesc,
      'uom': uom,
      'item_id': itemId,
      'weight_in_kg': weightInKg,
      'clos_packet_qty': closPacketQty,
      't_stock': tStock,
      'differ': differ,
    };
  }
}
