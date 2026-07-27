class ObservationModel {
  int? stockId;
  String? priority;
  String? obsDesc;
  int? obsId;
  String? remarks;

  ObservationModel({
    this.stockId,
    this.priority,
    this.obsDesc,
    this.obsId,
    this.remarks,
  });

  ObservationModel.fromJson(Map<String, dynamic> json) {
    stockId = json['stock_id'];
    priority = json['priority'];
    obsDesc = json['obs_desc'];
    obsId = json['obs_id'];
    remarks = json['remarks'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['stock_id'] = stockId;
    data['priority'] = priority;
    data['obs_desc'] = obsDesc;
    data['obs_id'] = obsId;
    data['remarks'] = remarks;
    return data;
  }
}
