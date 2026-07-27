class IMprestPostmodel {
  int? masterOperation;
  List<ImprestItems>? items;

  IMprestPostmodel({this.masterOperation, this.items});

  IMprestPostmodel.fromJson(Map<String, dynamic> json) {
    masterOperation = json['master_operation'];
    if (json['items'] != null) {
      items = <ImprestItems>[];
      json['items'].forEach((v) {
        items!.add(new ImprestItems.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['master_operation'] = this.masterOperation;
    if (this.items != null) {
      data['items'] = this.items!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class ImprestItems {
  String? stockId;
  String? oPERATION;
  String? difference;
  String? imprestBalance;
  String? cashInHand;
  int? imprestId;
  List<subdetail>? detailsitems;

  ImprestItems(
      {this.stockId,
        this.oPERATION,
        this.difference,
        this.imprestBalance,
        this.cashInHand,
        this.imprestId,
        this.detailsitems});

  ImprestItems.fromJson(Map<String, dynamic> json) {
    stockId = json['stock_id'];
    oPERATION = json['OPERATION'];
    difference = json['difference'];
    imprestBalance = json['imprest_balance'];
    cashInHand = json['cash_in_hand'];
    imprestId = json['imprest_id'];
    if (json['detailsitems'] != null) {
      detailsitems = <subdetail>[];
      json['detailsitems'].forEach((v) {
        detailsitems!.add(new subdetail.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['stock_id'] = this.stockId;
    data['OPERATION'] = this.oPERATION;
    data['difference'] = this.difference;
    data['imprest_balance'] = this.imprestBalance;
    data['cash_in_hand'] = this.cashInHand;
    data['imprest_id'] = this.imprestId;
    if (this.detailsitems != null) {
      data['detailsitems'] = this.detailsitems!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class subdetail {
  String? oPERATION;
  int? amount;
  String? description;
  int? imprestDetId;
  int? imprestId;
  String? base64image;

  subdetail(
      {this.oPERATION,
        this.amount,
        this.description,
        this.imprestDetId,
        this.imprestId,
      this.base64image
      });

  subdetail.fromJson(Map<String, dynamic> json) {
    oPERATION = json['OPERATION'];
    amount = json['amount'];
    description = json['description'];
    imprestDetId = json['imprest_det_id'];
    imprestId = json['imprest_id'];
    base64image = json['image1'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['OPERATION'] = this.oPERATION;
    data['amount'] = this.amount;
    data['description'] = this.description;
    data['imprest_det_id'] = this.imprestDetId;
    data['imprest_id'] = this.imprestId;
    data['image1'] = this.base64image;
    return data;
  }
}
