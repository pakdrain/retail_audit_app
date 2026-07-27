class Products {
  Products({
    this.itemPic,
    this.weightInKg,
    this.itemId,
    this.tprChk,
    this.fsChk,
    this.itemCode,
    this.itemDesc,
    this.uom,
    this.currentRate,
    this.tpRate,
    this.inclAmount,
    this.itemTypeReport
  });

  Products.fromJson(dynamic json) {
    itemPic = json['item_pic'];
    weightInKg = json['weight_in_kg'];
    itemId = json['item_id'];
    tprChk = json['tpr_chk'];
    fsChk = json['fs_chk'];
    itemCode = json['item_code'];
    itemDesc = json['item_desc'];
    uom = json['uom'];
    currentRate = json['current_rate'];
    tpRate = json['tp_rate'];
    inclAmount = json['incl_amount'];
    itemTypeReport = json['item_type_report'];
  }
  String? itemPic;
  num? weightInKg;
  num? itemId;
  String? tprChk;
  String? fsChk;
  String? itemCode;
  String? itemDesc;
  String? uom;
  num? currentRate;
  num? tpRate;
  num?inclAmount;
  String? itemTypeReport;
  Products copyWith({  String? itemPic,
    num? weightInKg,
    num? itemId,
    String? tprChk,
    String? fsChk,
    String? itemCode,
    String? itemDesc,
    String? uom,
    num? currentRate,
    num?tpRate,
    num?inclAmount,
    String? itemTypeReport,
  }) => Products(  itemPic: itemPic ?? this.itemPic,
    weightInKg: weightInKg ?? this.weightInKg,
    itemId: itemId ?? this.itemId,
    tprChk: tprChk ?? this.tprChk,
    fsChk: fsChk ?? this.fsChk,
    itemCode: itemCode ?? this.itemCode,
    itemDesc: itemDesc ?? this.itemDesc,
    uom: uom ?? this.uom,
    currentRate: currentRate ?? this.currentRate,
    tpRate: tpRate ?? this.tpRate,
    inclAmount: inclAmount ?? this.inclAmount,
    itemTypeReport: itemTypeReport ?? this.itemTypeReport,
  );
  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['item_pic'] = itemPic;
    map['weight_in_kg'] = weightInKg;
    map['item_id'] = itemId;
    map['tpr_chk'] = tprChk;
    map['fs_chk'] = fsChk;
    map['item_code'] = itemCode;
    map['item_desc'] = itemDesc;
    map['uom'] = uom;
    map['current_rate'] = currentRate;
    map['tp_rate'] = tpRate;
    map['incl_amount'] = inclAmount;
    map['item_type_report'] = itemTypeReport;
    return map;
  }

}


// class Product {
//   int? itemId;
//   String? itemCode;
//   String? itemDesc;
//   double? weightInKg;
//   String? uom;
//   String? itemTypeReport;
//
//   Product({
//     this.itemId,
//     this.itemCode,
//     this.itemDesc,
//     this.weightInKg,
//     this.uom,
//     this.itemTypeReport,
//   });
//
//   Product.fromJson(dynamic json) {
//     itemId = json['item_id'] ?? 0;
//     itemCode = json['item_code'] ?? '';
//     itemDesc = json['item_desc'] ?? 'Unknown';
//     weightInKg = (json['weight_in_kg'] as num?)?.toDouble() ?? 0.0;
//     uom = json['uom'] ?? '';
//     itemTypeReport = json['item_type_report'] ?? '';
//   }
//
//   Product copyWith({
//     int? itemId,
//     String? itemCode,
//     String? itemDesc,
//     double? weightInKg,
//     String? uom,
//     String? itemTypeReport,
//   }) =>
//       Product(
//         itemId: itemId ?? this.itemId,
//         itemCode: itemCode ?? this.itemCode,
//         itemDesc: itemDesc ?? this.itemDesc,
//         weightInKg: weightInKg ?? this.weightInKg,
//         uom: uom ?? this.uom,
//         itemTypeReport: itemTypeReport ?? this.itemTypeReport,
//       );
//
//   Map<String, dynamic> toJson() {
//     final map = <String, dynamic>{};
//     map['item_id'] = itemId;
//     map['item_code'] = itemCode;
//     map['item_desc'] = itemDesc;
//     map['weight_in_kg'] = weightInKg;
//     map['uom'] = uom;
//     map['item_type_report'] = itemTypeReport;
//     return map;
//   }
// }