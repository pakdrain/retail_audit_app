class Availability_cust {
  int? customer;
  String? customerName;

  Availability_cust({this.customer, this.customerName});

  Availability_cust.fromJson(Map<String, dynamic> json) {
    customer = json['customer'];
    customerName = json['customer_name'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['customer'] = this.customer;
    data['customer_name'] = this.customerName;
    return data;
  }
}


class Availability_Sp {
  int? salesPerson;
  String? salesPersonName;

  Availability_Sp({this.salesPerson, this.salesPersonName});

  Availability_Sp.fromJson(Map<String, dynamic> json) {
    salesPerson = json['sales_person'];
    salesPersonName = json['sales_person_name'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['sales_person'] = this.salesPerson;
    data['sales_person_name'] = this.salesPersonName;
    return data;
  }
}

class Survey_salesPerson {
  int? salesPerson;
  String? salesPersonName;

  Survey_salesPerson({this.salesPerson, this.salesPersonName});

  Survey_salesPerson.fromJson(Map<String, dynamic> json) {
    salesPerson = json['sales_person'];
    salesPersonName = json['sales_person_name'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['sales_person'] = this.salesPerson;
    data['sales_person_name'] = this.salesPersonName;
    return data;
  }
}


class Survey_customer {
  int? customer;
  String? customerName;

  Survey_customer({this.customer, this.customerName});

  Survey_customer.fromJson(Map<String, dynamic> json) {
    customer = json['customer'];
    customerName = json['customer_name'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['customer'] = this.customer;
    data['customer_name'] = this.customerName;
    return data;
  }
}