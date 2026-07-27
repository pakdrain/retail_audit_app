import 'package:flutter/material.dart';

class Product {
  String title;
  bool isSelected;
  Product({required this.title, required this.isSelected});
}

List<Product> products = [
  Product(title: "NUGGETS", isSelected: false),
  Product(title: "CRISPY POPPERS", isSelected: false),
  Product(title: "SEEKH KABAB", isSelected: false),
  Product(title: "ZESTY FILLET", isSelected: false),
  Product(title: "CHICON FRIES", isSelected: false),
  Product(title: "CRISPY BURGER PATTY", isSelected: false),
  Product(title: "CRISPY CHICKEN STRIPS", isSelected: false),
  Product(title: "CHAPLI KABAB", isSelected: false),
  Product(title: "WINGERS", isSelected: false),
  Product(title: "KOFTA", isSelected: false),
];

class SraItem {
  TextEditingController sraNoController = TextEditingController();
  TextEditingController sraDamagedAmountController = TextEditingController();
  TextEditingController sraDateController = TextEditingController();
}

class CashItem {
  TextEditingController cashNoController = TextEditingController();
  TextEditingController cashAmountController = TextEditingController();
  TextEditingController cashDateController = TextEditingController();
}

class ChequeItem {
  TextEditingController chequeNoController = TextEditingController();
  TextEditingController chequeMrNoController = TextEditingController();
  TextEditingController chequeAmountController = TextEditingController();
  TextEditingController chequeDateController = TextEditingController();
  TextEditingController chequeMrDateController = TextEditingController();
}
class BrandsNames {
  String title;
  bool brandSelected;
  bool freezerSelected;
  BrandsNames({required this.title, required this.brandSelected,required this.freezerSelected});
}

List<BrandsNames> brandsNames = [
  BrandsNames(title: "K&N'S", brandSelected: false,freezerSelected: false),
  BrandsNames(title: "MENU", brandSelected: false,freezerSelected: false),
  BrandsNames(title: "SUFI ", brandSelected: false,freezerSelected: false),
  BrandsNames(title: "BIG BIRD", brandSelected: false,freezerSelected: false),
  BrandsNames(title: "DAWN", brandSelected: false,freezerSelected: false),
  BrandsNames(title: "PK Meat", brandSelected: false,freezerSelected: false),
  BrandsNames(title: "Monsalwa", brandSelected: false,freezerSelected: false),
];

