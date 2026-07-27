class DivisionModel {
  String? valueSetDescription;
  String? valueSetValue;

  DivisionModel({this.valueSetDescription, this.valueSetValue});

  DivisionModel.fromJson(Map<String, dynamic> json) {
    valueSetDescription = json['value_set_description'];
    valueSetValue = json['value_set_value'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['value_set_description'] = this.valueSetDescription;
    data['value_set_value'] = this.valueSetValue;
    return data;
  }
}

class BranchModel {
  String? branchName;
  String? branchNo;

  BranchModel({this.branchName, this.branchNo});

  BranchModel.fromJson(Map<String, dynamic> json) {
    branchName = json['branch_name'];
    branchNo = json['branch_no'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['branch_name'] = this.branchName;
    data['branch_no'] = this.branchNo;
    return data;
  }
}





class StoreModel {
  String? storeName;
  int? storeId;

  StoreModel({this.storeName, this.storeId});

  StoreModel.fromJson(Map<String, dynamic> json) {
    storeName = json['store_name'];
    storeId = json['store_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['store_name'] = this.storeName;
    data['store_id'] = this.storeId;
    return data;
  }
}





class ItemFromModel {
  String? itemDesc;
  String? itemCode;

  ItemFromModel({this.itemDesc, this.itemCode});

  ItemFromModel.fromJson(Map<String, dynamic> json) {
    itemDesc = json['item_desc'];
    itemCode = json['item_code'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['item_desc'] = this.itemDesc;
    data['item_code'] = this.itemCode;
    return data;
  }
}

