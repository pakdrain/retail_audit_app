class ImprestModel {
  int? stockId;
  String? imprestBalance;
  String? difference;
  String? cashinhand;
  int? imprestId;
  List<Items>? items;

  ImprestModel(
      {this.stockId,
        this.imprestBalance,
        this.difference,
        this.cashinhand,
        this.imprestId,
        this.items});

  ImprestModel.fromJson(Map<String, dynamic> json) {
    stockId = json['stock_id'];
    imprestBalance = json['imprest_balance'];
    difference = json['difference'];
    cashinhand = json['cash_in_hand'];
    imprestId = json['imprest_id'];
    if (json['items'] != null) {
      items = <Items>[];
      json['items'].forEach((v) {
        items!.add(new Items.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['stock_id'] = this.stockId;
    data['imprest_balance'] = this.imprestBalance;
    data['cash_in_hand'] = this.cashinhand;
    data['difference'] = this.difference;
    data['imprest_id'] = this.imprestId;
    if (this.items != null) {
      data['items'] = this.items!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Items {
  int? amount;
  String? description;
  int? imprestDetId;
  int? imprestId;
  String? base64image;

  Items({this.amount, this.description, this.imprestDetId, this.imprestId,this.base64image});

  Items.fromJson(Map<String, dynamic> json) {
    amount = json['amount'];
    description = json['description'];
    imprestDetId = json['imprest_det_id'];
    imprestId = json['imprest_id'];
    base64image = json['image1'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['amount'] = this.amount;
    data['description'] = this.description;
    data['imprest_det_id'] = this.imprestDetId;
    data['imprest_id'] = this.imprestId;
    data['image1'] = this.base64image;
    return data;
  }
}
