class custname {
  final String? customerName;
  final int? customerId;
  final String? customerType;
  final int? salesPersonId;
  final String? salesPersonName;

  custname({
    this.customerName,
    this.customerId,
    this.customerType,
    this.salesPersonId,
    this.salesPersonName,
  });

  factory custname.fromJson(Map<String, dynamic> json) {
    return custname(
      customerName: json['customer_name'],
      customerId: json['customer_id'],
      customerType: json['customer_type'],
      salesPersonId: json['sales_person_id'],
      salesPersonName: json['sales_person_name'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'customer_name': customerName,
      'customer_id': customerId,
      'customer_type': customerType,
      'sales_person_id': salesPersonId,
      'sales_person_name': salesPersonName,
    };
  }
}