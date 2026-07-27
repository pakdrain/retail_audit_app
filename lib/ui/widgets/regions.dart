class Regions {
  String? regionName;
  int? regionValue;
  Regions({this.regionName,this.regionValue});
}

List<Regions> regionList = [
  Regions(regionName: 'North Region', regionValue: 14),
  Regions(regionName: 'Central Region', regionValue: 15),
  Regions(regionName: 'South Region', regionValue: 16),
  Regions(regionName: 'KFC/ NAVY/ HASHOO/ OTHERS', regionValue: 22),
];
List<Regions> NorthregionList = [
  Regions(regionName: 'North Region', regionValue: 14),
];

class CustomerType {
  String? customerType;
  String? customerTypeValue;
  CustomerType({required this.customerType, required this.customerTypeValue});
}

List<CustomerType> customerTypeList = [
  CustomerType(customerType: 'TPR', customerTypeValue: "SABROSO"),
  CustomerType(customerType: 'FS', customerTypeValue: "PLANT"),
  CustomerType(customerType: 'TPR/FS', customerTypeValue: '2'),
];

class CustomerTypes {
  String? custType;
  String? custTypeValue;
  CustomerTypes({ this.custType,  this.custTypeValue});
}

List<CustomerTypes> customerTypesList = [
  CustomerTypes(custType: 'TPR', custTypeValue: "SABROSO"),
  CustomerTypes(custType: 'FS', custTypeValue: "PLANT"),
];


class Quater {
  String? quaterType;
  String? quaterValue;
  Quater({ this.quaterType,  this.quaterValue});
}

List<Quater> quaterList = [
  Quater(quaterType: 'Q1', quaterValue: "1"),
  Quater(quaterType: 'Q2', quaterValue: "2"),
  Quater(quaterType: 'Q3', quaterValue: "3"),
  Quater(quaterType: 'Q4', quaterValue: "4"),

];


class Year {
  String? yearType;
  Year({ this.yearType});
}

List<Year> yearList = [
  Year(yearType: '2022'),
  Year(yearType: '2023'),
  Year(yearType: '2024'),
  Year(yearType: '2025'),
  Year(yearType: '2026'),

];