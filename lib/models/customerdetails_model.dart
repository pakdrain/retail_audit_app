class CustomerDetails {
  int? customerId;
  String? lastInvoiceDate;
  String? lastInvoiceAmount;
  int? customerBalance;
  String? rent;
  String? paymentTerm;
  String? freezers;
  int? creditLimit;
  String? cityId;
  String? city;
  String? lastRecDate;
  String? lastRecBal;
  int? dayDiff;
  String? status;

  CustomerDetails(
      {this.customerId,
      this.lastInvoiceDate,
      this.lastInvoiceAmount,
      this.customerBalance,
      this.rent,
      this.paymentTerm,
      this.freezers,
      this.creditLimit,
      this.cityId,
      this.city,
      this.lastRecDate,
      this.lastRecBal,
      this.dayDiff,
      this.status});

  CustomerDetails.fromJson(Map<String, dynamic> json) {
    customerId = json['customer_id'];
    lastInvoiceDate = json['last_invoice_date'];
    lastInvoiceAmount = json['last_invoice_amount'];
    customerBalance = json['customer_balance'];
    rent = json['rent'];
    paymentTerm = json['payment_term'];
    freezers = json['freezers'];
    creditLimit = json['credit_limit'];
    cityId = json['city_id'];
    city = json['city'];
    lastRecDate = json['last_rec_date'];
    lastRecBal = json['last_rec_bal'];
    dayDiff = json['day_diff'];
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['customer_id'] = customerId;
    data['last_invoice_date'] = lastInvoiceDate;
    data['last_invoice_amount'] = lastInvoiceAmount;
    data['customer_balance'] = customerBalance;
    data['rent'] = rent;
    data['payment_term'] = paymentTerm;
    data['freezers'] = freezers;
    data['credit_limit'] = creditLimit;
    data['city_id'] = cityId;
    data['city'] = city;
    data['last_rec_date'] = lastRecDate;
    data['last_rec_bal'] = lastRecBal;
    data['day_diff'] = dayDiff;
    data['status'] = status;
    return data;
  }
}
