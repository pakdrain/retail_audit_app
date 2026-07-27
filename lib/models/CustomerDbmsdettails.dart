class CustomerDbmsDetails {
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

  CustomerDbmsDetails(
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

  CustomerDbmsDetails.fromJson(Map<String, dynamic> json) {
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
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['customer_id'] = this.customerId;
    data['last_invoice_date'] = this.lastInvoiceDate;
    data['last_invoice_amount'] = this.lastInvoiceAmount;
    data['customer_balance'] = this.customerBalance;
    data['rent'] = this.rent;
    data['payment_term'] = this.paymentTerm;
    data['freezers'] = this.freezers;
    data['credit_limit'] = this.creditLimit;
    data['city_id'] = this.cityId;
    data['city'] = this.city;
    data['last_rec_date'] = this.lastRecDate;
    data['last_rec_bal'] = this.lastRecBal;
    data['day_diff'] = this.dayDiff;
    data['status'] = this.status;
    return data;
  }
}
