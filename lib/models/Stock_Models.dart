import 'dart:ffi';

class Stock {
  Stock(
      {this.stockId,
        this.retailid,
        this.totalstock,
        this.expiredstock,
        this.damagedstock,
        this.createdby,
        this.createdDate,
        this.custRemarks,
        this.AuditorRemarks,

        this.updatedDate,
        this.updatedBy,
        this.auditDate,
        this.Customer,
        this.SalePerson,
        this.auditYear,
        this.auditPeriod,
        this.regions,
        this.image1,
        this.image2,
        this.image3,
        this.image4,
        this.image5,
        this.image6,
        this.items});
  Stock.fromJson(dynamic json) {
    stockId = json['stock_mast_id'];
    retailid = json['retail_id'];
    totalstock = json['total_stock'];
    expiredstock = json['expired_stock'];
    damagedstock = json['damaged_stock'];
    createdby = json['created_by'];
    createdDate = json['created_date'];
    custRemarks = json['customer_Remarks'];
    AuditorRemarks = json['auditor_remarks'];
    updatedDate = json['updated_date'];
    updatedBy = json['updated_by'];
    auditDate = json['audit_date'];
    Customer = json['customer'];
    SalePerson = json['sale_person'];
    auditYear = json['audit_year'];
    auditPeriod = json['audit_period'];
    regions = json['regions'];
    image1 = json['image_1'];
    image2 = json['image_2'];
    image3 = json['image_3'];
    image4 = json['image_4'];
    image5 = json['image_5'];
    image6 = json['image_6'];
    if (json['items'] != null) {
      items = <Items>[];
      json['items'].forEach((v) {
        items!.add(Items.fromJson(v));
      });
    }
  }
  int? stockId;
  int? retailid;
  int? totalstock;
  int? expiredstock;
  int? damagedstock;
  String? createdby;
  String? createdDate;
  String? custRemarks;
  String?AuditorRemarks;
  String? updatedDate;
  String? updatedBy;
  String? auditDate;
  String? Customer;
  String? SalePerson;
  dynamic auditYear;
  dynamic auditPeriod;
  dynamic regions;
  String? image1;
  String? image2;
  String? image3;
  String? image4;
  String? image5;
  String? image6;
  List<Items>? items;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['retail_id'] = retailid;
    map['stock_mast_id'] = stockId;
    map['total_stock'] = totalstock;
    map['expired_stock'] = expiredstock;
    map['damaged_stock'] = damagedstock;
    map['created_by'] = createdby;
    map['created_date'] = createdDate;
    map['customer_Remarks'] = custRemarks;
    map['auditor_remarks'] = AuditorRemarks;
    map['updated_date'] = updatedDate;
    map['updated_by'] = updatedBy;
    map['audit_date'] = auditDate;
    map['customer'] = Customer;
    map['sale_person'] = SalePerson;
    map['audit_year'] = auditYear;
    map['audit_period'] = auditPeriod;
    map['regions'] = regions;
    map['image_1'] = image1;
    map['image_2'] = image2;
    map['image_3'] = image3;
    map['image_4'] = image4;
    map['image_5'] = image5;
    map['image_6'] = image6;

    if (items != null) {
      map['items'] = items!.map((v) => v.toJson()).toList();
    }

    return map;
  }
}

class Items {
  int? stockId;
  String? title;
  int? item_id;
  int? total_stock;
  int? expired_stock;
  int? damaged_stock;

  Items(
      {
        this.stockId,
        this.title,
        this.item_id,
        this.total_stock,
        this.expired_stock,
        this.damaged_stock});

  Items.fromJson(Map<String, dynamic> json) {
    stockId = json['stock_mast_id'];
    title = json['item_desc'];
    item_id = json['item_id'];
    total_stock = json['total_stock'];
    expired_stock = json['expired_stock'];
    damaged_stock = json['damaged_stock'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['stock_mast_id'] = stockId;
    data['item_desc'] = title;
    data['item_id'] = item_id;
    data['total_stock'] = total_stock;
    data['expired_stock'] = expired_stock;
    data['damaged_stock'] = damaged_stock;
    return data;
  }
}