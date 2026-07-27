import 'package:flutter/material.dart';

class StockControllers {
  final TextEditingController physicalStockController = TextEditingController();
  final TextEditingController physicalStockTotalController = TextEditingController();

  final TextEditingController saleController = TextEditingController();
  final TextEditingController saleTotalController = TextEditingController();

  final TextEditingController returnController = TextEditingController();
  final TextEditingController returnTotalController = TextEditingController();

  final TextEditingController expiryController = TextEditingController();
  final TextEditingController expiryTotalController = TextEditingController();

  final TextEditingController damageController = TextEditingController();
  final TextEditingController damageTotalController = TextEditingController();

  final TextEditingController totalQty = TextEditingController();
  final TextEditingController totalSum = TextEditingController();
  final TextEditingController totalStock = TextEditingController();
  final TextEditingController diff = TextEditingController();
  final TextEditingController cbal = TextEditingController();
  final TextEditingController weightdenomination = TextEditingController();
}
class Focusnodes{
  final FocusNode physicalStockFocus = FocusNode();
  final FocusNode saleFocus = FocusNode();
  final FocusNode returnFocus = FocusNode();
  final FocusNode ExpiryFocus = FocusNode();
  final FocusNode damageFocus = FocusNode();
}