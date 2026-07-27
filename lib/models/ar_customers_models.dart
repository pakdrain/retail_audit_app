class CityOfCustomers {
  String? cityName;
  String? cityId;

  CityOfCustomers({this.cityName, this.cityId});

  CityOfCustomers.fromJson(Map<String, dynamic> json) {
    cityName = json['city_name'];
    cityId = json['city_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['city_name'] = this.cityName;
    data['city_id'] = this.cityId;
    return data;
  }
}

class ArCustomers {
  String? customerName;
  int? customerId;
  String? customerType;
  int? salesPersonId;
  String? salesPersonName;

  ArCustomers(
      {this.customerName,
        this.customerId,
        this.customerType,
        this.salesPersonId,
        this.salesPersonName});

  ArCustomers.fromJson(Map<String, dynamic> json) {
    customerName = json['customer_name'];
    customerId = json['customer_id'];
    customerType = json['customer_type'];
    salesPersonId = json['sales_person_id'];
    salesPersonName = json['sales_person_name'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['customer_name'] = this.customerName;
    data['customer_id'] = this.customerId;
    data['customer_type'] = this.customerType;
    data['sales_person_id'] = this.salesPersonId;
    data['sales_person_name'] = this.salesPersonName;
    return data;
  }
}
