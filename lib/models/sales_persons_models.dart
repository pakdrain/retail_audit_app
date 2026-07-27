class SalesPersons {
  int? salesPersonId;
  String? salesPersonName;
  String? salesPersonFatherName;
  String? cell;
  String? phone;
  String? salesArea;
  String? designation;
  String? supervisorId;
  String? remarks;
  int? createdBy;
  String? creationDate;
  String? lastUpdateDate;
  int? lastUpdateBy;
  String? nicNo;
  String? companyType;
  String? branchId;
  String? branchName;
  String? region;
  int? regionalSalesManager;
  int? areaSalesOfficer;
  int? assistantSalesManager;
  int? salesPromotionOfficer;
  int? salesPerson;
  int? empId;

  SalesPersons(
      {this.salesPersonId,
      this.salesPersonName,
      this.salesPersonFatherName,
      this.cell,
      this.phone,
      this.salesArea,
      this.designation,
      this.supervisorId,
      this.remarks,
      this.createdBy,
      this.creationDate,
      this.lastUpdateDate,
      this.lastUpdateBy,
      this.nicNo,
      this.companyType,
      this.branchId,
      this.branchName,
      this.region,
      this.regionalSalesManager,
      this.areaSalesOfficer,
      this.assistantSalesManager,
      this.salesPromotionOfficer,
      this.salesPerson,
      this.empId});

  SalesPersons.fromJson(Map<String, dynamic> json) {
    salesPersonId = json['sales_person_id'];
    salesPersonName = json['sales_person_name'];
    salesPersonFatherName = json['sales_person_father_name'];
    cell = json['cell'];
    phone = json['phone'];
    salesArea = json['sales_area'];
    designation = json['designation'];
    supervisorId = json['supervisor_id'];
    remarks = json['remarks'];
    createdBy = json['created_by'];
    creationDate = json['creation_date'];
    lastUpdateDate = json['last_update_date'];
    lastUpdateBy = json['last_update_by'];
    nicNo = json['nic_no'];
    companyType = json['company_type'];
    branchId = json['branch_id'];
    branchName = json['branch_name'];
    region = json['region'];
    regionalSalesManager = json['regional_sales_manager'];
    areaSalesOfficer = json['area_sales_officer'];
    assistantSalesManager = json['assistant_sales_manager'];
    salesPromotionOfficer = json['sales_promotion_officer'];
    salesPerson = json['sales_person'];
    empId = json['emp_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['sales_person_id'] = salesPersonId;
    data['sales_person_name'] = salesPersonName;
    data['sales_person_father_name'] = salesPersonFatherName;
    data['cell'] = cell;
    data['phone'] = phone;
    data['sales_area'] = salesArea;
    data['designation'] = designation;
    data['supervisor_id'] = supervisorId;
    data['remarks'] = remarks;
    data['created_by'] = createdBy;
    data['creation_date'] = creationDate;
    data['last_update_date'] = lastUpdateDate;
    data['last_update_by'] = lastUpdateBy;
    data['nic_no'] = nicNo;
    data['company_type'] = companyType;
    data['branch_id'] = branchId;
    data['branch_name'] = branchName;
    data['region'] = region;
    data['regional_sales_manager'] = regionalSalesManager;
    data['area_sales_officer'] = areaSalesOfficer;
    data['assistant_sales_manager'] = assistantSalesManager;
    data['sales_promotion_officer'] = salesPromotionOfficer;
    data['sales_person'] = salesPerson;
    data['emp_id'] = empId;
    return data;
  }
}
