import 'package:flutter/material.dart';

class EntryModel {
  TextEditingController shortExcessController;
  TextEditingController descriptionController;
  TextEditingController amountController;
  TextEditingController customerNameController;
  TextEditingController CashinHand;
  TextEditingController Imprest;
  List<TextEditingController> denominationControllers;
  List<Map<String, dynamic>> bills; // Changed to dynamic

  EntryModel({
    required this.shortExcessController,
    required this.descriptionController,
    required this.amountController,
    required this.customerNameController,
    required this.CashinHand,
    required this.Imprest,
    List<TextEditingController>? denominationControllers,
  }) : denominationControllers = denominationControllers ??
      List.generate(10, (_) => TextEditingController(text: '0')),
        bills = [];

  void dispose() {
    shortExcessController.dispose();
    descriptionController.dispose();
    amountController.dispose();
    customerNameController.dispose();
    CashinHand.dispose();
    Imprest.dispose();
    for (var controller in denominationControllers) {
      controller.dispose();
    }
  }
}