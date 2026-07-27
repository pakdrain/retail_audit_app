class CloseCustomer {
 int? closeId;
  int? region;
  int? city;
  String? cityName;
  int? customerId;
  int? salesPersonId;
  String? lastInvoiceDate;
  int? lastInvoiceAmount;
  String? auditDate;
  String? remarks;
  int? whatsappNo;
  double? lat;
  double? lon;
  String? image1;
  String? image2;
  String? image3;
  String? image4;
  String? image5;
  String? image6;
  String? customerType;
  String? createdDate;
  String? createdBy;
  String? updatedDate;
  String? updatedBy;
  int? auditYear;
  int? auditPeriod;
  String? aacPermClose;
  String? aacChagneBussiness;
  String? aacSaleLow;
  String? aacDelayPayment;
  String? aacMisusingFreezer;
  String? aacUseLimitedStock;
  String? aacForLowSale;
  String? aacWantedMargin;
  String? aacReturnAndDamaged;
  String? aacWantFreezerRent;
  String? accOther;
  String? abKNs;
  String? abfKNs;
  String? abSufi;
  String? abfSufi;
  String? abMenu;
  String? abfMenu;
  String? abBigBird;
  String? abfBigBird;
  String? abDawn;
  String? abfDawn;
  String? abPkMeat;
  String? abfPkMeat;
  String? abMonsawala;
  String? abfMonsawala;
  String? auditerRemarks;
  double? currentLat;
  double? currentLon;
  String? customerName;
  String? salesPersonName;

  CloseCustomer(
      {this.closeId,
        this.region,
        this.city,
        this.cityName,
        this.customerId,
        this.salesPersonId,
        this.lastInvoiceDate,
        this.lastInvoiceAmount,
        this.auditDate,
        this.remarks,
        this.whatsappNo,
        this.lat,
        this.lon,
        this.image1,
        this.image2,
        this.image3,
        this.image4,
        this.image5,
        this.image6,
        this.customerType,
        this.createdDate,
        this.createdBy,
        this.updatedDate,
        this.updatedBy,
        this.auditYear,
        this.auditPeriod,
        this.aacPermClose,
        this.aacChagneBussiness,
        this.aacSaleLow,
        this.aacDelayPayment,
        this.aacMisusingFreezer,
        this.aacUseLimitedStock,
        this.aacForLowSale,
        this.aacWantedMargin,
        this.aacReturnAndDamaged,
        this.aacWantFreezerRent,
        this.accOther,
        this.abKNs,
        this.abfKNs,
        this.abSufi,
        this.abfSufi,
        this.abMenu,
        this.abfMenu,
        this.abBigBird,
        this.abfBigBird,
        this.abDawn,
        this.abfDawn,
        this.abPkMeat,
        this.abfPkMeat,
        this.abMonsawala,
        this.abfMonsawala,
        this.auditerRemarks,
        this.currentLat,
        this.currentLon,
        this.customerName,
        this.salesPersonName});

  CloseCustomer.fromJson(Map<String, dynamic> json) {
    closeId = json['close_id'];
    region = json['region'];
    city = json['city'];
    cityName = json['city_name'];
    customerId = json['customer_id'];
    salesPersonId = json['sales_person_id'];
    lastInvoiceDate = json['last_invoice_date'];
    lastInvoiceAmount = json['last_invoice_amount'];
    auditDate = json['audit_date'];
    remarks = json['remarks'];
    whatsappNo = json['whatsapp_no'];
    lat = json['lat'];
    lon = json['lon'];
    image1 = json['image_1'];
    image2 = json['image_2'];
    image3 = json['image_3'];
    image4 = json['image_4'];
    image5 = json['image_5'];
    image6 = json['image_6'];
    customerType = json['customer_type'];
    createdDate = json['created_date'];
    createdBy = json['created_by'];
    updatedDate = json['updated_date'];
    updatedBy = json['updated_by'];
    auditYear = json['audit_year'];
    auditPeriod = json['audit_period'];
    aacPermClose = json['aac_perm_close'];
    aacChagneBussiness = json['aac_chagne_bussiness'];
    aacSaleLow = json['aac_sale_low'];
    aacDelayPayment = json['aac_delay_payment'];
    aacMisusingFreezer = json['aac_misusing_freezer'];
    aacUseLimitedStock = json['aac_use_limited_stock'];
    aacForLowSale = json['aac_for_low_sale'];
    aacWantedMargin = json['aac_wanted_margin'];
    aacReturnAndDamaged = json['aac_return_and_damaged'];
    aacWantFreezerRent = json['aac_want_freezer_rent'];
    accOther = json['acc_other'];
    abKNs = json['ab_k_ns'];
    abfKNs = json['abf_k_ns'];
    abSufi = json['ab_sufi'];
    abfSufi = json['abf_sufi'];
    abMenu = json['ab_menu'];
    abfMenu = json['abf_menu'];
    abBigBird = json['ab_big_bird'];
    abfBigBird = json['abf_big_bird'];
    abDawn = json['ab_dawn'];
    abfDawn = json['abf_dawn'];
    abPkMeat = json['ab_pk_meat'];
    abfPkMeat = json['abf_pk_meat'];
    abMonsawala = json['ab_monsawala'];
    abfMonsawala = json['abf_monsawala'];
    auditerRemarks = json['auditer_remarks'];
    currentLat = json['current_lat'];
    currentLon = json['current_lon'];
    customerName = json['customer_name'];
    salesPersonName = json['sales_person_name'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['close_id'] = this.closeId;
    data['region'] = this.region;
    data['city'] = this.city;
    data['city_name'] = this.cityName;
    data['customer_id'] = this.customerId;
    data['sales_person_id'] = this.salesPersonId;
    data['last_invoice_date'] = this.lastInvoiceDate;
    data['last_invoice_amount'] = this.lastInvoiceAmount;
    data['audit_date'] = this.auditDate;
    data['remarks'] = this.remarks;
    data['whatsapp_no'] = this.whatsappNo;
    data['lat'] = this.lat;
    data['lon'] = this.lon;
    data['image_1'] = this.image1;
    data['image_2'] = this.image2;
    data['image_3'] = this.image3;
    data['image_4'] = this.image4;
    data['image_5'] = this.image5;
    data['image_6'] = this.image6;
    data['customer_type'] = this.customerType;
    data['created_date'] = this.createdDate;
    data['created_by'] = this.createdBy;
    data['updated_date'] = this.updatedDate;
    data['updated_by'] = this.updatedBy;
    data['audit_year'] = this.auditYear;
    data['audit_period'] = this.auditPeriod;
    data['aac_perm_close'] = this.aacPermClose;
    data['aac_chagne_bussiness'] = this.aacChagneBussiness;
    data['aac_sale_low'] = this.aacSaleLow;
    data['aac_delay_payment'] = this.aacDelayPayment;
    data['aac_misusing_freezer'] = this.aacMisusingFreezer;
    data['aac_use_limited_stock'] = this.aacUseLimitedStock;
    data['aac_for_low_sale'] = this.aacForLowSale;
    data['aac_wanted_margin'] = this.aacWantedMargin;
    data['aac_return_and_damaged'] = this.aacReturnAndDamaged;
    data['aac_want_freezer_rent'] = this.aacWantFreezerRent;
    data['acc_other'] = this.accOther;
    data['ab_k_ns'] = this.abKNs;
    data['abf_k_ns'] = this.abfKNs;
    data['ab_sufi'] = this.abSufi;
    data['abf_sufi'] = this.abfSufi;
    data['ab_menu'] = this.abMenu;
    data['abf_menu'] = this.abfMenu;
    data['ab_big_bird'] = this.abBigBird;
    data['abf_big_bird'] = this.abfBigBird;
    data['ab_dawn'] = this.abDawn;
    data['abf_dawn'] = this.abfDawn;
    data['ab_pk_meat'] = this.abPkMeat;
    data['abf_pk_meat'] = this.abfPkMeat;
    data['ab_monsawala'] = this.abMonsawala;
    data['abf_monsawala'] = this.abfMonsawala;
    data['auditer_remarks'] = this.auditerRemarks;
    data['current_lat'] = this.currentLat;
    data['current_lon'] = this.currentLon;
    data['customer_name'] = this.customerName;
    data['sales_person_name'] = this.salesPersonName;
    return data;
  }
}

class AvailabilityDetail{
  int? salesPerson;
  int? customer;
  int? total;

  AvailabilityDetail({this.salesPerson, this.customer, this.total});

  AvailabilityDetail.fromJson(Map<String, dynamic> json) {
    salesPerson = json['sales_person'];
    customer = json['customer'];
    total = json['total'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['sales_person'] = this.salesPerson;
    data['customer'] = this.customer;
    data['total'] = this.total;
    return data;
  }
}