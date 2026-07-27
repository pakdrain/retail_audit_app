class Survey_AVailabilityBoth {
  int? retailAuditCount;
  int? rACloseCustomerCount;
  int? totalRetailAuditCount;

  Survey_AVailabilityBoth(
      {this.retailAuditCount,
        this.rACloseCustomerCount,
        this.totalRetailAuditCount});

  Survey_AVailabilityBoth.fromJson(Map<String, dynamic> json) {
    retailAuditCount = json['retail_audit_count'];
    rACloseCustomerCount = json['r_a_close_customer_count'];
    totalRetailAuditCount = json['total_retail_audit_count'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['retail_audit_count'] = this.retailAuditCount;
    data['r_a_close_customer_count'] = this.rACloseCustomerCount;
    data['total_retail_audit_count'] = this.totalRetailAuditCount;
    return data;
  }
}