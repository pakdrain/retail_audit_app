class AssignedAsset {
  AssignedAsset({
    this.assetId,
    this.assetQr,
    this.displayValue,
    this.soId,
    this.salePersonName,
    this.customerId,
    this.customerName,
    this.createdBy,
    this.updatedBy,
    this.lat1,
    this.lon1,
    this.lat2,
    this.lon2,
    this.createdDate,
    this.updatedDate,
    this.assetType,
    this.assetNo,
    this.freezerNo,
    this.remarks,
    this.status,
  });

  num? assetId;
  num? assetQr;
  String? displayValue;
  num? soId;
  String? salePersonName;
  num? customerId;
  String? customerName;
  num? createdBy;
  num? updatedBy;
  num? lat1;
  num? lon1;
  num? lat2;
  num? lon2;
  String? createdDate;
  String? updatedDate;
  String? assetType;
  String? assetNo;
  String? freezerNo;
  String? remarks;
  String? status;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['asset_id'] = assetId;
    map['asset_qr'] = assetQr;
    map['display_value'] = displayValue;
    map['so_id'] = soId;
    map['sale_person_name'] = salePersonName;
    map['customer_id'] = customerId;
    map['customer_name'] = customerName;
    map['created_by'] = createdBy;
    map['updated_by'] = updatedBy;
    map['lat1'] = lat1;
    map['lon1'] = lon1;
    map['lat2'] = lat2;
    map['lon2'] = lon2;
    map['created_date'] = createdDate;
    map['updated_date'] = updatedDate;
    map['asset_type'] = assetType;
    map['asset_no'] = assetNo;
    map['freezer_no'] = freezerNo;
    map['remarks'] = remarks;
    map['status'] = status;
    return map;
  }

  AssignedAsset.fromJson(dynamic json) {
    assetId = json['asset_id'];
    assetQr = json['asset_qr'];
    displayValue = json['display_value'];
    soId = json['so_id'];
    salePersonName = json['sale_person_name'];
    customerId = json['customer_id'];
    customerName = json['customer_name'];
    createdBy = json['created_by'];
    updatedBy = json['updated_by'];
    lat1 = json['lat1'];
    lon1 = json['lon1'];
    lat2 = json['lat2'];
    lon2 = json['lon2'];
    createdDate = json['created_date'];
    updatedDate = json['updated_date'];
    assetType = json['asset_type'];
    assetNo = json['asset_no'];
    freezerNo = json['freezer_no'];
    remarks = json['remarks'];
    status = json['status'];
  }
}
