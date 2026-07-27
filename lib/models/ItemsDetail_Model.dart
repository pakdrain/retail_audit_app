class MasterDetail {
  int? stockDetailId;
  int? itemId;
  String? itemDesc;
  String? uom;
  int? physicalQty;
  int? sale;
  int? returnQty;
  int? expireQty;
  int? damageQty;
  int? total;
  int? stockMasterId;
  String? closingBalance;
  String? totalStock;
  String? differenceStock;
  double? weigtinkgs;
  MasterDetail(
      {this.stockDetailId,
        this.itemId,
        this.itemDesc,
        this.uom,
        this.physicalQty,
        this.sale,
        this.returnQty,
        this.expireQty,
        this.damageQty,
        this.total,
        this.stockMasterId,
        this.closingBalance,
        this.totalStock,
        this.differenceStock,
        this.weigtinkgs
      });

  MasterDetail.fromJson(Map<String, dynamic> json) {
    stockDetailId = json['stock_detail_id'];
    itemId = json['item_id'];
    itemDesc = json['item_desc'];
    uom = json['uom'];
    physicalQty = json['physical_qty'];
    sale = json['sale'];
    returnQty = json['return_qty'];
    expireQty = json['expire_qty'];
    damageQty = json['damage_qty'];
    total = json['total'];
    stockMasterId = json['stock_master_id'];
    closingBalance = json['closing_balance'];
    totalStock = json['total_stock'];
    differenceStock = json['difference_stock'];
    weigtinkgs = json['weight_in_kg'] != null ? (json['weight_in_kg'] as num).toDouble() : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['stock_detail_id'] = this.stockDetailId;
    data['item_id'] = this.itemId;
    data['item_desc'] = this.itemDesc;
    data['uom'] = this.uom;
    data['physical_qty'] = this.physicalQty;
    data['sale'] = this.sale;
    data['return_qty'] = this.returnQty;
    data['expire_qty'] = this.expireQty;
    data['damage_qty'] = this.damageQty;
    data['total'] = this.total;
    data['stock_master_id'] = this.stockMasterId;
    data['closing_balance'] = this.closingBalance;
    data['total_stock'] = this.totalStock;
    data['difference_stock'] = this.differenceStock;
    data['weight_in_kg'] = this.weigtinkgs;
    return data;
  }
}

abstract class SortableStock {
  String? get itemDesc;
  int get closingBalanceValue;
}
