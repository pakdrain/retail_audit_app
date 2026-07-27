class RegionModel {
  String? region;
  String? regionId;

  RegionModel({this.region, this.regionId});

  RegionModel.fromJson(Map<String, dynamic> json) {
    region = json['region'];
    regionId = json['region_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['region'] = this.region;
    data['region_id'] = this.regionId;
    return data;
  }
}