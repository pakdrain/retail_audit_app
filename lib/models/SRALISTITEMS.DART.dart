class SRAMODEL {
  String? itemDesc;
  int? itemId;

  SRAMODEL({this.itemDesc, this.itemId});

  SRAMODEL.fromJson(Map<String, dynamic> json) {
    itemDesc = json['item_desc'];
    itemId = json['item_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['item_desc'] = this.itemDesc;
    data['item_id'] = this.itemId;
    return data;
  }
}