import 'dart:convert';
import 'dart:io';

import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:google_maps_place_picker_mb/google_maps_place_picker.dart';
import 'package:intl/intl.dart';
import 'package:keep_screen_on/keep_screen_on.dart';
import 'package:multi_select_flutter/chip_display/multi_select_chip_display.dart';
import 'package:multi_select_flutter/dialog/multi_select_dialog_field.dart';
import 'package:multi_select_flutter/util/multi_select_item.dart';
import 'package:retail_audit_app/constants/constants.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:retail_audit_app/ui/widgets/product.dart';
import 'package:retail_audit_app/ui/widgets/reuseable_text_field.dart';
// import 'package:google_maps_flutter/google_maps_flutter.dart';
// import 'package:google_maps_place_picker_mb/google_maps_place_picker.dart';
import 'package:provider/provider.dart';
import 'package:searchable_paginated_dropdown/searchable_paginated_dropdown.dart';
import 'package:signature/signature.dart';


import '../../constants/dropdown_values.dart';
import '../../constants/gmap_key.dart';
import '../../controller/Ar_customer_controller.dart';
import '../../controller/DbmsControllers.dart';
import '../../controller/auditorremarks.dart';
import '../../controller/customerdetails_controller.dart';
import '../../controller/product_controller.dart';
import '../../controller/sales_persons_controller.dart';
import '../../controller/scan_repository.dart';
import '../../controller/survey_controller.dart';
import '../../models/CustomerDbmsdettails.dart';
import '../../models/CustomerDetails_model.dart';

import '../../models/ar_customers_models.dart';
import '../../models/auditoremarks.dart';
import '../../models/cust_details_format.dart';
import '../../models/product_models.dart';
import '../../models/sales_persons_models.dart';
import '../../services/shared_pref_service.dart';
import '../widgets/compressimage.dart';
import '../widgets/dialgues.dart';
import '../widgets/navigation_bar.dart';
import '../widgets/regions.dart';
import '../widgets/reuseable_buttons.dart';
import '../widgets/reuseable_dropdownbutton.dart';
import '../widgets/reuseble_conatiner.dart';
import 'add_stocktake_screen.dart';

enum MrEnum { cash, cheque }

MrEnum? _mrType;

class DBMSForm extends StatefulWidget {
  const DBMSForm({super.key});
  @override
  State<DBMSForm> createState() => _DBMSFormState();
}

class _DBMSFormState extends State<DBMSForm> {
  CustomerDbmsDetails? dbmscustdetails;
  custname? selectedCustomer;
  SalesPersons? selectedSalesPerson;
  TextEditingController subCustomerSearchController = TextEditingController();
  SubCustomerModel? selectedSubCustomer;
  final centrializedBalanceController = TextEditingController();
  int? retailId;
  final _formKey = GlobalKey<FormState>();
  late SignatureController _controller;
  late TextEditingController _base64Controller; // Controller for TextField

  final Color _penColor = Colors.black;
  final double _penStrokeWidth = 5.0;
  int _latestRequestId=0;
  @override
  void initState() {
    _controller = SignatureController(
      penStrokeWidth: _penStrokeWidth,
      penColor: _penColor,
    );
    _base64Controller = TextEditingController();
    auditDateController.text =
    "${currentDate.day}-${currentDate.month}-${currentDate.year}";

    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      retailId = null;
      final provider =
      Provider.of<CustomersDetailsController>(context, listen: false)
          .getDbmsCustomerDetailData();

      _loadRemarks();
      Provider.of<CustomersDetailsController>(context, listen: false)
          .getdbmsCustomerData();
      print("saleperint: ${selectedSalesPerson!.salesPerson.toString()}");
      //selectedCustomer = provider.arCustomersList.first;
      Provider.of<ArCustomersController>(context, listen: false)
          .getCustomerData();
      KeepScreenOn.turnOn(withAllowLockWhileScreenOn: true);

      super.initState();
    });
  }
  void submitForm() {



  }
// Add this method inside your StatefulWidget's State class
  void _updateContainerVisibility() {
    // Condition 1: If freezerQtyValue is exactly "7", both containers are false.
    // This is handled first as an explicit override.
    if (freezerQtyValue == "7") {
      showFirstContainer = true;
      showSecondContainer = true;
    }
    // Condition 2: If customer owns the freezer ("YES")
    else if (customerOwnedFreezerValue == "YES") {
      if (freezerQtyValue == '0' || freezerQtyValue == "" || freezerQtyValue == null) {
        // Customer owns freezer, but qty is 0 or empty/null
        showFirstContainer = false;
        showSecondContainer = true;
      } else {
        // Customer owns freezer and qty is not 0
        showFirstContainer = true;
        showSecondContainer = true;
      }
    }
    // Condition 3: If customer does NOT own the freezer ("NO") or value is empty/null
    else if (customerOwnedFreezerValue == "NO" || customerOwnedFreezerValue == "") {
      if (freezerQtyValue == '0' || freezerQtyValue == "" || freezerQtyValue == null) {
        // Customer does not own freezer, and qty is 0 or empty/null
        showFirstContainer = false;
        showSecondContainer = false;
      } else {
        // Customer does not own freezer, but qty is not 0
        showFirstContainer = true;
        showSecondContainer = true;
      }
    }
    // Default / Fallback: If none of the above specific conditions are met
    else {
      showFirstContainer = false;
      showSecondContainer = false;
    }
  }
  void checkCriticalCondition() {
    setState(() {
      // Check all conditions
      // fBadConditionValue = newvalue!;
      int badValue = int.tryParse(fBadConditionValue.toString()) ?? 0;
      // isCritical = badValue > 0;
      // priceListUpdatedValue = newvalue!;
      final  isstrict = priceListUpdatedValue == "N/A" || priceListUpdatedValue == "NOT UPDATED";


      if (badValue > 0 ||
          isstrict ||
          properlyStackedValue == "NO" ||
          stockConditionValue == "EXPIRED" ||
          stockConditionValue == "DAMAGE" ||
          stockConditionValue == "EXP/DAM"||
          productsAvailibiltyValue == "NO"
      ) {
        isCritical = true; // Auto-select Critical
        setState(() {});
      }else{
        isCritical = false;
        setState(() {});
      }
    });
  }

  // void checkCriticalCondition() {
  //   setState(() {
  //     // Check all conditions
  //     if (fBadConditionValue == "ho" ||
  //         priceListUpdatedValue == "Not update" ||
  //         priceListUpdatedValue == "N/A" ||
  //         properlyStackedValue == "NO" ||
  //         stockConditionValue == "Damage" ||
  //         stockConditionValue == "EXPIRED" ||
  //         stockConditionValue == "EXP/DAM") {
  //       isCritical = true; // Auto-select Critical
  //     } else {
  //       isCritical = false; // Deselect if conditions are not met
  //     }
  //   });
  // }

  String? selectedSalesPerson1;
  TextEditingController salesName1Controller = TextEditingController();
  TextEditingController AORController = TextEditingController();
  List<String> formattedRemarks = [];
  List<Remarks> auditorRemarksList = [];
  List<String> selectedRemarks = [];
  String concatenatedRemarks='';
  final ApiServiceController apiService = ApiServiceController();
  Future<void> _loadRemarks() async {
    List<Remarks> remarks = await apiService.getAuditorRemarksData();
    setState(() {
      auditorRemarksList = remarks;
      // Format remarks with numbering
      formattedRemarks = auditorRemarksList
          .asMap()
          .entries
          .map((entry) => '${entry.key + 1}. ${entry.value.remarks}')
          .toList();
    });
  }

  calculateTotalAmounttax() {
    int taxTotalAmount = 0;
    for (var tax in taxFields) {
      try {
        taxTotalAmount += tax!.taxchallanamountController.text.isNotEmpty
            ? int.parse(tax.taxchallanamountController.text)
            : 0;
      } catch (e) {
        debugPrint(e.toString());
      }
    }
    return taxTotalAmount;
  }

  int calculateTotalAmountSra() {
    int sraTotalAmount = 0;

    for (var sra in sraList) {
      try {
        double nopack = double.tryParse(sra!.packetnumberController.text) ?? 0.0;
        double pktrate = double.tryParse(sra.packetrateController.text) ?? 0.0;

        double amount = nopack * pktrate;

        // Update the damaged amount text field
        sra.sraDamagedAmountController.text =
        amount > 0 ? amount.toStringAsFixed(0) : '';

        // Accumulate if the field has valid value
        if (sra.sraDamagedAmountController.text.isNotEmpty) {
          sraTotalAmount += int.parse(sra.sraDamagedAmountController.text);
        }

      } catch (e) {
        debugPrint(e.toString());
      }
    }

    return sraTotalAmount;
  }



  void updateTotalAmount() {
    int newTotal = 0;
    for (var sra in sraList) {
      try {
        newTotal += sra!.sraDamagedAmountController.text.isNotEmpty
            ? int.parse(sra.sraDamagedAmountController.text)
            : 0;
      } catch (e) {
        debugPrint("Error: ${e.toString()}");
      }
    }

    // Total update
    setState(() {
      alltotalamountController.text = newTotal.toString();
    });
  }
  int calculateTotalAmountSra2() {
    int sraTotalAmount = 0;

    for (var sra in SraItem2LIST) {
      try {
        double nopack = double.tryParse(sra!.packetnumberController.text.trim()) ?? 0.0;
        double pktrate = double.tryParse(sra.packetrateController.text.trim()) ?? 0.0;
        double amount = nopack * pktrate;

        // Clear field if amount is zero, else set calculated amount
        if (amount > 0) {
          sra.sraDamagedAmountController.text = amount.toStringAsFixed(0);
          sraTotalAmount += amount.toInt();
        } else {
          sra.sraDamagedAmountController.text = '';
        }

      } catch (e) {
        debugPrint("Error in calculateTotalAmountSra2: ${e.toString()}");
      }
    }

    return sraTotalAmount;
  }

  void updateTotalAmountforsra2() {
    int newTotal = 0;
    for (var sra in SraItem2LIST) {
      try {
        newTotal += sra!.sraDamagedAmountController.text.isNotEmpty
            ? int.parse(sra.sraDamagedAmountController.text)
            : 0;
      } catch (e) {
        debugPrint("Error: ${e.toString()}");
      }
    }

    // Total update
    setState(() {
      sra2alltotalamountController.text = newTotal.toString();
    });
  }
  bool shouldHideSizedBox() {
    return customerTypes?.customerTypeValue == "PLANT" &&
        freezerInERPController.text == "0";
  }

  //
  // calculateDifferenceAmount() {
  //   int sumOfMr = 0;
  //   int sumOfMr2 = 0;
  //   int damagStockAmount = 0;
  //   int confirmBalance = 0;
  //   dynamic customerBalance = 0;
  //   int taxAmount = 0;
  //   int centralizedBalance = 0; // Add centralized balance variable
  //
  //   // Get centralized balance value (assuming you have a controller or variable for it)
  //   // You might need to add a TextEditingController for centralized balance
  //   try {
  //     centralizedBalance = centrializedBalanceController.text.isNotEmpty
  //         ? int.parse(centrializedBalanceController.text.trim())
  //         : 0;
  //   } catch (e) {
  //     debugPrint("Error parsing centralized balance: $e");
  //   }
  //
  //   for (var sra in sraList) {
  //     try {
  //       damagStockAmount +=
  //       sra?.sraDamagedAmountController.text.isNotEmpty ?? false
  //           ? int.parse(sra!.sraDamagedAmountController.text)
  //           : 0;
  //     } catch (e) {
  //       debugPrint("$e");
  //     }
  //   }
  //   for (var sra in SraItem2LIST) {
  //     try {
  //       damagStockAmount +=
  //       sra?.sraDamagedAmountController.text.isNotEmpty ?? false
  //           ? int.parse(sra!.sraDamagedAmountController.text)
  //           : 0;
  //     } catch (e) {
  //       debugPrint("$e");
  //     }
  //   }
  //
  //   // Calculate sumOfMr from cashList
  //   for (var cash in cashList) {
  //     try {
  //       sumOfMr += cash?.cashAmountController.text.isNotEmpty ?? false
  //           ? int.parse(cash!.cashAmountController.text)
  //           : 0;
  //     } catch (e) {
  //       debugPrint("$e");
  //     }
  //   }
  //
  //   for (var chk in chequeList) {
  //     try {
  //       sumOfMr2 += chk?.chequeAmountController.text.isNotEmpty ?? false
  //           ? int.parse(chk!.chequeAmountController.text)
  //           : 0;
  //     } catch (e) {
  //       debugPrint("$e");
  //     }
  //   }
  //
  //   for (var tax in taxFields) {
  //     try {
  //       taxAmount += tax?.taxchallanamountController.text.isNotEmpty ?? false
  //           ? int.parse(tax!.taxchallanamountController.text)
  //           : 0;
  //     } catch (e) {
  //       debugPrint("$e");
  //     }
  //   }
  //
  //   try {
  //     confirmBalance += confirmedBalanceController.text.isNotEmpty
  //         ? int.parse(confirmedBalanceController.text.trim())
  //         : 0;
  //   } catch (e) {
  //     debugPrint("$e");
  //   }
  //
  //   try {
  //     customerBalance += dbmscustdetails?.customerBalance ?? 0;
  //   } catch (e) {
  //     debugPrint("$e");
  //   }
  //
  //   // Calculate total of all additions (confirmBalance + sumOfMr + sumOfMr2 + damagStockAmount + taxAmount + centralizedBalance)
  //   int totalAdditions = confirmBalance + sumOfMr + sumOfMr2 + damagStockAmount + taxAmount + centralizedBalance;
  //
  //   // Calculate closing balance
  //   int closingBalance = customerBalance - totalAdditions;
  //
  //   // Apply the new logic based on closing balance
  //   if (closingBalance < 0) {
  //     // If closing balance is negative: customerBalance + totalAdditions
  //     return customerBalance + totalAdditions;
  //   } else {
  //     // If closing balance is positive or zero: customerBalance - totalAdditions
  //     return customerBalance - totalAdditions;
  //   }
  // }


  calculateDifferenceAmount() {
    int sumOfMr = 0;
    int sumOfMr2 = 0;
    int damagStockAmount = 0;
    int confirmBalance = 0;
    dynamic customerBalance = 0;
    int taxAmount = 0;
    int centralizedBalance = 0;

    // Get centralized balance value
    try {
      centralizedBalance = centrializedBalanceController.text.isNotEmpty
          ? int.parse(centrializedBalanceController.text.trim())
          : 0;
    } catch (e) {
      debugPrint("Error parsing centralized balance: $e");
    }

    // Calculate damaged stock from both lists
    for (var sra in sraList) {
      try {
        damagStockAmount +=
        sra?.sraDamagedAmountController.text.isNotEmpty ?? false
            ? int.parse(sra!.sraDamagedAmountController.text)
            : 0;
      } catch (e) {
        debugPrint("$e");
      }
    }

    for (var sra in SraItem2LIST) {
      try {
        damagStockAmount +=
        sra?.sraDamagedAmountController.text.isNotEmpty ?? false
            ? int.parse(sra!.sraDamagedAmountController.text)
            : 0;
      } catch (e) {
        debugPrint("$e");
      }
    }

    // Calculate sum from cashList
    for (var cash in cashList) {
      try {
        sumOfMr += cash?.cashAmountController.text.isNotEmpty ?? false
            ? int.parse(cash!.cashAmountController.text)
            : 0;
      } catch (e) {
        debugPrint("$e");
      }
    }

    // Calculate sum from chequeList
    for (var chk in chequeList) {
      try {
        sumOfMr2 += chk?.chequeAmountController.text.isNotEmpty ?? false
            ? int.parse(chk!.chequeAmountController.text)
            : 0;
      } catch (e) {
        debugPrint("$e");
      }
    }

    // Calculate tax amount
    for (var tax in taxFields) {
      try {
        taxAmount += tax?.taxchallanamountController.text.isNotEmpty ?? false
            ? int.parse(tax!.taxchallanamountController.text)
            : 0;
      } catch (e) {
        debugPrint("$e");
      }
    }

    // Get confirmed balance
    try {
      confirmBalance += confirmedBalanceController.text.isNotEmpty
          ? int.parse(confirmedBalanceController.text.trim())
          : 0;
    } catch (e) {
      debugPrint("$e");
    }

    // Get customer balance
    try {
      customerBalance += dbmscustdetails?.customerBalance ?? 0;
    } catch (e) {
      debugPrint("$e");
    }

    // Calculate total additions
    int totalAdditions = sumOfMr + sumOfMr2 + damagStockAmount + taxAmount + centralizedBalance;

    // Calculate closing balance (customer balance - total additions)
    int closingBalance = customerBalance - totalAdditions;

    // Calculate reconcile balance
    int reconcileBalance;

    if (confirmBalance > closingBalance) {
      // When confirmed balance is greater than closing balance
      // Example: closingBalance = -4, confirmBalance = 100
      // Result: -104 (always negative)
      reconcileBalance = closingBalance - confirmBalance;
      // Or simply: reconcileBalance = -(confirmBalance - closingBalance);
    } else {
      // Normal case: when closing balance is greater or equal to confirm balance
      reconcileBalance = closingBalance - confirmBalance;
    }

    // Return the reconcile balance (will be negative when confirmBalance > closingBalance)
    return reconcileBalance;
  }
  // calculateDifferenceAmount() {
  //   int sumOfMr = 0;
  //   int sumOfMr2 = 0;
  //   int damagStockAmount = 0;
  //   int confirmBalance = 0;
  //   dynamic customerBalance = 0;
  //   int taxAmount = 0;
  //   for (var sra in sraList) {
  //     try {
  //       damagStockAmount +=
  //       sra?.sraDamagedAmountController.text.isNotEmpty ?? false
  //           ? int.parse(sra!.sraDamagedAmountController.text)
  //           : 0;
  //     } catch (e) {
  //       debugPrint("$e");
  //     }
  //   }
  //   // Calculate sumOfMr from cashList
  //   for (var cash in cashList) {
  //     try {
  //       sumOfMr += cash?.cashAmountController.text.isNotEmpty ?? false
  //           ? int.parse(cash!.cashAmountController.text)
  //           : 0;
  //     } catch (e) {
  //       debugPrint("$e");
  //     }
  //   }
  //   for (var chk in chequeList) {
  //     try {
  //       sumOfMr2 += chk?.chequeAmountController.text.isNotEmpty ?? false
  //           ? int.parse(chk!.chequeAmountController.text)
  //           : 0;
  //     } catch (e) {
  //       debugPrint("$e");
  //     }
  //   }
  //   for (var tax in taxFields) {
  //     try {
  //       taxAmount += tax?.taxchallanamountController.text.isNotEmpty ?? false
  //           ? int.parse(tax!.taxchallanamountController.text)
  //           : 0;
  //     } catch (e) {
  //       debugPrint("$e");
  //     }
  //   }
  //   try {
  //     confirmBalance += confirmedBalanceController.text.isNotEmpty
  //         ? int.parse(confirmedBalanceController.text.trim())
  //         : 0;
  //   } catch (e) {
  //     debugPrint("$e");
  //   }
  //   try {
  //     customerBalance += dbmscustdetails?.customerBalance??0;
  //   } catch (e) {
  //     debugPrint("$e");
  //   }
  //   return customerBalance -
  //       (confirmBalance + sumOfMr + sumOfMr2 + damagStockAmount + taxAmount);
  // }

  calculateTotalAmountMr() {
    int cashTotalAmount = 0;
    int chkTotalAmount = 0;

    for (var cash in cashList) {
      try {
        // Try to parse the string into a double
        cashTotalAmount += cash!.cashAmountController.text.isNotEmpty
            ? int.parse(cash.cashAmountController.text)
            : 0;
      } catch (e) {
        debugPrint("$e");
      }
    }
    for (var chk in chequeList) {
      try {
        // Try to parse the string into a double
        cashTotalAmount += chk!.chequeAmountController.text.isNotEmpty
            ? int.parse(chk.chequeAmountController.text)
            : 0;
      } catch (e) {
        debugPrint("$e");
      }
    }
    return cashTotalAmount + chkTotalAmount;
  }

  Future<String> selectDate(String dateformat) async {
    DateTime? pickedDate = await showDatePicker(
        context: context,
        initialDate: DateTime.now(),
        firstDate: DateTime(2000),
        lastDate: DateTime(2030));
    if (pickedDate != null) {
      dateformat = DateFormat("dd-MM-yyyy").format(pickedDate);
    }
    return dateformat;
  }

  final currentDate = DateTime.now();
  double? auditLatitude;
  double? auditLongitude;
  String generateResultString(List<Product> selectedProducts) {
    String result = "";
    for (var product in selectedProducts) {
      result += product.isSelected ? "Y" : "N";
    }
    return result;
  }

  List<String> productResults = List.filled(products.length, "");
  List<Product> selectedProducts = [];
  bool isSubmitPressed = false;
  Regions? regions;
  CustomerType? customerTypes;
  String? freezerQtyValue;
  String? customerStatusValue='';
  String? cityValue;
  String? customerBehaviourValue;
  String? customerSatisfactionValue;
  String? promotersAtShopValue;
  String? salesOfficerVisitsValue;
  String? auditorVisitValue;
  String? dayOfValue;
  String? dayOfValue2;
  String? dayOfValue3;
  String? freezerPresentValue;
  String? customerOwnedFreezerValue='';
  String? freezerLocationValue;
  String? fBadConditionValue;
  String? fGoodConditionValue;
  String? properlyStackedValue;
  String? stockConditionValue;
  String? priceListUpdatedValue;
  String? productsAvailibiltyValue;
  bool freezerQtySelected = false;
  bool selectPromoterAtshop = false;
  bool isfinCritical = false;
  bool showFirstContainer = false;
  bool showSecondContainer = false;
  String? frontSide;
  String? freezerInside;
  String? freezerOutside;
  String? priceList;
  String? barcode;
  String? extra1;
  String? extra2;
  String? extra3;
  String? extra4;
  String? extra5;
  String? extra6;
  String? extra7;
  String? base64String;
  bool isCritical = false;
  bool location = false;
  final textsize = const TextStyle(fontSize: 16, fontWeight: FontWeight.bold);
  List<String?> base64Strings = [];
  List<SraItem?> sraList = [];
  List<SraItem2?> SraItem2LIST = [];
  List<TaxItems?> taxFields = [];
  List<CashItem?> cashList = [];
  List<ChequeItem?> chequeList = [];
  int selectedImageCount = 0;
  bool isMrCashSelected = false;
  bool isMrChequeSelected = false;
  bool productVaalue = false;
  ConstValues constValue = ConstValues();
  // CompressImage compressImage = CompressImage();
  final damagedStockController = TextEditingController();
  final salesNameController = TextEditingController();
  final customerNameController = TextEditingController();
  final auditDateController = TextEditingController();
  final confirmedBalanceController = TextEditingController();
  final damageStockController = TextEditingController();
  final sumOfMRController = TextEditingController();
  final differenceController = TextEditingController();
  final dayDiffController = TextEditingController();
  final noOfPacketsController = TextEditingController();
  final oldSoNameController = TextEditingController();
  final promoterNameController = TextEditingController();
  final promoterNameController2 = TextEditingController();
  final promoterNameController3 = TextEditingController();
  final oldSoAmountController = TextEditingController();
  final customerRemarksController = TextEditingController();
  final auditorRemarksController = TextEditingController();
  final salesTeamRemarksController = TextEditingController();
  final emailController = TextEditingController();
  final whatsappController = TextEditingController();
  final locationController = TextEditingController();
  final shopFontSideController = TextEditingController();
  final statusController = TextEditingController();
  final freezerRentController = TextEditingController();
  final cityController = TextEditingController();
  final closingBalanceController = TextEditingController();
  final lastInvoiceAmountController = TextEditingController();
  final lastInvoiceDateController = TextEditingController();
  final lastReceivedAmountController = TextEditingController();
  final lastReceivedDateController = TextEditingController();
  final paymentTermsController = TextEditingController();
  final creditLimitController = TextEditingController();
  final alltotalamountController = TextEditingController();
  final sra2alltotalamountController = TextEditingController();
  // final taxChallanController = TextEditingController();
  // final taxChallanMonthController = TextEditingController();
  final freezerInERPController = TextEditingController();
  CompressImage compressImage = CompressImage();

  get amountController => null;
  @override
  void dispose() {
    damagedStockController.dispose();
    salesName1Controller.dispose();
    AORController.dispose();
    salesNameController.dispose();
    customerNameController.dispose();
    auditDateController.dispose();
    confirmedBalanceController.dispose();
    damageStockController.dispose();
    sumOfMRController.dispose();
    differenceController.dispose();
    dayDiffController.dispose();
    noOfPacketsController.dispose();
    oldSoNameController.dispose();
    promoterNameController.dispose();
    oldSoAmountController.dispose();
    customerRemarksController.dispose();
    auditorRemarksController.dispose();
    salesTeamRemarksController.dispose();
    emailController.dispose();
    whatsappController.dispose();
    locationController.dispose();
    shopFontSideController.dispose();
    statusController.dispose();
    freezerRentController.dispose();
    cityController.dispose();
    closingBalanceController.dispose();
    lastInvoiceAmountController.dispose();
    lastInvoiceDateController.dispose();
    lastReceivedAmountController.dispose();
    lastReceivedDateController.dispose();
    paymentTermsController.dispose();
    creditLimitController.dispose();
    // taxChallanController.dispose();
    // taxChallanMonthController.dispose();
    freezerInERPController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    final size = MediaQuery.of(context).size;
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 40,
        leading: IconButton(
            onPressed: () {
              //Navigator.pop(context);
            },
            icon: const Icon(
              Icons.arrow_back_ios_new_outlined,
              size: 15,
            )),
        automaticallyImplyLeading: false,
        iconTheme: const IconThemeData(color: Colors.white),
        backgroundColor: ConstColors.greenColor,
        elevation: 0.0,
        title: const Text(
          "DBMS Form",
          style: TextStyle(
              color: ConstColors.white,
              fontSize: 16,
              fontWeight: FontWeight.w700,
              fontFamily: 'avenirMedium.ttf'),
        ),
      ),
      body: LayoutBuilder(
          builder: (BuildContext context, BoxConstraints constraints) {
            return Container(
              height: constraints.maxHeight,
              width: constraints.maxWidth,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.bottomCenter,
                  end: Alignment.topCenter,
                  tileMode: TileMode.mirror,
                  colors: [
                    ConstColors.greenColor,
                    ConstColors.blueColor,
                  ],
                ),
              ),
              child: SingleChildScrollView(
                child: Form(
                  key: _formKey,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(15.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Customer Information
                            ResuableContainer(title: "Customer Information"),
                            const SizedBox(height: 15),
                            SizedBox(
                              width: size.width * 0.9,
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceAround,
                                children: [
                                  Container(
                                    height: 60,
                                    width: size.width * 0.44,
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      // boxShadow: [
                                      //   BoxShadow(
                                      //     color: Colors.green,
                                      //     blurRadius: 8,
                                      //     offset:
                                      //     const Offset(0, 4), // Shadow position
                                      //   ),
                                      // ],
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: ClipRRect(
                                      borderRadius: BorderRadius.circular(12),
                                      child: DropdownButtonHideUnderline(
                                        child: DropdownButtonFormField<Regions>(
                                          focusColor: Colors.white,
                                          iconSize: 25,
                                          // validator: (v){
                                          //
                                          //   if(v?.regionValue == null){
                                          //
                                          //     return "Region is required";
                                          //   }
                                          //   else{
                                          //     null;
                                          //   }
                                          //},
                                          elevation: 0,
                                          style: const TextStyle(
                                              fontSize: 16,
                                              color: ConstColors.black,
                                              fontWeight: FontWeight.w600),
                                          value: regions,
                                          decoration: const InputDecoration(
                                            contentPadding: EdgeInsets.symmetric(
                                                vertical: 8, horizontal: 16),
                                            label: Text(
                                              "Region",
                                              style: TextStyle(
                                                  fontFamily: 'avenirMedium.ttf'),
                                            ),
                                            filled: true,
                                            fillColor: Colors.white,
                                            border: InputBorder.none,
                                            enabledBorder: InputBorder.none,
                                            errorBorder: InputBorder.none,
                                            disabledBorder: InputBorder.none,
                                            floatingLabelStyle: TextStyle(
                                                color: ConstColors.black,
                                                fontSize: 18),
                                          ),
                                          onTap: () {
                                            selectedSalesPerson = null;
                                          },
                                          onChanged: (newvalue) {
                                            setState(() {
                                              regions = newvalue!;
                                              Provider.of<SalesPersonsController>(
                                                  context,
                                                  listen: false)
                                                  .getSalesPersonData(
                                                  regions!.regionValue,
                                                  customerTypes!
                                                      .customerTypeValue);
                                            });
                                          },
                                          items: NorthregionList.map((valueItem) {
                                            return DropdownMenuItem(
                                              value: valueItem,
                                              child: Text(valueItem.regionName!),
                                            );
                                          }).toList(),
                                        ),
                                      ),
                                    ),
                                  ),
                                  SizedBox(width: 0),
                                  Container(
                                    height: 60,
                                    width: size.width * 0.44,
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: ClipRRect(
                                      borderRadius: BorderRadius.circular(12),
                                      child: DropdownButtonHideUnderline(
                                        child:
                                        DropdownButtonFormField<CustomerType>(
                                          focusColor: Colors.white,
                                          elevation: 0,
                                          iconSize: 30,
                                          style: const TextStyle(
                                            fontSize: 14,
                                            color: ConstColors.black,
                                            fontWeight: FontWeight.w600,
                                          ),
                                          value: customerTypes,
                                          decoration: const InputDecoration(
                                            contentPadding: EdgeInsets.symmetric(
                                                vertical: 8, horizontal: 16),
                                            label: Text(
                                              "Customer Type",
                                              style: TextStyle(
                                                  fontFamily: 'avenirMedium.ttf'),
                                            ),
                                            filled: true,
                                            fillColor: Colors.white,
                                            border: InputBorder.none,
                                            floatingLabelStyle: TextStyle(
                                              color: ConstColors.black,
                                              fontSize: 18,
                                            ),
                                          ),
                                          onTap: () {
                                            selectedSalesPerson = null;
                                          },
                                          onChanged: (value) {
                                            setState(() {
                                              customerTypes = value!;

                                              Provider.of<SalesPersonsController>(
                                                  context,
                                                  listen: false)
                                                  .getSalesPersonData(
                                                  regions!.regionValue,
                                                  customerTypes!
                                                      .customerTypeValue);

                                              print(
                                                  "custype: ${customerTypes?.customerTypeValue}");
                                            });
                                          },
                                          items: customerTypeList.map((valueItem) {
                                            return DropdownMenuItem(
                                              value: valueItem,
                                              child: Text(valueItem.customerType!),
                                            );
                                          }).toList(),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 12),
                            SizedBox(
                              height: 60,
                              width: size.width * 0.9,
                              child: Container(
                                decoration: BoxDecoration(
                                  // boxShadow: [
                                  //   BoxShadow(
                                  //     color: Colors.grey.shade300,
                                  //     blurRadius: 16,
                                  //     offset: const Offset(
                                  //         0, 2), // Shadow position
                                  //   ),
                                  // ],
                                  color: Colors.white,
                                  // border: Border.all(color: Colors.black54),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: StatefulBuilder(
                                    builder: (context, builderState) {
                                      return Consumer<SalesPersonsController>(
                                          builder: (context, selesPerson, child) {
                                            if (selesPerson.isLoading) {
                                              return const Center(
                                                child: SizedBox(
                                                    height: 20,
                                                    width: 20,
                                                    child: CircularProgressIndicator()),
                                              );
                                            } else {
                                              return DropdownButtonHideUnderline(
                                                child: DropdownButton2<SalesPersons>(
                                                  iconStyleData:
                                                  const IconStyleData(iconSize: 30),
                                                  isExpanded: true,
                                                  value: selectedSalesPerson,
                                                  hint: const Text(
                                                    'Select Sales Person',
                                                    style: TextStyle(
                                                        fontFamily: 'avenirMedium.ttf'),
                                                  ),
                                                  onChanged: (selectedPerson) {
                                                    selectedCustomer = null;

                                                    if (selectedPerson != null) {
                                                      setState(() {
                                                        selectedSalesPerson = selectedPerson;

                                                        // ✅ Clear all relevant controllers here
                                                        statusController.clear();
                                                        cityController.clear();
                                                        freezerRentController.clear();
                                                        closingBalanceController.clear();
                                                        lastInvoiceDateController.clear();
                                                        lastInvoiceAmountController.clear();
                                                        lastReceivedAmountController.clear();
                                                        lastReceivedDateController.clear();
                                                        paymentTermsController.clear();
                                                        creditLimitController.clear();
                                                        differenceController.clear();
                                                        freezerInERPController.clear();
                                                        dayDiffController.clear();

                                                        // ✅ Fetch new customers for this salesperson
                                                        Provider.of<CustomersDetailsController>(
                                                          context,
                                                          listen: false,
                                                        ).getdbmsCustomerData(
                                                          salesPersonId: selectedSalesPerson!.salesPersonId,
                                                        );
                                                      });

                                                      // Optional: reset dropdown value for customers if applicable
                                                      // selectedCustomerDropdownValue = null;
                                                    }
                                                  },

                                                  items: selesPerson.salesPersonsList
                                                      .map((salesPersons) =>
                                                      DropdownMenuItem<SalesPersons>(
                                                        value: salesPersons,
                                                        child: Padding(
                                                          padding: const EdgeInsets
                                                              .symmetric(
                                                              vertical:
                                                              8.0), // Add vertical padding
                                                          child: Text(
                                                            '${salesPersons.salesPersonId ?? ''} - ${salesPersons.salesPersonName ?? ''}',
                                                            // maxLines: 2, // Allow up to 2 lines
                                                            // overflow: TextOverflow.visible,
                                                          ),
                                                        ),
                                                      ))
                                                      .toList(),
                                                  dropdownStyleData:
                                                  const DropdownStyleData(
                                                    maxHeight: 350,
                                                  ),
                                                  dropdownSearchData: DropdownSearchData(
                                                      searchController: salesNameController,
                                                      searchInnerWidgetHeight: 50,
                                                      searchInnerWidget: Container(
                                                        height: 60,
                                                        padding: const EdgeInsets.only(
                                                          top: 8,
                                                          bottom: 4,
                                                          right: 8,
                                                          left: 8,
                                                        ),
                                                        child: TextFormField(
                                                          expands: true,
                                                          maxLines: null,
                                                          controller: salesNameController,
                                                          decoration: InputDecoration(
                                                            prefixIcon:
                                                            const Icon(Icons.search),
                                                            isDense: true,
                                                            contentPadding:
                                                            const EdgeInsets.symmetric(
                                                              horizontal: 10,
                                                              vertical: 8,
                                                            ),
                                                            hintStyle: const TextStyle(
                                                                fontSize: 11),
                                                            border: OutlineInputBorder(
                                                              borderRadius:
                                                              BorderRadius.circular(1),
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                      searchMatchFn: (item, searchValues) {
                                                        final concatenatedValues =
                                                            '${item.value!.salesPersonId} ${item.value!.salesPersonName}';

                                                        return concatenatedValues
                                                            .toLowerCase()
                                                            .contains(
                                                            searchValues.toLowerCase());
                                                      }),
                                                  //This to clear the search value when you close the menu
                                                  onMenuStateChange: (isOpen) {
                                                    if (!isOpen) {
                                                      //textEditingController.clear();
                                                    }
                                                  },
                                                ),
                                              );
                                            }
                                          });
                                    }),
                              ),
                            ),
                            const SizedBox(height: 12),
                            SizedBox(
                              height: 60,
                              width: size.width * 0.9,
                              child: Container(
                                decoration: BoxDecoration(
                                  // boxShadow: [
                                  //   BoxShadow(
                                  //     color: Colors.grey.shade300,
                                  //     blurRadius: 16,
                                  //     offset: const Offset(
                                  //         0, 2), // Shadow position
                                  //   ),
                                  // ],
                                  color: Colors.white,
                                  // border: Border.all(color: Colors.black54),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Consumer<CustomersDetailsController>(builder:
                                    (context, arCustomersController, child) {
                                  if (arCustomersController.isLoading) {
                                    return const Center(
                                      child: SizedBox(
                                          height: 20,
                                          width: 20,
                                          child: CircularProgressIndicator()),
                                    );
                                  } else {
                                    return DropdownButtonHideUnderline(
                                      child: DropdownButton2<custname>(
                                        iconStyleData:
                                        const IconStyleData(iconSize: 30),
                                        isExpanded: true,
                                        value: selectedCustomer,
                                        hint: const Text(
                                          "select customer",
                                          style: TextStyle(
                                              fontFamily: 'avenirMedium.ttf'),
                                        ),

                                        // onChanged: (selectedValue) {
                                        //   // Clear all controllers first
                                        //   statusController.text = "";
                                        //   cityController.text = "";
                                        //   freezerRentController.text = "";
                                        //   closingBalanceController.text = "";
                                        //   lastInvoiceDateController.text = "";
                                        //   lastInvoiceAmountController.text = "";
                                        //   lastReceivedAmountController.text = "";
                                        //   lastReceivedDateController.text = "";
                                        //   paymentTermsController.text = "";
                                        //   creditLimitController.text = "";
                                        //   differenceController.text = "";
                                        //   freezerInERPController.text = "";
                                        //   dayDiffController.text = "";
                                        //
                                        //   selectedCustomer = selectedValue!;
                                        //
                                        //   if (selectedCustomer != null) {
                                        //     setState(() {
                                        //       // Temporarily clear previous customerDetails before API call
                                        //       dbmscustdetails = null;
                                        //     });
                                        //
                                        //     Provider.of<CustomersDetailsController>(context, listen: false)
                                        //         .getCustomerDetailData(customerId: selectedCustomer!.customerId)
                                        //         .then((details) {
                                        //       setState(() {
                                        //         dbmscustdetails != details;
                                        //
                                        //         // Populate controllers only if details is not null
                                        //         if (dbmscustdetails != null) {
                                        //           statusController.text = dbmscustdetails?.status ?? '';
                                        //           dayDiffController.text = dbmscustdetails?.dayDiff?.toString() ?? '';
                                        //           differenceController.text = dbmscustdetails?.customerBalance?.toString() ?? '';
                                        //           closingBalanceController.text = dbmscustdetails?.customerBalance?.toString() ?? '';
                                        //           cityController.text = dbmscustdetails?.city ?? '';
                                        //           freezerRentController.text = dbmscustdetails?.rent ?? '';
                                        //           lastInvoiceAmountController.text = dbmscustdetails?.lastInvoiceAmount?.toString() ?? '0';
                                        //           lastInvoiceDateController.text = dbmscustdetails?.lastInvoiceDate ?? '';
                                        //           lastReceivedAmountController.text = dbmscustdetails?.lastRecBal ?? '';
                                        //           lastReceivedDateController.text = dbmscustdetails?.lastRecDate ?? '';
                                        //           paymentTermsController.text = dbmscustdetails?.paymentTerm ?? '';
                                        //           creditLimitController.text = dbmscustdetails?.creditLimit?.toString() ?? '0';
                                        //           freezerInERPController.text = dbmscustdetails?.freezers?.toString() ?? '0';
                                        //         }
                                        //       });
                                        //     });
                                        //   }
                                        // },
                                        // onChanged: (selectedValue) {
                                        //   selectedCustomer = selectedValue!;
                                        //   statusController.text = "";
                                        //   cityController.text = "";
                                        //   freezerRentController.text = "";
                                        //   closingBalanceController.text = "";
                                        //   lastInvoiceDateController.text = "";
                                        //   lastInvoiceAmountController.text = "";
                                        //   lastReceivedAmountController.text = "";
                                        //   lastReceivedDateController.text = "";
                                        //   paymentTermsController.text = "";
                                        //   creditLimitController.text = "";
                                        //   differenceController.text = "";
                                        //   freezerInERPController.text = "";
                                        //   if (selectedCustomer != null) {
                                        //     setState(() {
                                        //       //Make the API call and update customerDetails
                                        //       Provider.of<CustomersDetailsController>(
                                        //           context,
                                        //           listen: false)
                                        //           .getDbmsCustomerDetailData(
                                        //           customerId: selectedCustomer!
                                        //               .customerId)
                                        //           .then((details) {
                                        //         setState(() {
                                        //           dbmscustdetails = details as CustomerDbmsDetails?;
                                        //           cityController.text = dbmscustdetails?.city ?? '';
                                        //           lastInvoiceDateController.text = dbmscustdetails?.lastInvoiceDate ?? '';
                                        //           lastReceivedDateController.text = dbmscustdetails?.lastRecDate ?? '';
                                        //           paymentTermsController.text = dbmscustdetails?.paymentTerm ?? '';
                                        //
                                        //           statusController.text =
                                        //               dbmscustdetails?.status ?? '';
                                        //           dayDiffController.text =
                                        //               dbmscustdetails?.dayDiff
                                        //                   .toString() ??
                                        //                   '';
                                        //           // int? diffBalance = customerDetails
                                        //           //     ?.customerBalance;
                                        //           // String difference = diffBalance !=
                                        //           //     null
                                        //           //     ? NumberFormat(
                                        //           //     '#,##0', 'en_US').format(
                                        //           //     diffBalance!.toDouble())
                                        //           //     : '';
                                        //           // differenceController.text =
                                        //           //     difference;
                                        //           differenceController.text =
                                        //               dbmscustdetails
                                        //                   ?.customerBalance
                                        //                   .toString() ??
                                        //                   '';
                                        //           // int? customerBalance = customerDetails
                                        //           //     ?.customerBalance;
                                        //           // String custBalance = customerBalance !=
                                        //           //     null
                                        //           //     ? NumberFormat(
                                        //           //     '#,##0', 'en_US').format(
                                        //           //     customerBalance!
                                        //           //         .toDouble())
                                        //           //     : '';
                                        //           // closingBalanceController
                                        //           //     .text = custBalance;
                                        //
                                        //           closingBalanceController.text =
                                        //               dbmscustdetails
                                        //                   ?.customerBalance
                                        //                   .toString() ??
                                        //                   '';
                                        //           cityController.text =
                                        //               dbmscustdetails?.city ?? '';
                                        //           creditLimitController.text = (dbmscustdetails?.creditLimit ?? 0).toString();
                                        //           freezerInERPController.text = (dbmscustdetails?.freezers ?? 0).toString();
                                        //           freezerRentController.text = (dbmscustdetails?.rent ?? 0).toString();
                                        //           lastInvoiceAmountController.text = (dbmscustdetails?.lastInvoiceAmount ?? 0).toString();
                                        //           lastReceivedAmountController.text = (dbmscustdetails?.lastRecBal ?? 0).toString();
                                        //           closingBalanceController.text = (dbmscustdetails?.customerBalance ?? 0).toString();
                                        //           differenceController.text = (dbmscustdetails?.customerBalance ?? 0).toString();
                                        //
                                        //           freezerRentController.text =
                                        //               dbmscustdetails?.rent ?? '';
                                        //           lastInvoiceAmountController
                                        //               .text = (dbmscustdetails
                                        //               ?.lastInvoiceAmount ??
                                        //               0)
                                        //               .toString();
                                        //
                                        //           // lastInvoiceAmountController.text =
                                        //           //     customerDetails
                                        //           //             ?.lastInvoiceAmount ??
                                        //           //         '';
                                        //           lastInvoiceDateController.text =
                                        //               dbmscustdetails
                                        //                   ?.lastInvoiceDate ??
                                        //                   '';
                                        //           lastReceivedAmountController
                                        //               .text =
                                        //               dbmscustdetails?.lastRecBal ??
                                        //                   '';
                                        //           lastReceivedDateController.text =
                                        //               dbmscustdetails
                                        //                   ?.lastRecDate ??
                                        //                   '';
                                        //           paymentTermsController.text =
                                        //               dbmscustdetails
                                        //                   ?.paymentTerm ??
                                        //                   '';
                                        //           // int? creditlimit = customerDetails
                                        //           //     ?.creditLimit;
                                        //           // String creditBalance = creditlimit !=
                                        //           //     null
                                        //           //     ? NumberFormat(
                                        //           //     '#,##0', 'en_US').format(
                                        //           //     creditlimit!.toDouble())
                                        //           //     : '';
                                        //           // creditLimitController.text =
                                        //           //     creditBalance;
                                        //           creditLimitController.text =
                                        //               dbmscustdetails?.creditLimit
                                        //                   .toString() ??
                                        //                   '0';
                                        //           freezerInERPController.text =
                                        //               dbmscustdetails?.freezers
                                        //                   .toString() ??
                                        //                   '0';
                                        //         });
                                        //       });
                                        //     });
                                        //   }
                                        // },
                                          onChanged: (selectedValue) {
                                            // Clear all controllers first
                                            selectedCustomer = selectedValue!;
                                            statusController.text = "";
                                            cityController.text = "";
                                            freezerRentController.text = "";
                                            closingBalanceController.text = "";
                                            lastInvoiceDateController.text = "";
                                            lastInvoiceAmountController.text = "";
                                            lastReceivedAmountController.text = "";
                                            lastReceivedDateController.text = "";
                                            paymentTermsController.text = "";
                                            creditLimitController.text = "";
                                            differenceController.text = "";
                                            freezerInERPController.text = "";
                                            dayDiffController.text = "";



                                            if (selectedCustomer != null) {
                                              setState(() {
                                                dbmscustdetails = null;
                                              });
                                              Provider.of<ArCustomersController>(context, listen: false)
                                                  .getSubCustomers(
                                                parentId: selectedCustomer!.customerId,
                                              );                                              Provider.of<CustomersDetailsController>(context, listen: false)
                                                  .getDbmsCustomerDetailData(customerId: selectedCustomer!.customerId)
                                                  .then((details) {
                                                if (!mounted) return;
                                                setState(() {
                                                  dbmscustdetails = details; // ✅ FIXED assignment

                                                  // Populate controllers safely
                                                  if (dbmscustdetails != null) {
                                                    statusController.text = dbmscustdetails?.status ?? '';
                                                    dayDiffController.text = dbmscustdetails?.dayDiff?.toString() ?? '';
                                                    differenceController.text = dbmscustdetails?.customerBalance?.toString() ?? '';
                                                    closingBalanceController.text = dbmscustdetails?.customerBalance?.toString() ?? '';
                                                    cityController.text = dbmscustdetails?.city ?? '';
                                                    freezerRentController.text = dbmscustdetails?.rent ?? '';
                                                    lastInvoiceAmountController.text = dbmscustdetails?.lastInvoiceAmount?.toString() ?? '0';
                                                    lastInvoiceDateController.text = dbmscustdetails?.lastInvoiceDate ?? '';
                                                    lastReceivedAmountController.text = dbmscustdetails?.lastRecBal?.toString() ?? '0';
                                                    lastReceivedDateController.text = dbmscustdetails?.lastRecDate ?? '';
                                                    paymentTermsController.text = dbmscustdetails?.paymentTerm ?? '';
                                                    creditLimitController.text = dbmscustdetails?.creditLimit?.toString() ?? '0';
                                                    freezerInERPController.text = dbmscustdetails?.freezers?.toString() ?? '0';
                                                  }
                                                });
                                              });
                                            }
                                          },


                                        // onChanged: (selectedValue) {
                                        //   selectedCustomer = selectedValue!;
                                        //   statusController.text = "";
                                        //   cityController.text = "";
                                        //   // clear all other controllers...
                                        //
                                        //   if (selectedCustomer != null) {
                                        //     setState(() {
                                        //       dbmscustdetails = null;
                                        //     });
                                        //
                                        //     final currentRequestId = ++_latestRequestId; // generate a new ID for this request
                                        //
                                        //     Provider.of<CustomersDetailsController>(context, listen: false)
                                        //         .getDbmsCustomerDetailData(customerId: selectedCustomer!.customerId)
                                        //         .then((details) {
                                        //       if (!mounted || currentRequestId != _latestRequestId) return;
                                        //
                                        //       setState(() {
                                        //         dbmscustdetails = details;
                                        //
                                        //         if (dbmscustdetails != null) {
                                        //           statusController.text = dbmscustdetails?.status ?? '';
                                        //           dayDiffController.text = dbmscustdetails?.dayDiff?.toString() ?? '';
                                        //           differenceController.text = dbmscustdetails?.customerBalance?.toString() ?? '';
                                        //           closingBalanceController.text = dbmscustdetails?.customerBalance?.toString() ?? '';
                                        //           cityController.text = dbmscustdetails?.city ?? '';
                                        //           freezerRentController.text = dbmscustdetails?.rent ?? '';
                                        //           lastInvoiceAmountController.text = dbmscustdetails?.lastInvoiceAmount?.toString() ?? '0';
                                        //           lastInvoiceDateController.text = dbmscustdetails?.lastInvoiceDate ?? '';
                                        //           lastReceivedAmountController.text = dbmscustdetails?.lastRecBal?.toString() ?? '0';
                                        //           lastReceivedDateController.text = dbmscustdetails?.lastRecDate ?? '';
                                        //           paymentTermsController.text = dbmscustdetails?.paymentTerm ?? '';
                                        //           creditLimitController.text = dbmscustdetails?.creditLimit?.toString() ?? '0';
                                        //           freezerInERPController.text = dbmscustdetails?.freezers?.toString() ?? '0';
                                        //         }
                                        //       });
                                        //     });
                                        //   }
                                        // },

                                        items: arCustomersController.custname1
                                            .map((customers) =>
                                            DropdownMenuItem<custname>(
                                              value: customers,
                                              child: Padding(
                                                padding:
                                                const EdgeInsets.symmetric(
                                                    vertical: 8.0),
                                                child: Text(
                                                  '${customers.customerId ?? ""} - ${customers.customerName ?? ""}',
                                                  maxLines: 2, // Allow up to 2 lines
                                                  overflow: TextOverflow.visible,
                                                ),
                                              ),
                                            ))
                                            .toList(),
                                        dropdownStyleData: const DropdownStyleData(
                                          maxHeight: 350,
                                        ),
                                        dropdownSearchData: DropdownSearchData(
                                          searchController: customerNameController,
                                          searchInnerWidgetHeight: 50,
                                          searchInnerWidget: Container(
                                            height: 60,
                                            padding: const EdgeInsets.only(
                                              top: 8,
                                              bottom: 4,
                                              right: 8,
                                              left: 8,
                                            ),
                                            child: TextFormField(
                                              expands: true,
                                              maxLines: null,
                                              controller: customerNameController,
                                              decoration: InputDecoration(
                                                prefixIcon:
                                                const Icon(Icons.search),
                                                isDense: true,
                                                contentPadding:
                                                const EdgeInsets.symmetric(
                                                  horizontal: 10,
                                                  vertical: 8,
                                                ),
                                                hintStyle:
                                                const TextStyle(fontSize: 12),
                                                border: OutlineInputBorder(
                                                  borderRadius:
                                                  BorderRadius.circular(1),
                                                ),
                                              ),
                                            ),
                                          ),
                                          searchMatchFn: (item, searchValues) {
                                            final concatenatedValues =
                                                '${item.value!.customerId} - ${item.value!.customerName}';

                                            return concatenatedValues
                                                .toLowerCase()
                                                .contains(
                                                searchValues.toLowerCase());
                                          },
                                        ),
                                        //This to clear the search value when you close the menu
                                        onMenuStateChange: (isOpen) {
                                          debugPrint('Menu State: $isOpen');
                                          if (!isOpen) {
                                            debugPrint('Closing menu');
                                            // customerNameController.clear();
                                          }
                                        },
                                      ),
                                    );
                                  }
                                }),
                              ),
                            ),
                            const SizedBox(height: 12),

                            SizedBox(
                              height: 60,
                              width: size.width * 0.9,
                              child: Container(
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Consumer<ArCustomersController>(
                                  builder: (context, controller, child) {
                                    if (controller.isLoading) {
                                      return const Center(
                                        child: SizedBox(
                                          height: 20,
                                          width: 20,
                                          child: CircularProgressIndicator(),
                                        ),
                                      );
                                    } else {
                                      return DropdownButtonHideUnderline(
                                        child: DropdownButton2<SubCustomerModel>(
                                          iconStyleData: const IconStyleData(
                                            iconSize: 30,
                                          ),
                                          isExpanded: true,
                                          value: selectedSubCustomer,
                                          hint: const Text(
                                            "Select Sub Customer",
                                            style: TextStyle(
                                              fontFamily: 'avenirMedium.ttf',
                                            ),
                                          ),
                                          onChanged: (selectedValue) {
                                            setState(() {
                                              selectedSubCustomer = selectedValue;
                                            });
                                          },
                                          items: controller.subCustomerList.map((subCustomer) {
                                            return DropdownMenuItem<SubCustomerModel>(
                                              value: subCustomer,
                                              child: Padding(
                                                padding:
                                                const EdgeInsets.symmetric(vertical: 8.0),
                                                child: Text(
                                                  '${subCustomer.subCustomerId ?? ""} - ${subCustomer.customerName ?? ""}',
                                                ),
                                              ),
                                            );
                                          }).toList(),

                                          dropdownStyleData: const DropdownStyleData(
                                            maxHeight: 350,
                                          ),

                                          dropdownSearchData: DropdownSearchData(
                                            searchController: subCustomerSearchController,
                                            searchInnerWidgetHeight: 50,
                                            searchInnerWidget: Container(
                                              height: 60,
                                              padding: const EdgeInsets.only(
                                                top: 8,
                                                bottom: 4,
                                                right: 8,
                                                left: 8,
                                              ),
                                              child: TextFormField(
                                                expands: true,
                                                maxLines: null,
                                                controller: subCustomerSearchController,
                                                decoration: InputDecoration(
                                                  prefixIcon: const Icon(Icons.search),
                                                  isDense: true,
                                                  contentPadding:
                                                  const EdgeInsets.symmetric(
                                                    horizontal: 10,
                                                    vertical: 8,
                                                  ),
                                                  hintText: 'Search Sub Customer',
                                                  hintStyle:
                                                  const TextStyle(fontSize: 12),
                                                  border: OutlineInputBorder(
                                                    borderRadius:
                                                    BorderRadius.circular(1),
                                                  ),
                                                ),
                                              ),
                                            ),

                                            searchMatchFn: (item, searchValue) {
                                              final values =
                                                  '${item.value!.subCustomerId} - ${item.value!.customerName}';

                                              return values
                                                  .toLowerCase()
                                                  .contains(searchValue.toLowerCase());
                                            },
                                          ),

                                          onMenuStateChange: (isOpen) {
                                            if (!isOpen) {
                                              // subCustomerSearchController.clear();
                                            }
                                          },
                                        ),
                                      );
                                    }
                                  },
                                ),
                              ),
                            ),
                            const SizedBox(height: 12),                            SizedBox(
                              width: size.width * 0.9,
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceAround,
                                children: [
                                  SizedBox(
                                    height: 55,
                                    width: size.width * 0.44,
                                    child: ReusableTextField(
                                      controllerField: statusController,
                                      readonly: true,
                                      label: "Status",
                                      radiusValue: 4.0,
                                    ),
                                  ),
                                  SizedBox(
                                    height: 55,
                                    width: size.width * 0.44,
                                    child: ReusableTextField(
                                        controllerField: auditDateController,
                                        readonly: true,
                                        label: "Audit Date",
                                        radiusValue: 4.0,
                                        hintText: auditDateController.text),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 10),
                            SizedBox(
                              height: 50,
                              width: size.width * 0.9,
                              child: ReusableDropDownField(
                                dropDownValue: customerStatusValue,
                                dropDownList: constValue.customerStatusList,
                                label: "Customer Status",
                                onChange: (value) {
                                  customerStatusValue = value!;
                                  setState(() {});
                                },
                              ),
                            ),
                            const SizedBox(height: 10),
                            SizedBox(
                              width: size.width * 0.9,
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceAround,
                                children: [
                                  SizedBox(
                                    height: 55,
                                    width: size.width * 0.44,
                                    child: ReusableTextField(
                                      controllerField: cityController,
                                      readonly: true,
                                      radiusValue: 4.0,
                                      label: "City",
                                    ),
                                  ),
                                  SizedBox(
                                    height: 55,
                                    width: size.width * 0.44,
                                    child: ReusableTextField(
                                      controllerField: freezerRentController,
                                      readonly: true,
                                      radiusValue: 4.0,
                                      label: "Freezer Rent",
                                    ),
                                  )
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      //Balance Information
                      Padding(
                        padding: const EdgeInsets.only(top: 0, left: 15, right: 15),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Balance Information
                            ResuableContainer(title: "Balance Information"),
                            const SizedBox(height: 15),
                            SizedBox(
                              height: 55,
                              width: size.width * 0.9,
                              child:
                              StatefulBuilder(builder: (context, builderState) {
                                return ReusableTextField(
                                  label: "Closing Balance",
                                  controllerField: closingBalanceController,
                                  readonly: true,
                                  radiusValue: 4.0,
                                );
                              }),
                            ),
                            const SizedBox(height: 10),
                            SizedBox(
                              height: 55,
                              width: size.width * 0.9,
                              child: ReusableTextField(
                                controllerField: lastInvoiceAmountController,
                                readonly: true,
                                radiusValue: 4.0,
                                label: "Last Invoice Amount",
                              ),
                            ),
                            const SizedBox(height: 10),
                            SizedBox(
                              height: 55,
                              width: size.width * 0.9,
                              child: ReusableTextField(
                                controllerField: lastInvoiceDateController,
                                readonly: true,
                                radiusValue: 4.0,
                                label: "Last Invoice Date",
                              ),
                            ),
                            const SizedBox(height: 10),
                            SizedBox(
                              height: 55,
                              width: size.width * 0.9,
                              child: ReusableTextField(
                                controllerField: lastReceivedAmountController,
                                readonly: true,
                                radiusValue: 4.0,
                                label: "Last Received Amount",
                              ),
                            ),
                            const SizedBox(height: 10),
                            SizedBox(
                              height: 55,
                              width: size.width * 0.9,
                              child: ReusableTextField(
                                controllerField: lastReceivedDateController,
                                readonly: true,
                                radiusValue: 4.0,
                                label: "Last Received Date",
                              ),
                            ),
                            const SizedBox(height: 10),
                            SizedBox(
                              width: size.width * 0.9,
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceAround,
                                children: [
                                  SizedBox(
                                    height: 55,
                                    width: size.width * 0.44,
                                    child: ReusableTextField(
                                      controllerField: paymentTermsController,
                                      readonly: true,
                                      radiusValue: 4.0,
                                      label: "Payment Terms",
                                    ),
                                  ),
                                  SizedBox(
                                    height: 55,
                                    width: size.width * 0.44,
                                    child: ReusableTextField(
                                      controllerField: creditLimitController,
                                      readonly: true,
                                      radiusValue: 4.0,
                                      label: "Credit Limit",
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      //Payments Information
                      Padding(
                        padding: const EdgeInsets.all(15.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Payments Information
                            ResuableContainer(title: "Payments Information"),
                            const SizedBox(height: 15),
                            SizedBox(
                              width: size.width * 0.9,
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceAround,
                                children: [
                                  SizedBox(
                                    height: 55,
                                    width: size.width * 0.44,
                                    child: ReusableTextField(
                                      readonly: false,
                                      controllerField: confirmedBalanceController,
                                      maxvalue: 1,
                                      radiusValue: 6.0,
                                      keybord: TextInputType.number,
                                      label: "Confirmed Balance",
                                      inputFormatters: [
                                        FilteringTextInputFormatter.allow(
                                            RegExp(r'^\d+\.?\d{0,2}')),
                                      ],
                                      onChanged: (value) {
                                        differenceController.text =
                                            calculateDifferenceAmount().toString();
                                        setState(() {});
                                      },
                                    ),
                                  ),
                                  SizedBox(
                                    height: 55,
                                    width: size.width * 0.44,
                                    child: ReusableTextField(
                                      controllerField: differenceController,
                                      readonly: true,
                                      maxvalue: 1,
                                      radiusValue: 4.0,
                                      //label: "Difference",
                                      label: "Reconcile",
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            // const SizedBox(height: 10),
                            // SizedBox(
                            //   width: size.width * 0.9,
                            //   child: Row(
                            //     mainAxisAlignment: MainAxisAlignment.spaceAround,
                            //     children: [
                            //       SizedBox(
                            //         height: 55,
                            //         width: size.width * 0.44,
                            //         child: ReusableTextField(
                            //           controllerField: alltotalamountController,
                            //           readonly: true,
                            //           radiusValue: 6.0,
                            //           keybord: TextInputType.number,
                            //           maxvalue: 1,
                            //           //label: "Damaged Stock Amount",
                            //           label: "D/R Stock Amount",
                            //         ),
                            //       ),
                            //       SizedBox(
                            //         height: 55,
                            //         width: size.width * 0.44,
                            //         child: ReusableTextField(
                            //           controllerField: differenceController,
                            //           readonly: true,
                            //           maxvalue: 1,
                            //           radiusValue: 4.0,
                            //           //label: "Difference",
                            //           label: "Reconcile",
                            //         ),
                            //       ),
                            //     ],
                            //   ),
                            // ),
                            const SizedBox(height: 15),
                            SizedBox(
                                width: size.width * 0.9,
                                child: Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                                    children: [
                                      SizedBox(
                                        height: 55,
                                        width: size.width * 0.89,
                                        child: ReusableTextField(
                                          readonly: false,
                                          controllerField: centrializedBalanceController,
                                          maxvalue: 1,
                                          radiusValue: 6.0,
                                          keybord: TextInputType.number,
                                          label: "Centralized Balance",
                                          inputFormatters: [
                                            FilteringTextInputFormatter.allow(
                                                RegExp(r'^\d+\.?\d{0,2}')),
                                          ],
                                          onChanged: (value) {
                                            differenceController.text =
                                                calculateDifferenceAmount().toString();
                                            setState(() {});
                                          },
                                        ),
                                      ),
                                    ])),
                            const SizedBox(height: 20),
                            // Tax
                            // Column(
                            //   children: [
                            //     Row(
                            //       mainAxisAlignment: MainAxisAlignment.start,
                            //       children: [
                            //         Container(
                            //           width: 100,
                            //           height: 35,
                            //           alignment: Alignment.center,
                            //           decoration: BoxDecoration(
                            //             color: ConstColors.yellowColor,
                            //             border: Border.all(
                            //                 width: 3, color: ConstColors.white),
                            //             borderRadius: const BorderRadius.all(
                            //                 Radius.circular(8)),
                            //           ),
                            //           child: const Text(
                            //             "TAX",
                            //             style: TextStyle(
                            //               fontSize: 14,
                            //               color: ConstColors.black,
                            //               fontFamily: 'avenirMedium.ttf',
                            //               fontWeight: FontWeight.w600,
                            //             ),
                            //           ),
                            //         ),
                            //         const SizedBox(width: 160),
                            //         Container(
                            //           height: 25,
                            //           width: 25,
                            //           decoration: BoxDecoration(
                            //             color: ConstColors.yellowColor,
                            //             borderRadius: BorderRadius.circular(5),
                            //           ),
                            //           child: IconButton(
                            //             onPressed: () {
                            //               if (taxFields.length < 10) {
                            //                 taxFields.add(TaxItems());
                            //                 setState(() {});
                            //               }
                            //             },
                            //             icon: Image.asset(
                            //               "assets/images/add_button.png",
                            //               color: ConstColors.white,
                            //             ),
                            //           ),
                            //         ),
                            //         const SizedBox(width: 15),
                            //         if (taxFields.isNotEmpty)
                            //           Container(
                            //             height: 25,
                            //             width: 25,
                            //             decoration: BoxDecoration(
                            //               borderRadius: BorderRadius.circular(5),
                            //               color: ConstColors.yellowColor,
                            //             ),
                            //             child: IconButton(
                            //               onPressed: () {
                            //                 taxFields.removeLast();
                            //                 setState(() {});
                            //               },
                            //               icon: Image.asset(
                            //                 "assets/images/mainus_icon.png",
                            //                 color: ConstColors.white,
                            //               ),
                            //             ),
                            //           ),
                            //       ],
                            //     ),
                            //     const SizedBox(height: 20),
                            //     Column(
                            //       children: List.generate(
                            //         taxFields.length,
                            //             (index) => Column(
                            //           children: [
                            //             buildTaxRow(index),
                            //             if (index != taxFields.length - 1)
                            //               const Divider(
                            //                 color: Colors.grey,
                            //                 endIndent: 8,
                            //                 indent: 8,
                            //                 thickness: 2,
                            //                 height: 30,
                            //               ),
                            //           ],
                            //         ),
                            //       ),
                            //     ),
                            //   ],
                            // ),
                            //
                            // const SizedBox(height: 20),
                            // // SRA #1
                            // Column(
                            //   children: [
                            //     Row(
                            //       mainAxisAlignment: MainAxisAlignment.start,
                            //       children: [
                            //         Container(
                            //           width: 100,
                            //           height: 35,
                            //           alignment: Alignment.center,
                            //           decoration: BoxDecoration(
                            //             color: ConstColors.yellowColor,
                            //             border: Border.all(
                            //                 width: 3, color: ConstColors.white),
                            //             borderRadius: const BorderRadius.all(
                            //                 Radius.circular(8)),
                            //           ),
                            //           child: const Text(
                            //             "SRA",
                            //             style: TextStyle(
                            //               fontSize: 14,
                            //               color: ConstColors.black,
                            //               fontFamily: 'avenirMedium.ttf',
                            //               fontWeight: FontWeight.w600,
                            //             ),
                            //           ),
                            //         ),
                            //         const SizedBox(width: 160),
                            //         Container(
                            //           height: 25,
                            //           width: 25,
                            //           decoration: BoxDecoration(
                            //             color: ConstColors.yellowColor,
                            //             borderRadius: BorderRadius.circular(5),
                            //           ),
                            //           child: IconButton(
                            //             onPressed: () {
                            //               if (sraList.length < 10) {
                            //                 sraList.add(SraItem());
                            //                 setState(() {});
                            //               }
                            //             },
                            //             icon: Image.asset(
                            //               "assets/images/add_button.png",
                            //               color: ConstColors.white,
                            //             ),
                            //           ),
                            //         ),
                            //         const SizedBox(width: 15),
                            //         if (sraList.isNotEmpty)
                            //           Container(
                            //             height: 25,
                            //             width: 25,
                            //             decoration: BoxDecoration(
                            //               borderRadius: BorderRadius.circular(5),
                            //               color: ConstColors.yellowColor,
                            //             ),
                            //             child: IconButton(
                            //               onPressed: () {
                            //                 sraList.removeLast();
                            //                 setState(() {}); // UI update karega
                            //               },
                            //               icon: Image.asset(
                            //                 "assets/images/mainus_icon.png",
                            //                 color: ConstColors.white,
                            //               ),
                            //             ),
                            //           ),
                            //       ],
                            //     ),
                            //     const SizedBox(height: 20),
                            //     // Show SR Date and SR No only once (first time when initialized)
                            //     if (sraList.isNotEmpty) ...[
                            //       Padding(
                            //         padding: const EdgeInsets.symmetric(horizontal: 8.0),
                            //         child: Column(
                            //           children: [
                            //             SizedBox(
                            //               // height: 55,
                            //               // width: MediaQuery.of(context).size.width * 0.9,
                            //               child: ReusableTextField(
                            //                 readonly: true,
                            //                 label: "Date",
                            //                 radiusValue: 4.0,
                            //                 controllerField: sraList[0]!.sraDateController,
                            //                 sufixicon: IconButton(
                            //                   onPressed: () async {
                            //                     sraList[0]?.sraDateController.text = await selectDate(
                            //                         sraList[0]!.sraDateController.text);
                            //                   },
                            //                   icon: const Icon(Icons.date_range),
                            //                 ),
                            //               ),
                            //             ),
                            //             const SizedBox(height: 10),
                            //             ReusableTextField(
                            //               controllerField: sraList[0]!.sraNoController,
                            //               label: "SRA Number",
                            //               radiusValue: 4.0,readonly: false,
                            //             ),
                            //           ],
                            //         ),
                            //       ),
                            //       const SizedBox(height: 20),
                            //     ],
                            //     Column(
                            //       children: List.generate(
                            //         sraList.length,
                            //             (index) => Column(
                            //           children: [
                            //             buildSraRow(index),
                            //             if (index !=
                            //                 sraList.length -
                            //                     1) // Last item ke baad line na ho
                            //               const Divider(
                            //                 color: Colors.grey, // Line ka color
                            //                 endIndent: 8,
                            //                 indent: 8,
                            //                 thickness: 2,
                            //                 height:
                            //                 30, // Line aur items ke darmiyan space
                            //               ),
                            //           ],
                            //         ),
                            //       ),
                            //     ),
                            //     const SizedBox(height: 20),
                            //
                            //     // Sra Total Amount field at the end
                            //     if (sraList.isNotEmpty)
                            //       SizedBox(
                            //         height: 55,
                            //         width: size.width * 0.9,
                            //         child: ReusableTextField(
                            //           controllerField: alltotalamountController,
                            //           readonly: true,
                            //           radiusValue: 4.0,
                            //           label: "Total Amount",
                            //         ),
                            //       ),
                            //     SizedBox(height: 20),
                            //   ],
                            // ),
                            //
                            // // const SizedBox(height: 20),
                            // // SRA # 2
                            // Column(
                            //   children: [
                            //     Row(
                            //       mainAxisAlignment: MainAxisAlignment.start,
                            //       children: [
                            //         Container(
                            //           width: 100,
                            //           height: 35,
                            //           alignment: Alignment.center,
                            //           decoration: BoxDecoration(
                            //             color: ConstColors.yellowColor,
                            //             border: Border.all(
                            //                 width: 3, color: ConstColors.white),
                            //             borderRadius: const BorderRadius.all(
                            //                 Radius.circular(8)),
                            //           ),
                            //           child: const Text(
                            //             "SRA# 1",
                            //             style: TextStyle(
                            //               fontSize: 14,
                            //               color: ConstColors.black,
                            //               fontFamily: 'avenirMedium.ttf',
                            //               fontWeight: FontWeight.w600,
                            //             ),
                            //           ),
                            //         ),
                            //         const SizedBox(width: 160),
                            //         Container(
                            //           height: 25,
                            //           width: 25,
                            //           decoration: BoxDecoration(
                            //             color: ConstColors.yellowColor,
                            //             borderRadius: BorderRadius.circular(5),
                            //           ),
                            //           child: IconButton(
                            //             onPressed: () {
                            //               if (SraItem2LIST.length < 10) {
                            //                 SraItem2LIST.add(SraItem2());
                            //                 setState(() {});
                            //               }
                            //             },
                            //             icon: Image.asset(
                            //               "assets/images/add_button.png",
                            //               color: ConstColors.white,
                            //             ),
                            //           ),
                            //         ),
                            //         const SizedBox(width: 15),
                            //         if (SraItem2LIST.isNotEmpty)
                            //           Container(
                            //             height: 25,
                            //             width: 25,
                            //             decoration: BoxDecoration(
                            //               borderRadius: BorderRadius.circular(5),
                            //               color: ConstColors.yellowColor,
                            //             ),
                            //             child: IconButton(
                            //               onPressed: () {
                            //                 SraItem2LIST.removeLast();
                            //                 setState(() {}); // UI update karega
                            //               },
                            //               icon: Image.asset(
                            //                 "assets/images/mainus_icon.png",
                            //                 color: ConstColors.white,
                            //               ),
                            //             ),
                            //           ),
                            //
                            //       ],
                            //     ),
                            //     const SizedBox(height: 20),
                            //     // Show SR Date and SR No only once (first time when initialized)
                            //     if (SraItem2LIST.isNotEmpty) ...[
                            //       Padding(
                            //         padding: const EdgeInsets.symmetric(horizontal: 8.0),
                            //         child: Column(
                            //           children: [
                            //             SizedBox(
                            //               // height: 55,
                            //               // width: MediaQuery.of(context).size.width * 0.44,
                            //               child: ReusableTextField(
                            //                 readonly: true,
                            //                 label: "Date",
                            //                 radiusValue: 4,
                            //                 controllerField: SraItem2LIST[0]!.sraDateController,
                            //                 sufixicon: IconButton(
                            //                   onPressed: () async {
                            //                     SraItem2LIST[0]?.sraDateController.text = await selectDate(
                            //                         SraItem2LIST[0]!.sraDateController.text);
                            //                   },
                            //                   icon: const Icon(Icons.date_range),
                            //                 ),
                            //               ),
                            //             ),
                            //             const SizedBox(height: 10),
                            //             ReusableTextField(
                            //               controllerField: SraItem2LIST[0]!.sraNoController,
                            //               label: "SRA Number",
                            //               radiusValue: 4.0,readonly: false,
                            //             ),
                            //           ],
                            //         ),
                            //       ),
                            //       // const SizedBox(height: 20),
                            //     ],
                            //     Column(
                            //       children: List.generate(
                            //         SraItem2LIST.length,
                            //             (index) => Column(
                            //           children: [
                            //             buildSraRow1(index),
                            //             if (index !=
                            //                 SraItem2LIST.length -
                            //                     1) // Last item ke baad line na ho
                            //               const Divider(
                            //                 color: Colors.grey, // Line ka color
                            //                 endIndent: 8,
                            //                 indent: 8,
                            //                 thickness: 2,
                            //                 height:
                            //                 30, // Line aur items ke darmiyan space
                            //               ),
                            //           ],
                            //         ),
                            //       ),
                            //     ),
                            //     const SizedBox(height: 20),
                            //
                            //     // Sra#2 Total Amount field at the end
                            //     if (SraItem2LIST.isNotEmpty)
                            //       SizedBox(
                            //         height: 55,
                            //         width: size.width * 0.9,
                            //         child: ReusableTextField(
                            //           controllerField: sra2alltotalamountController,
                            //           readonly: true,
                            //           radiusValue: 4.0,
                            //           label: "Total Amount",
                            //         ),
                            //       ),
                            //     SizedBox(height: 20),
                            //   ],
                            // ),
                            //
                            // const SizedBox(height: 20),
                            //
                            // Container(
                            //     width: 100,
                            //     height: 35,
                            //     alignment: Alignment.center,
                            //     decoration: BoxDecoration(
                            //         color: ConstColors.yellowColor,
                            //         border: Border.all(
                            //             width: 3, color: ConstColors.white),
                            //         borderRadius:
                            //         const BorderRadius.all(Radius.circular(8))),
                            //     child: const Text("MR",
                            //         style: TextStyle(
                            //             fontSize: 14,
                            //             color: ConstColors.black,
                            //             fontFamily: 'avenirMedium.ttf',
                            //             fontWeight: FontWeight.w600))),
                            // const SizedBox(height: 5),
                            // Row(
                            //   mainAxisAlignment: MainAxisAlignment.center,
                            //   children: [
                            //     SizedBox(
                            //       width: size.width * 0.44,
                            //       child: Transform.scale(
                            //         scale: 1.3,
                            //         child: RadioListTile(
                            //           title: const Text(
                            //             "CASH",
                            //             style: TextStyle(
                            //                 color: Colors.white,
                            //                 fontFamily: 'avenirMedium.ttf',
                            //                 fontSize: 14),
                            //           ),
                            //           activeColor: ConstColors.white,
                            //           value: MrEnum.cash,
                            //           groupValue: _mrType,
                            //           onChanged: (val) {
                            //             _mrType = val!;
                            //             isMrCashSelected = true;
                            //             isMrChequeSelected = false;
                            //             setState(() {});
                            //           },
                            //         ),
                            //       ),
                            //     ),
                            //     SizedBox(
                            //       width: size.width * 0.44,
                            //       child: Transform.scale(
                            //         scale: 1.3,
                            //         child: RadioListTile(
                            //             title: const Text(
                            //               "CHEQUE",
                            //               style: TextStyle(
                            //                   color: Colors.white,
                            //                   fontFamily: 'avenirMedium.ttf',
                            //                   fontSize: 14),
                            //             ),
                            //             activeColor: ConstColors.white,
                            //             value: MrEnum.cheque,
                            //             groupValue: _mrType,
                            //             onChanged: (val) {
                            //               _mrType = val!;
                            //               isMrChequeSelected = true;
                            //               isMrCashSelected = false;
                            //               setState(() {});
                            //             }),
                            //       ),
                            //     ),
                            //   ],
                            // ),
                            // Visibility(
                            //   visible: isMrCashSelected,
                            //   child: Column(
                            //     children: [
                            //       Row(
                            //         mainAxisAlignment: MainAxisAlignment.start,
                            //         children: [
                            //           Container(
                            //               width: 100,
                            //               height: 35,
                            //               alignment: Alignment.center,
                            //               decoration: BoxDecoration(
                            //                   border: Border.all(
                            //                       color: ConstColors.white,
                            //                       width: 3),
                            //                   color: ConstColors.yellowColor,
                            //                   borderRadius: const BorderRadius.all(
                            //                       Radius.circular(8))),
                            //               child: const Text("CASH",
                            //                   style: TextStyle(
                            //                       fontSize: 14,
                            //                       color: ConstColors.black,
                            //                       fontFamily: 'avenirMedium.ttf',
                            //                       fontWeight: FontWeight.w600))),
                            //           const SizedBox(width: 160),
                            //           Container(
                            //             height: 25,
                            //             width: 25,
                            //             decoration: BoxDecoration(
                            //               color: ConstColors.yellowColor,
                            //               borderRadius: BorderRadius.circular(5),
                            //             ),
                            //             child: IconButton(
                            //               onPressed: () {
                            //                 if (cashList.length < 12) {
                            //                   cashList.add(CashItem());
                            //                   setState(() {});
                            //                 }
                            //               },
                            //               icon: Image.asset(
                            //                 "assets/images/add_button.png",
                            //                 color: ConstColors.white,
                            //               ),
                            //             ),
                            //           ),
                            //           const SizedBox(width: 15),
                            //           if (cashList.isNotEmpty)
                            //             Container(
                            //               height: 25,
                            //               width: 25,
                            //               decoration: BoxDecoration(
                            //                 borderRadius: BorderRadius.circular(5),
                            //                 color: ConstColors.yellowColor,
                            //               ),
                            //               child: IconButton(
                            //                 onPressed: () {
                            //                   cashList.removeLast();
                            //                   setState(() {});
                            //                 },
                            //                 icon: Image.asset(
                            //                   "assets/images/mainus_icon.png",
                            //                   color: ConstColors.white,
                            //                 ),
                            //               ),
                            //             ),
                            //         ],
                            //       ),
                            //       const SizedBox(height: 20),
                            //       ...List.generate(cashList.length, (index) {
                            //         return buildCashRow(index);
                            //       }),
                            //     ],
                            //   ),
                            // ),
                            // Visibility(
                            //   visible: isMrChequeSelected,
                            //   child: Column(
                            //     children: [
                            //       Row(
                            //         mainAxisAlignment: MainAxisAlignment.start,
                            //         children: [
                            //           Container(
                            //               width: 100,
                            //               height: 35,
                            //               alignment: Alignment.center,
                            //               decoration: BoxDecoration(
                            //                   border: Border.all(
                            //                       color: ConstColors.white,
                            //                       width: 3),
                            //                   color: ConstColors.yellowColor,
                            //                   borderRadius: const BorderRadius.all(
                            //                       Radius.circular(8))),
                            //               child: const Text("CHEQUE",
                            //                   style: TextStyle(
                            //                       fontSize: 14,
                            //                       color: ConstColors.black,
                            //                       fontFamily: 'avenirMedium.ttf',
                            //                       fontWeight: FontWeight.w600))),
                            //           const SizedBox(width: 160),
                            //           Container(
                            //             height: 25,
                            //             width: 25,
                            //             decoration: BoxDecoration(
                            //               color: ConstColors.yellowColor,
                            //               borderRadius: BorderRadius.circular(5),
                            //             ),
                            //             child: IconButton(
                            //               onPressed: () {
                            //                 if (chequeList.length < 12) {
                            //                   chequeList.add(ChequeItem());
                            //                   setState(() {});
                            //                 }
                            //               },
                            //               icon: Image.asset(
                            //                 "assets/images/add_button.png",
                            //                 color: ConstColors.white,
                            //               ),
                            //             ),
                            //           ),
                            //           const SizedBox(width: 15),
                            //           if (chequeList.isNotEmpty)
                            //             Container(
                            //               height: 25,
                            //               width: 25,
                            //               decoration: BoxDecoration(
                            //                 borderRadius: BorderRadius.circular(5),
                            //                 color: ConstColors.yellowColor,
                            //               ),
                            //               child: IconButton(
                            //                 onPressed: () {
                            //                   chequeList.removeLast();
                            //                   setState(() {});
                            //                 },
                            //                 icon: Image.asset(
                            //                   "assets/images/mainus_icon.png",
                            //                   color: ConstColors.white,
                            //                 ),
                            //               ),
                            //             ),
                            //         ],
                            //       ),
                            //       const SizedBox(height: 20),
                            //       ...List.generate(chequeList.length, (index) {
                            //         return buildChequeRow(index);
                            //       }),
                            //     ],
                            //   ),
                            // ),
                          ],
                        ),
                      ),

                      if (!shouldHideSizedBox())
                        Padding(
                          padding:
                          const EdgeInsets.only(top: 0, left: 15, right: 15),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              ResuableContainer1(title: "Freezer Information", showScanIcon: true,),
                              const SizedBox(height: 15),

                              SizedBox(
                                height: 55,
                                width: size.width * 0.9,
                                child: ReusableTextField(
                                  controllerField: freezerInERPController,
                                  label: "Freezer In ERP",
                                  readonly: true,
                                  radiusValue: 4.0,
                                ),
                              ),

                              const SizedBox(height: 10),
                              SizedBox(
                                height: 55,
                                width: size.width * 0.9,
                                child: ReusableDropDownField(
                                  dropDownValue: freezerQtyValue,
                                  dropDownList: constValue.freezerQty,
                                  label: "Physical Freezer Qty",
                                  onChange: (newvalue) {
                                    setState(() { // Wrap state updates in setState
                                      freezerQtyValue = newvalue!;
                                      // No need for int.tryParse here if you're comparing strings
                                      // int qty = int.tryParse(freezerQtyValue ?? "0") ?? 0;

                                      _updateContainerVisibility(); // Call the consolidated visibility logic
                                    });
                                    // ignore: avoid_print
                                    print('drp value (freezerQtyValue): $freezerQtyValue');
                                  },
                                ),
                              ),
                              const SizedBox(height: 10),
                              SizedBox(
                                height: 55,
                                width: size.width * 0.9,
                                child: ReusableDropDownField(
                                  dropDownValue: customerOwnedFreezerValue,
                                  dropDownList: constValue.customerOwnedFreezer,
                                  label: "Customer Owned Freezer",
                                  onChange: (newvalue) {
                                    setState(() { // Wrap state updates in setState
                                      customerOwnedFreezerValue = newvalue!;
                                      _updateContainerVisibility(); // Call the consolidated visibility logic
                                    });
                                    // ignore: avoid_print
                                    print('drp value (customerOwnedFreezerValue): $customerOwnedFreezerValue');
                                  },
                                ),
                              ),
                              // SizedBox(
                              //   height: 55,
                              //   width: size.width * 0.9,
                              //   child: ReusableDropDownField(
                              //     dropDownValue: freezerQtyValue,
                              //     dropDownList: constValue.freezerQty,
                              //     label: "Physical Freezer Qty",
                              //     onChange: (newvalue) {
                              //       freezerQtyValue = newvalue!;
                              //       int qty = int.tryParse(freezerQtyValue ?? "0") ?? 0;
                              //       if (customerOwnedFreezerValue == "NO" &&
                              //           customerOwnedFreezerValue == "" &&
                              //           freezerQtyValue == '0' ||
                              //           freezerQtyValue == "" ||
                              //           freezerQtyValue == null) {
                              //         showFirstContainer = false;
                              //         showSecondContainer = false;
                              //       } else if (customerOwnedFreezerValue == "YES" &&
                              //           freezerQtyValue != '0') {
                              //         showFirstContainer = false;
                              //         showSecondContainer = false;
                              //       } else if (freezerQtyValue != "0") {
                              //         showFirstContainer = true;
                              //         showSecondContainer = true;
                              //       } else if (customerOwnedFreezerValue == "YES" &&
                              //           freezerQtyValue == '0') {
                              //         showFirstContainer = false;
                              //         showSecondContainer = true;
                              //       }
                              //       // else if (customerOwnedFreezerValue == "" &&
                              //       //     freezerQtyValue != '0') {
                              //       //   showFirstContainer = true;
                              //       //   showSecondContainer = true;
                              //       // }
                              //       else if (freezerQtyValue == "7") {
                              //       setState(() {
                              //         showFirstContainer = true;
                              //         showSecondContainer = true;
                              //       });
                              //       }
                              //
                              //       else {
                              //         showFirstContainer = false;
                              //         showSecondContainer = false;
                              //       }
                              //       // ignore: avoid_print
                              //       print('drp value: $freezerQtyValue');
                              //       setState(() {});
                              //     },
                              //   ),
                              // ),
                              // const SizedBox(height: 10),
                              // SizedBox(
                              //   height: 55,
                              //   width: size.width * 0.9,
                              //   child: ReusableDropDownField(
                              //     dropDownValue: customerOwnedFreezerValue,
                              //     dropDownList: constValue.customerOwnedFreezer,
                              //     label: "Customer Owned Freezer",
                              //     onChange: (newvalue) {
                              //       customerOwnedFreezerValue = newvalue!;
                              //       if (customerOwnedFreezerValue == "NO" &&
                              //           customerOwnedFreezerValue == "" &&
                              //           freezerQtyValue == '0' ||
                              //           freezerQtyValue == "" ||
                              //           freezerQtyValue == null) {
                              //         showFirstContainer = false;
                              //         showSecondContainer = false;
                              //       } else if (customerOwnedFreezerValue == "YES" &&
                              //           freezerQtyValue != '0') {
                              //         showFirstContainer = true;
                              //         showSecondContainer = true;
                              //       } else if (freezerQtyValue != '0') {
                              //         showFirstContainer = true;
                              //         showSecondContainer = true;
                              //       } else if (customerOwnedFreezerValue == "YES" &&
                              //           freezerQtyValue == '0') {
                              //         showFirstContainer = false;
                              //         showSecondContainer = true;
                              //       } else if (customerOwnedFreezerValue == "" &&
                              //           customerOwnedFreezerValue == "NO" &&
                              //           customerOwnedFreezerValue == "YES") {
                              //         showFirstContainer = false;
                              //         showSecondContainer = false;
                              //       } else {
                              //         showFirstContainer = false;
                              //         showSecondContainer = false;
                              //       }
                              //       // ignore: avoid_print
                              //       print('drp value: $customerOwnedFreezerValue');
                              //       setState(() {});
                              //     },
                              //   ),
                              // ),
                              const SizedBox(height: 10),
                              // if (showAllFreezers != false)
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  if (showFirstContainer != false)
                                    Column(children: [
                                      SizedBox(
                                        width: size.width * 0.9,
                                        child: Row(
                                            mainAxisAlignment:
                                            MainAxisAlignment.spaceAround,
                                            children: [
                                              SizedBox(
                                                height: 55,
                                                width: size.width * 0.44,
                                                child: ReusableDropDownField(
                                                  dropDownValue:
                                                  freezerLocationValue,
                                                  dropDownList:
                                                  constValue.freezerLocation,
                                                  label: "Freezer Location",
                                                  onChange: (newvalue) {
                                                    freezerLocationValue =
                                                    newvalue!;
                                                    // ignore: avoid_print
                                                    print(
                                                        'drp value: $freezerLocationValue');
                                                    setState(() {});
                                                  },
                                                ),
                                              ),
                                              const SizedBox(height: 10),
                                              SizedBox(
                                                height: 55,
                                                width: size.width * 0.44,
                                                child: ReusableDropDownField(
                                                  dropDownValue:
                                                  freezerPresentValue,
                                                  dropDownList:
                                                  constValue.freezerPresent,
                                                  label: "Freezer Present",
                                                  onChange: (newvalue) {
                                                    freezerPresentValue = newvalue!;
                                                    // ignore: avoid_print
                                                    print(
                                                        'drp value: $freezerPresentValue');
                                                    setState(() {});
                                                  },
                                                ),
                                              ),
                                              // SizedBox(
                                              //   height: 55,
                                              //   width: size.width * 0.44,
                                              //   child: ReusableDropDownField(
                                              //     dropDownValue:
                                              //         priceListUpdatedValue,
                                              //     dropDownList:
                                              //         constValue.priceListUpdated,
                                              //     label: "Price List Updated",
                                              //     onChange: (newvalue) {
                                              //       priceListUpdatedValue =
                                              //           newvalue!;
                                              //       setState(() {});
                                              //     },
                                              //   ),
                                              // ),
                                            ]),
                                      ),
                                      const SizedBox(height: 10),
                                      SizedBox(
                                        width: size.width * 0.9,
                                        child: Row(
                                            mainAxisAlignment:
                                            MainAxisAlignment.spaceAround,
                                            children: [
                                              SizedBox(
                                                height: 55,
                                                width: size.width * 0.44,
                                                child: ReusableDropDownField(
                                                  dropDownValue: fBadConditionValue,
                                                  dropDownList:
                                                  constValue.fBadCondition,
                                                  label: "Bad Condition No.",
                                                  onChange: (newvalue) {
                                                    checkCriticalCondition();
                                                    fBadConditionValue = newvalue!;
                                                    // ignore: avoid_print
                                                    print(
                                                        'drp value: $fBadConditionValue');
                                                    setState(() {});
                                                  },
                                                ),
                                              ),
                                              const SizedBox(height: 10),
                                              SizedBox(
                                                height: 55,
                                                width: size.width * 0.44,
                                                child: ReusableDropDownField(
                                                  dropDownValue:
                                                  fGoodConditionValue,
                                                  dropDownList:
                                                  constValue.fBadCondition,
                                                  label: "Good Condition No.",
                                                  onChange: (newvalue) {
                                                    fGoodConditionValue = newvalue!;
                                                    // ignore: avoid_print
                                                    print(
                                                        'drp value: $fGoodConditionValue');
                                                    setState(() {});
                                                  },
                                                ),
                                              ),
                                            ]),
                                      ),
                                    ]),
                                  const SizedBox(height: 10),
                                  if (showSecondContainer != false)
                                    Column(
                                      children: [
                                        SizedBox(
                                          width: size.width * 0.9,
                                          child: Row(
                                            mainAxisAlignment:
                                            MainAxisAlignment.spaceAround,
                                            children: [
                                              SizedBox(
                                                height: 55,
                                                width: size.width * 0.44,
                                                child: ReusableDropDownField(
                                                  dropDownValue:
                                                  priceListUpdatedValue,
                                                  dropDownList:
                                                  constValue.priceListUpdated,
                                                  label: "Price List Updated",
                                                  onChange: (newvalue) {
                                                    checkCriticalCondition();
                                                    priceListUpdatedValue =
                                                    newvalue!;
                                                    setState(() {});
                                                  },
                                                ),
                                              ),
                                              // SizedBox(
                                              //   height: 55,
                                              //   width: size.width * 0.44,
                                              //   child: ReusableDropDownField(
                                              //     dropDownValue:
                                              //         freezerPresentValue,
                                              //     dropDownList:
                                              //         constValue.freezerPresent,
                                              //     label: "Freezer Present",
                                              //     onChange: (newvalue) {
                                              //       freezerPresentValue = newvalue!;
                                              //       // ignore: avoid_print
                                              //       print(
                                              //           'drp value: $freezerPresentValue');
                                              //       setState(() {});
                                              //     },
                                              //   ),
                                              // ),
                                              SizedBox(
                                                height: 55,
                                                width: size.width * 0.44,
                                                child: ReusableDropDownField(
                                                  dropDownValue:
                                                  properlyStackedValue,
                                                  dropDownList:
                                                  constValue.properlyStacked,
                                                  label: "Properly Stacked",
                                                  onChange: (newvalue) {
                                                    properlyStackedValue =
                                                    newvalue!;
                                                    checkCriticalCondition();
                                                  },
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        const SizedBox(height: 10),
                                        SizedBox(
                                          width: size.width * 0.9,
                                          child: Row(
                                            mainAxisAlignment:
                                            MainAxisAlignment.spaceAround,
                                            children: [
                                              SizedBox(
                                                height: 55,
                                                width: size.width * 0.44,
                                                child: ReusableDropDownField(
                                                  dropDownValue:
                                                  stockConditionValue,
                                                  dropDownList:
                                                  constValue.stockCondition,
                                                  label: "Stock Condition",
                                                  onChange: (newvalue) {
                                                    checkCriticalCondition();
                                                    stockConditionValue = newvalue!;
                                                    setState(() {});
                                                  },
                                                ),
                                              ),
                                              SizedBox(
                                                height: 55,
                                                width: size.width * 0.44,
                                                child: ReusableTextField(
                                                    keybord: TextInputType.number,
                                                    label: "No Of Packets",
                                                    controllerField:
                                                    noOfPacketsController,
                                                    readonly: false,
                                                    radiusValue: 4.0),
                                              ),
                                            ],
                                          ),
                                        ),
                                        const SizedBox(height: 10),
                                        SizedBox(
                                          height: 55,
                                          width: size.width * 0.9,
                                          child: ReusableDropDownField(
                                            dropDownValue: productsAvailibiltyValue,
                                            dropDownList:
                                            constValue.productsAvailibilty,
                                            label: "Products Availibilty",
                                            onChange: (newvalue) {
                                              productsAvailibiltyValue = newvalue!;

                                              setState(() {});
                                            },
                                          ),
                                        ),
                                      ],
                                    ),
                                ],
                              ),
                              const SizedBox(height: 15),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  Container(
                                      width: 170,
                                      height: 35,
                                      alignment: Alignment.center,
                                      decoration: BoxDecoration(
                                          border: Border.all(
                                              color: ConstColors.white, width: 3),
                                          color: ConstColors.yellowColor,
                                          borderRadius: const BorderRadius.all(
                                              Radius.circular(8))),
                                      child: const Text("Available Stock",
                                          style: TextStyle(
                                              fontSize: 14,
                                              color: ConstColors.black,
                                              fontFamily: 'avenirMedium.ttf',
                                              fontWeight: FontWeight.w600))),
                                  const SizedBox(width: 130),
                                  Container(
                                    height: 25,
                                    width: 25,
                                    decoration: BoxDecoration(
                                      color: ConstColors.yellowColor,
                                      borderRadius: BorderRadius.circular(5),
                                    ),
                                    child: IconButton(
                                      onPressed: () {
                                        showDialog(
                                          context: context,
                                          builder: (_) {
                                            var height =
                                                MediaQuery.of(context).size.height;
                                            var width =
                                                MediaQuery.of(context).size.width;
                                            return AlertDialog(
                                              title: Container(
                                                width: width * 90,
                                                color: const Color.fromARGB(
                                                    255, 219, 218, 218),
                                                child: Row(
                                                  children: [
                                                    IconButton(
                                                      onPressed: () {
                                                        Navigator.pop(context);
                                                      },
                                                      icon:
                                                      const Icon(Icons.cancel),
                                                    ),
                                                    const Text(
                                                      "Products",
                                                      style: TextStyle(
                                                          fontFamily:
                                                          'avenirMedium.ttf'),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                              shape: const RoundedRectangleBorder(
                                                  borderRadius: BorderRadius.all(
                                                      Radius.circular(10.0))),
                                              content: SizedBox(
                                                height: height * 0.6,
                                                width: width * 0.9,
                                                child: SingleChildScrollView(
                                                  child: Column(
                                                    children: [
                                                      SizedBox(
                                                        height: height * 0.5,
                                                        child: StatefulBuilder(
                                                            builder: (context,
                                                                builderState) {
                                                              return ListView.builder(
                                                                itemCount:
                                                                products.length,
                                                                shrinkWrap: true,
                                                                itemBuilder:
                                                                    (context, index) {
                                                                  return ListTile(
                                                                    contentPadding:
                                                                    const EdgeInsets
                                                                        .all(4),
                                                                    leading: Text(
                                                                        "${index + 1}"),
                                                                    title: Text(
                                                                        products[index]
                                                                            .title),
                                                                    trailing: Checkbox(
                                                                      checkColor:
                                                                      Colors.white,
                                                                      activeColor:
                                                                      Colors.blue,
                                                                      value: products[
                                                                      index]
                                                                          .isSelected,
                                                                      onChanged:
                                                                          (value) {
                                                                        setState(() {
                                                                          products[index]
                                                                              .isSelected =
                                                                              value ??
                                                                                  false;

                                                                          if (products[
                                                                          index]
                                                                              .isSelected) {
                                                                            selectedProducts.add(
                                                                                products[
                                                                                index]);
                                                                          } else {
                                                                            selectedProducts
                                                                                .remove(
                                                                                products[index]);
                                                                          }
                                                                        });


                                                                        builderState(
                                                                                () {});
                                                                      },
                                                                    ),
                                                                  );
                                                                },
                                                              );

                                                            }),
                                                      ),
                                                      const SizedBox(height: 20),
                                                      Container(
                                                        height: 40,
                                                        width: width * 0.9,
                                                        decoration: BoxDecoration(
                                                            borderRadius:
                                                            BorderRadius
                                                                .circular(5),
                                                            color: Colors
                                                                .purple.shade600),
                                                        child:TextButton(
                                                          onPressed: () {
                                                            setState(() {
                                                              isSubmitPressed = true;
                                                              Navigator.of(context, rootNavigator: true).pop();

                                                              for (int i = 0; i < products.length; i++) {
                                                                productResults[i] = generateResultString([products[i]]);
                                                              }
                                                            });

                                                            // ✅ Dialog Properly Close Hoga
                                                          },
                                                          // onPressed: () {
                                                          //   setState(() {
                                                          //     isSubmitPressed =
                                                          //     true;
                                                          //   });
                                                          //   Navigator.pop(context);
                                                          //   for (int i = 0;
                                                          //   i < products.length;
                                                          //   i++) {
                                                          //     productResults[i] =
                                                          //         generateResultString(
                                                          //             [products[i]]);
                                                          //   }
                                                          // },
                                                          child: const Text(
                                                            "Submit",
                                                            style: TextStyle(fontSize: 15, color: Colors.white, fontFamily: 'avenirMedium.ttf'),
                                                          ),
                                                        ),

                                                      ),
                                                      const SizedBox(height: 20),
                                                      Container(
                                                        height: 40,
                                                        width: width * 0.9,
                                                        decoration: BoxDecoration(
                                                            borderRadius:
                                                            BorderRadius
                                                                .circular(5),
                                                            color: Colors.red),
                                                        child: TextButton(
                                                          onPressed: () {
                                                            setState(() {
                                                              for (var product
                                                              in selectedProducts) {
                                                                product.isSelected =
                                                                false;
                                                              }
                                                              selectedProducts
                                                                  .clear();
                                                            });
                                                          },
                                                          child: const Text(
                                                            "Clear Selection",
                                                            style: TextStyle(
                                                                fontSize: 15,
                                                                color: Colors.white,
                                                                fontFamily:
                                                                'avenirMedium.ttf'),
                                                          ),
                                                        ),
                                                      ),

                                                    ],
                                                  ),
                                                ),
                                              ),
                                              // actions: [
                                              //
                                              // ],
                                            );
                                          },
                                        );
                                      },
                                      icon: Image.asset(
                                        "assets/images/add_button.png",
                                        color: Colors.white,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 10),
                              Container(
                                width: size.width * 0.9,
                                decoration: BoxDecoration(
                                  border:
                                  Border.all(color: Colors.white, width: 2.0),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      const Text(
                                        "Selected Products:",
                                        style: TextStyle(
                                            fontSize: 16,
                                            color: Colors.white,
                                            fontFamily: 'avenirMedium.ttf'),
                                      ),
                                      const SizedBox(height: 8),
                                      isSubmitPressed
                                          ? Wrap(
                                        children:
                                        selectedProducts.map((product) {
                                          return Row(
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              Text(product.title),
                                              IconButton(
                                                icon:
                                                const Icon(Icons.cancel),
                                                onPressed: () {
                                                  // Remove the selected product
                                                  setState(() {
                                                    product.isSelected =
                                                    false;
                                                    selectedProducts
                                                        .remove(product);
                                                  });
                                                },
                                              ),
                                            ],
                                          );
                                        }).toList(),
                                      )
                                          : const SizedBox(),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      Padding(
                        padding:
                        const EdgeInsets.only(top: 10, left: 15, right: 15),
                        child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              ResuableContainer(
                                  title: "Customer & Sales Officer Status"),
                              const SizedBox(height: 15),
                              // if (!["DEFAULTED", "RUN AWAY", "SHOP CLOSE PERMANENT"]
                              //     .contains(customerStatusValue))
                              //   // SizedBox(
                              //   //   height: 55,
                              //   //   width: size.width * 0.9,
                              //   //   child: ReusableDropDownField(
                              //   //     dropDownValue: customerBehaviourValue,
                              //   //     dropDownList: constValue.customerBehaviour,
                              //   //     label: "Customer Behaviour",
                              //   //     onChange: (newvalue) {
                              //   //       customerBehaviourValue = newvalue!;
                              //   //       setState(() {});
                              //   //     },
                              //   //   ),
                              //   // ),
                              // //Text("Customer Satisfaction", style: textsize),
                              const SizedBox(height: 10),
                              if (["RUN AWAY", "SHOP CLOSE PERMANENT"]
                                  .contains(customerStatusValue))
                                SizedBox(
                                  height: 55,
                                  width: size.width * 0.9,
                                  child: ReusableDropDownField(
                                    dropDownValue: auditorVisitValue,
                                    dropDownList: constValue.auditorVisit,
                                    hintText: "Auditor Visit",
                                    label: "Auditor Visit",
                                    onChange: (newvalue) {
                                      auditorVisitValue = newvalue!;

                                      setState(() {});
                                    },
                                  ),
                                ),

                              const SizedBox(height: 10),
                              if (["DEFAULTED", "BUSINESS CLOSE",""]
                                  .contains(customerStatusValue))
                                if (["DEFAULTED", "BUSINESS CLOSE",""]
                                    .contains(customerStatusValue)) ...[
                                  SizedBox(
                                    height: 55,
                                    width: size.width * 0.9,
                                    child: ReusableDropDownField(
                                      dropDownValue: customerBehaviourValue,
                                      dropDownList: constValue.customerBehaviour,
                                      label: "Customer Behaviour",
                                      onChange: (newvalue) {
                                        customerBehaviourValue = newvalue!;
                                        setState(() {});
                                      },
                                    ),
                                  ),
                                  const SizedBox(height: 10),
                                  SizedBox(
                                    height: 55,
                                    width: size.width * 0.9,
                                    child: ReusableDropDownField(
                                      dropDownValue: customerSatisfactionValue,
                                      dropDownList: constValue.customerSatisfaction,
                                      label: "Customer Satisfaction",
                                      onChange: (newvalue) {
                                        customerSatisfactionValue = newvalue!;
                                        // ignore: avoid_print
                                        print(
                                            'drp value: $customerSatisfactionValue');
                                        setState(() {});
                                      },
                                    ),
                                  ),
                                  SizedBox(height: 10,),
                                  SizedBox(
                                    width: size.width * 0.9,
                                    child: Column(
                                      children: [
                                        // First Row (Promoter at Shop and Sales Officer Visits)

                                        Row(
                                          mainAxisAlignment:
                                          MainAxisAlignment.spaceAround,
                                          children: [
                                            // Conditionally show Promoter at Shop if customerTypeValue is not "PLANT"
                                            if (customerTypes?.customerTypeValue !=
                                                "PLANT")
                                              SizedBox(
                                                height: 55,
                                                width: size.width * 0.44,
                                                child: ReusableDropDownField(
                                                  dropDownValue: promotersAtShopValue,
                                                  dropDownList:
                                                  constValue.promotersAtShop,
                                                  label: "Promoter at Shop",
                                                  onChange: (value) {
                                                    promotersAtShopValue = value!;
                                                    selectPromoterAtshop =
                                                        promotersAtShopValue == "YES";
                                                    setState(
                                                            () {}); // Update the state to reflect the selection
                                                  },
                                                ),
                                              ),
                                            SizedBox(
                                              height: 55,
                                              width: customerTypes
                                                  ?.customerTypeValue ==
                                                  "PLANT"
                                                  ? size.width *
                                                  0.9 // Full width when "PLANT" is selected
                                                  : size.width *
                                                  0.445, // Half width otherwise
                                              child: ReusableDropDownField(
                                                dropDownValue:
                                                salesOfficerVisitsValue,
                                                dropDownList:
                                                constValue.salesOfficerVisits,
                                                label: "Sales Officer Visits",
                                                onChange: (newvalue) {
                                                  salesOfficerVisitsValue = newvalue!;
                                                  setState(
                                                          () {}); // Update the state when the value changes
                                                },
                                              ),
                                            ),
                                          ],
                                        ),
                                        SizedBox(height: 10,),
                                        // Conditionally show Promoter Name and Day Off if 'Promoter at Shop' is 'YES'
                                        if (promotersAtShopValue == "YES") ...[
                                          Row(
                                            mainAxisAlignment:
                                            MainAxisAlignment.spaceAround,
                                            children: [
                                              SizedBox(
                                                height: 55,
                                                width: size.width * 0.44,
                                                child: ReusableTextField(
                                                  label: "Promoter Name 1",
                                                  controllerField:
                                                  promoterNameController,
                                                  readonly: false,
                                                  radiusValue: 4.0,
                                                ),
                                              ),
                                              SizedBox(
                                                height: 55,
                                                width: size.width * 0.44,
                                                child: ReusableDropDownField(
                                                  dropDownValue: dayOfValue,
                                                  dropDownList: constValue.dayOfList,
                                                  label: "Day Off",
                                                  onChange: (newvalue) {
                                                    setState(() {
                                                      dayOfValue = newvalue!;
                                                    });
                                                  },
                                                ),
                                              ),
                                            ],
                                          ),
                                          const SizedBox(height: 10),
                                          Row(
                                            mainAxisAlignment:
                                            MainAxisAlignment.spaceAround,
                                            children: [
                                              SizedBox(
                                                height: 55,
                                                width: size.width * 0.44,
                                                child: ReusableTextField(
                                                  label: "Promoter Name 2",
                                                  controllerField:
                                                  promoterNameController2,
                                                  readonly: false,
                                                  radiusValue: 4.0,
                                                ),
                                              ),
                                              SizedBox(
                                                height: 55,
                                                width: size.width * 0.44,
                                                child: ReusableDropDownField(
                                                  dropDownValue: dayOfValue2,
                                                  dropDownList: constValue.dayOfList,
                                                  label: "Day Off",
                                                  onChange: (newvalue) {
                                                    setState(() {
                                                      dayOfValue2 = newvalue!;
                                                    });
                                                  },
                                                ),
                                              ),
                                            ],
                                          ),
                                          const SizedBox(height: 10),
                                          Row(
                                            mainAxisAlignment:
                                            MainAxisAlignment.spaceAround,
                                            children: [
                                              SizedBox(
                                                height: 55,
                                                width: size.width * 0.44,
                                                child: ReusableTextField(
                                                  label: "Promoter Name 3",
                                                  controllerField:
                                                  promoterNameController3,
                                                  readonly: false,
                                                  radiusValue: 4.0,
                                                ),
                                              ),
                                              SizedBox(
                                                height: 55,
                                                width: size.width * 0.44,
                                                child: ReusableDropDownField(
                                                  dropDownValue: dayOfValue3,
                                                  dropDownList: constValue.dayOfList,
                                                  label: "Day Off",
                                                  onChange: (newvalue) {
                                                    setState(() {
                                                      dayOfValue3 = newvalue!;
                                                    });
                                                  },
                                                ),
                                              ),
                                            ],
                                          ),
                                        ] else if (promotersAtShopValue == "NO") ...[
                                          // SizedBox(
                                          // height: 55,
                                          // width: size.width * 0.9,
                                          // child: ReusableDropDownField(
                                          // dropDownValue: salesOfficerVisitsValue,
                                          // dropDownList: constValue.salesOfficerVisits,
                                          // label: "Sales Officer Visits",
                                          // onChange: (newval) {
                                          // setState(() {
                                          // salesOfficerVisitsValue = newval!;
                                          // });
                                          // },
                                          // ),
                                          // ),
                                        ] else
                                          ...[], // Empty list for valid syntax
                                      ],
                                    ),
                                  ),

                                  const SizedBox(height: 10),
                                  SizedBox(
                                    height: 55,
                                    width: size.width * 0.9,
                                    child: ReusableDropDownField(
                                      dropDownValue: auditorVisitValue,
                                      dropDownList: constValue.auditorVisit,
                                      hintText: "Auditor Visit",
                                      label: "Auditor Visit",
                                      onChange: (newvalue) {
                                        auditorVisitValue = newvalue!;

                                        setState(() {});
                                      },
                                    ),
                                  ),
                                  const SizedBox(height: 10),
                                  SizedBox(
                                    height: 70,
                                    width: size.width * 0.9,
                                    child: ReusableTextField(
                                        label: "Old SO Name",
                                        controllerField: oldSoNameController,
                                        readonly: false,
                                        radiusValue: 4.0),
                                  ),
                                  const SizedBox(height: 10),
                                  SizedBox(
                                    height: 55,
                                    width: size.width * 0.9,
                                    child: ReusableTextField(
                                        label: "Old SO Amount",
                                        controllerField: oldSoAmountController,
                                        readonly: false,
                                        keybord: TextInputType.number,
                                        radiusValue: 4.0),
                                  ),
                                  const SizedBox(height: 10),
                                  SizedBox(
                                    //  height: 55,
                                    width: size.width * 0.9,
                                    child: ReusableTextField(
                                        label: "Customer's Remarks",
                                        controllerField: customerRemarksController,
                                        readonly: false,
                                        maxvalue: 2,
                                        radiusValue: 4.0),
                                  ),
                                  const SizedBox(height: 10),
                                  SizedBox(
                                    width: size.width * 0.9,
                                    child: MultiSelectDialogField(
                                      items: formattedRemarks
                                          .map((remark) => MultiSelectItem<String>(remark, remark))
                                          .toList(),
                                      title: const Text("Auditor Remarks"),
                                      selectedColor: Colors.blueAccent,
                                      decoration: BoxDecoration(
                                        color: Colors.white,
                                        borderRadius: BorderRadius.circular(12),
                                        border: Border.all(
                                          color: Colors.grey.shade300,
                                          width: 1,
                                        ),
                                      ),
                                      buttonIcon: const Icon(
                                        Icons.arrow_drop_down,
                                        color: Colors.grey,
                                      ),
                                      buttonText: const Text(
                                        "Auditor Remarks",
                                        style: TextStyle(
                                          fontSize: 14,
                                          fontFamily: 'avenirMedium.ttf',
                                          color: Colors.black54,
                                        ),
                                      ),
                                      searchable: true,

                                      onConfirm: (values) {
                                        setState(() {
                                          selectedRemarks = values.cast<String>();
                                          concatenatedRemarks = selectedRemarks.join('; ');
                                          print("this is a string to be pass $concatenatedRemarks");
                                        });
                                      },
                                      chipDisplay: MultiSelectChipDisplay(
                                        onTap: (value) {
                                          setState(() {
                                            selectedRemarks.remove(value);

                                          });
                                        },
                                      ),
                                    ),
                                  ),

                                  const SizedBox(height: 10),
                                  SizedBox(
                                    width: size.width * 0.9,
                                    child: ReusableTextField(
                                        label: 'Other Remarks if any (optional)',
                                        controllerField: AORController,
                                        readonly: false,
                                        maxvalue: 2,



                                        radiusValue: 2.0),
                                  ),
                                  const SizedBox(height: 10),
                                  SizedBox(
                                    height: 200, // Adjust height as needed
                                    width: size.width * 0.9, // Adjust width as needed
                                    child: Container(
                                      decoration: BoxDecoration(
                                        color: Colors.red,
                                        borderRadius: BorderRadius.circular(50),
                                      ),
                                      width: 800,
                                      height: 200,
                                      child: Stack(
                                        children: [
                                          Signature(
                                            controller: _controller,
                                            backgroundColor: Colors.white,
                                          ),
                                          const Positioned(
                                              top: 2,
                                              left: 10,
                                              child: Text(
                                                "Signature",
                                                style: TextStyle(fontSize: 17),
                                              )),
                                          Positioned(
                                            top: 2,
                                            right: 5,
                                            child: IconButton(
                                              icon: const Icon(Icons.clear,
                                                  color: Colors.black),
                                              onPressed: () {
                                                _controller.clear();
                                                _base64Controller
                                                    .clear(); // Clear Base64 TextField
                                              },
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                            ]),
                      ),
                      // Padding(
                      //   padding:
                      //   const EdgeInsets.only(top: 10, left: 15, right: 15),
                      //   child: Column(
                      //       crossAxisAlignment: CrossAxisAlignment.start,
                      //       children: [
                      //         ResuableContainer(
                      //             title: "Customer & Sales Officer Status"),
                      //         const SizedBox(height: 15),
                      //         if (!["DEFAULTED", "RUN AWAY", "SHOP CLOSE PERMANENT"]
                      //             .contains(customerStatusValue))
                      //           SizedBox(
                      //             height: 55,
                      //             width: size.width * 0.9,
                      //             child: ReusableDropDownField(
                      //               dropDownValue: customerBehaviourValue,
                      //               dropDownList: constValue.customerBehaviour,
                      //               label: "Customer Behaviour",
                      //               onChange: (newvalue) {
                      //                 customerBehaviourValue = newvalue!;
                      //                 setState(() {});
                      //               },
                      //             ),
                      //           ),
                      //         //Text("Customer Satisfaction", style: textsize),
                      //         const SizedBox(height: 10),
                      //         if (!["DEFAULTED", "RUN AWAY", "SHOP CLOSE PERMANENT"]
                      //             .contains(customerStatusValue))
                      //           SizedBox(
                      //             height: 55,
                      //             width: size.width * 0.9,
                      //             child: ReusableDropDownField(
                      //               dropDownValue: customerSatisfactionValue,
                      //               dropDownList: constValue.customerSatisfaction,
                      //               label: "Customer Satisfaction",
                      //               onChange: (newvalue) {
                      //                 customerSatisfactionValue = newvalue!;
                      //                 // ignore: avoid_print
                      //                 print(
                      //                     'drp value: $customerSatisfactionValue');
                      //                 setState(() {});
                      //               },
                      //             ),
                      //           ),
                      //         const SizedBox(height: 10),
                      //         if (!["DEFAULTED", "RUN AWAY", "SHOP CLOSE PERMANENT"]
                      //             .contains(customerStatusValue)) ...[
                      //           SizedBox(
                      //             width: size.width * 0.9,
                      //             child: Column(
                      //               children: [
                      //                 // First Row (Promoter at Shop and Sales Officer Visits)
                      //                 Row(
                      //                   mainAxisAlignment:
                      //                   MainAxisAlignment.spaceAround,
                      //                   children: [
                      //                     // Conditionally show Promoter at Shop if customerTypeValue is not "PLANT"
                      //                     if (customerTypes?.customerTypeValue !=
                      //                         "PLANT")
                      //                       SizedBox(
                      //                         height: 55,
                      //                         width: size.width * 0.44,
                      //                         child: ReusableDropDownField(
                      //                           dropDownValue: promotersAtShopValue,
                      //                           dropDownList:
                      //                           constValue.promotersAtShop,
                      //                           label: "Promoter at Shop",
                      //                           onChange: (value) {
                      //                             promotersAtShopValue = value!;
                      //                             selectPromoterAtshop =
                      //                                 promotersAtShopValue == "YES";
                      //                             setState(
                      //                                     () {}); // Update the state to reflect the selection
                      //                           },
                      //                         ),
                      //                       ),
                      //                     SizedBox(
                      //                       height: 55,
                      //                       width: customerTypes
                      //                           ?.customerTypeValue ==
                      //                           "PLANT"
                      //                           ? size.width *
                      //                           0.9 // Full width when "PLANT" is selected
                      //                           : size.width *
                      //                           0.445, // Half width otherwise
                      //                       child: ReusableDropDownField(
                      //                         dropDownValue:
                      //                         salesOfficerVisitsValue,
                      //                         dropDownList:
                      //                         constValue.salesOfficerVisits,
                      //                         label: "Sales Officer Visits",
                      //                         onChange: (newvalue) {
                      //                           salesOfficerVisitsValue = newvalue!;
                      //                           setState(
                      //                                   () {}); // Update the state when the value changes
                      //                         },
                      //                       ),
                      //                     ),
                      //                   ],
                      //                 ),
                      //
                      //                 const SizedBox(height: 10),
                      //
                      //
                      //                 // Conditionally show Promoter Name and Day Off if 'Promoter at Shop' is 'YES'
                      //                 if (promotersAtShopValue == "YES") ...[
                      //                   Row(
                      //                     mainAxisAlignment:
                      //                     MainAxisAlignment.spaceAround,
                      //                     children: [
                      //                       SizedBox(
                      //                         height: 55,
                      //                         width: size.width * 0.44,
                      //                         child: ReusableTextField(
                      //                           label: "Promoter Name 1",
                      //                           controllerField:
                      //                           promoterNameController,
                      //                           readonly: false,
                      //                           radiusValue: 4.0,
                      //                         ),
                      //                       ),
                      //                       SizedBox(
                      //                         height: 55,
                      //                         width: size.width * 0.44,
                      //                         child: ReusableDropDownField(
                      //                           dropDownValue: dayOfValue,
                      //                           dropDownList: constValue.dayOfList,
                      //                           label: "Day Off",
                      //                           onChange: (newvalue) {
                      //                             setState(() {
                      //                               dayOfValue = newvalue!;
                      //                             });
                      //                           },
                      //                         ),
                      //                       ),
                      //                     ],
                      //                   ),
                      //                   const SizedBox(height: 10),
                      //                   Row(
                      //                     mainAxisAlignment:
                      //                     MainAxisAlignment.spaceAround,
                      //                     children: [
                      //                       SizedBox(
                      //                         height: 55,
                      //                         width: size.width * 0.44,
                      //                         child: ReusableTextField(
                      //                           label: "Promoter Name 2",
                      //                           controllerField:
                      //                           promoterNameController2,
                      //                           readonly: false,
                      //                           radiusValue: 4.0,
                      //                         ),
                      //                       ),
                      //                       SizedBox(
                      //                         height: 55,
                      //                         width: size.width * 0.44,
                      //                         child: ReusableDropDownField(
                      //                           dropDownValue: dayOfValue2,
                      //                           dropDownList: constValue.dayOfList,
                      //                           label: "Day Off",
                      //                           onChange: (newvalue) {
                      //                             setState(() {
                      //                               dayOfValue2 = newvalue!;
                      //                             });
                      //                           },
                      //                         ),
                      //                       ),
                      //                     ],
                      //                   ),
                      //                   const SizedBox(height: 10),
                      //                   Row(
                      //                     mainAxisAlignment:
                      //                     MainAxisAlignment.spaceAround,
                      //                     children: [
                      //                       SizedBox(
                      //                         height: 55,
                      //                         width: size.width * 0.44,
                      //                         child: ReusableTextField(
                      //                           label: "Promoter Name 3",
                      //                           controllerField:
                      //                           promoterNameController3,
                      //                           readonly: false,
                      //                           radiusValue: 4.0,
                      //                         ),
                      //                       ),
                      //                       SizedBox(
                      //                         height: 55,
                      //                         width: size.width * 0.44,
                      //                         child: ReusableDropDownField(
                      //                           dropDownValue: dayOfValue3,
                      //                           dropDownList: constValue.dayOfList,
                      //                           label: "Day Off",
                      //                           onChange: (newvalue) {
                      //                             setState(() {
                      //                               dayOfValue3 = newvalue!;
                      //                             });
                      //                           },
                      //                         ),
                      //                       ),
                      //                     ],
                      //                   ),
                      //                 ] else if (promotersAtShopValue == "NO") ...[
                      //                   // SizedBox(
                      //                   // height: 55,
                      //                   // width: size.width * 0.9,
                      //                   // child: ReusableDropDownField(
                      //                   // dropDownValue: salesOfficerVisitsValue,
                      //                   // dropDownList: constValue.salesOfficerVisits,
                      //                   // label: "Sales Officer Visits",
                      //                   // onChange: (newval) {
                      //                   // setState(() {
                      //                   // salesOfficerVisitsValue = newval!;
                      //                   // });
                      //                   // },
                      //                   // ),
                      //                   // ),
                      //                 ] else
                      //                   ...[],
                      //               ],
                      //             ),
                      //           ),
                      //
                      //           const SizedBox(height: 10),
                      //           SizedBox(
                      //             height: 55,
                      //             width: size.width * 0.9,
                      //             child: ReusableDropDownField(
                      //               dropDownValue: auditorVisitValue,
                      //               dropDownList: constValue.auditorVisit,
                      //               hintText: "Auditor Visit",
                      //               label: "Auditor Visit",
                      //               onChange: (newvalue) {
                      //                 auditorVisitValue = newvalue!;
                      //
                      //                 setState(() {});
                      //               },
                      //             ),
                      //           ),
                      //           const SizedBox(height: 10),
                      //           SizedBox(
                      //             height: 70,
                      //             width: size.width * 0.9,
                      //             child: ReusableTextField(
                      //                 label: "Old SO Name",
                      //                 controllerField: oldSoNameController,
                      //                 readonly: false,
                      //                 radiusValue: 4.0),
                      //           ),
                      //           const SizedBox(height: 10),
                      //           SizedBox(
                      //             height: 55,
                      //             width: size.width * 0.9,
                      //             child: ReusableTextField(
                      //                 label: "Old SO Amount",
                      //                 controllerField: oldSoAmountController,
                      //                 readonly: false,
                      //                 keybord: TextInputType.number,
                      //                 radiusValue: 4.0),
                      //           ),
                      //           const SizedBox(height: 10),
                      //           SizedBox(
                      //             //  height: 55,
                      //             width: size.width * 0.9,
                      //             child: ReusableTextField(
                      //                 label: "Customer's Remarks",
                      //                 controllerField: customerRemarksController,
                      //                 readonly: false,
                      //                 maxvalue: 2,
                      //                 radiusValue: 4.0),
                      //           ),
                      //           const SizedBox(height: 10),
                      //           // SizedBox(
                      //           //   height: 55,
                      //           //   width: size.width * 0.9,
                      //           //   child: Container(
                      //           //     decoration: BoxDecoration(
                      //           //       color: Colors.white,
                      //           //       borderRadius: BorderRadius.circular(12),
                      //           //     ),
                      //           //     child: Row(
                      //           //       children: [
                      //           //         Expanded(
                      //           //           child: DropdownButtonHideUnderline(
                      //           //             child: DropdownButton2<String>(
                      //           //               iconStyleData:
                      //           //               const IconStyleData(iconSize: 30),
                      //           //               isExpanded: true,
                      //           //               value: selectedRemark,
                      //           //               hint: const Text(
                      //           //                 'Auditor Remarks',
                      //           //                 style: TextStyle(
                      //           //                     fontFamily: 'avenirMedium.ttf'),
                      //           //               ),
                      //           //               onChanged: (newValue) {
                      //           //                 setState(() {
                      //           //                   selectedRemark = newValue;
                      //           //                 });
                      //           //               },
                      //           //               items: formattedRemarks
                      //           //                   .map(
                      //           //                     (remark) =>
                      //           //                     DropdownMenuItem<String>(
                      //           //                       value: remark,
                      //           //                       child: Text(
                      //           //                         remark,
                      //           //                         style: const TextStyle(
                      //           //                           fontSize: 12.5,
                      //           //                           fontWeight:
                      //           //                           FontWeight.bold,
                      //           //                         ),
                      //           //                         maxLines: 50,
                      //           //                       ),
                      //           //                     ),
                      //           //               )
                      //           //                   .toList(),
                      //           //               dropdownStyleData:
                      //           //               const DropdownStyleData(
                      //           //                 maxHeight: 350,
                      //           //               ),
                      //           //               dropdownSearchData:
                      //           //               DropdownSearchData(
                      //           //                 searchController:
                      //           //                 salesName1Controller,
                      //           //                 searchInnerWidgetHeight: 50,
                      //           //                 searchInnerWidget: Container(
                      //           //                   height: 60,
                      //           //                   padding: const EdgeInsets.all(8),
                      //           //                   child: TextFormField(
                      //           //                     expands: true,
                      //           //                     maxLines: null,
                      //           //                     controller:
                      //           //                     salesName1Controller,
                      //           //                     decoration: InputDecoration(
                      //           //                       prefixIcon:
                      //           //                       const Icon(Icons.search),
                      //           //                       isDense: true,
                      //           //                       contentPadding:
                      //           //                       const EdgeInsets
                      //           //                           .symmetric(
                      //           //                         horizontal: 10,
                      //           //                         vertical: 8,
                      //           //                       ),
                      //           //                       hintStyle: const TextStyle(
                      //           //                           fontSize: 12),
                      //           //                       border: OutlineInputBorder(
                      //           //                         borderRadius:
                      //           //                         BorderRadius.circular(
                      //           //                             1),
                      //           //                       ),
                      //           //                     ),
                      //           //                   ),
                      //           //                 ),
                      //           //               ),
                      //           //               onMenuStateChange: (isOpen) {
                      //           //                 if (!isOpen) {
                      //           //                   salesName1Controller.clear();
                      //           //                 }
                      //           //               },
                      //           //             ),
                      //           //           ),
                      //           //         ),
                      //           //         if (selectedRemark != null)
                      //           //           IconButton(
                      //           //             icon: const Icon(Icons.clear,
                      //           //                 color: Colors.grey),
                      //           //             onPressed: () {
                      //           //               setState(() {
                      //           //                 selectedRemark =
                      //           //                 null; // Clear the selection
                      //           //               });
                      //           //             },
                      //           //           ),
                      //           //       ],
                      //           //     ),
                      //           //   ),
                      //           // ),
                      //           SizedBox(
                      //             width: size.width * 0.9,
                      //             child: MultiSelectDialogField(
                      //               items: formattedRemarks
                      //                   .map((remark) => MultiSelectItem<String>(remark, remark))
                      //                   .toList(),
                      //               title: const Text("Auditor Remarks"),
                      //               selectedColor: Colors.blueAccent,
                      //               decoration: BoxDecoration(
                      //                 color: Colors.white,
                      //                 borderRadius: BorderRadius.circular(12),
                      //                 border: Border.all(
                      //                   color: Colors.grey.shade300,
                      //                   width: 1,
                      //                 ),
                      //               ),
                      //               buttonIcon: const Icon(
                      //                 Icons.arrow_drop_down,
                      //                 color: Colors.grey,
                      //               ),
                      //               buttonText: const Text(
                      //                 "Auditor Remarks",
                      //                 style: TextStyle(
                      //                   fontSize: 14,
                      //                   fontFamily: 'avenirMedium.ttf',
                      //                   color: Colors.black54,
                      //                 ),
                      //               ),
                      //               searchable: true,
                      //               onConfirm: (values) {
                      //                 setState(() {
                      //                   selectedRemarks = values.cast<String>();
                      //                   concatenatedRemarks = selectedRemarks.join(', ');
                      //                 });
                      //               },
                      //               chipDisplay: MultiSelectChipDisplay(
                      //                 onTap: (value) {
                      //                   setState(() {
                      //                     selectedRemarks.remove(value);
                      //                   });
                      //                 },
                      //               ),
                      //             ),
                      //           ),
                      //           const SizedBox(height: 10),
                      //           SizedBox(
                      //             // height: 55,
                      //             width: size.width * 0.9,
                      //             child: ReusableTextField(
                      //                 label: 'Other Remarks if any (optional)',
                      //                 controllerField: AORController,
                      //                 readonly: false,
                      //                 maxvalue: 2,
                      //                 radiusValue: 2.0),
                      //           ),
                      //           const SizedBox(height: 10),
                      //           SizedBox(
                      //             height: 200, // Adjust height as needed
                      //             width: size.width * 0.9, // Adjust width as needed
                      //             child: Container(
                      //               decoration: BoxDecoration(
                      //                 color: Colors.red,
                      //                 borderRadius: BorderRadius.circular(50),
                      //               ),
                      //               width: 800,
                      //               height: 200,
                      //               child: Stack(
                      //                 children: [
                      //                   Signature(
                      //                     controller: _controller,
                      //                     backgroundColor: Colors.white,
                      //                   ),
                      //                   const Positioned(
                      //                       top: 2,
                      //                       left: 10,
                      //                       child: Text(
                      //                         "Signature",
                      //                         style: TextStyle(fontSize: 17),
                      //                       )),
                      //                   Positioned(
                      //                     top: 2,
                      //                     right: 5,
                      //                     child: IconButton(
                      //                       icon: const Icon(Icons.clear,
                      //                           color: Colors.black),
                      //                       onPressed: () {
                      //                         _controller.clear();
                      //                         _base64Controller
                      //                             .clear(); // Clear Base64 TextField
                      //                       },
                      //                     ),
                      //                   ),
                      //                 ],
                      //               ),
                      //             ),
                      //           ),
                      //
                      //           // const SizedBox(height: 10),
                      //           // SizedBox(
                      //           //   height: 270, // Adjust height as needed
                      //           //   width: size.width * 0.9, // Adjust width as needed
                      //           //   child: const SignaturePage(),
                      //           // )
                      //         ],
                      //       ]),
                      // ),
                      Padding(
                        padding:
                        const EdgeInsets.only(top: 13, left: 15, right: 15),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            ResuableContainer(
                                title: "Customer Contact Information"),
                            const SizedBox(height: 10),
                            SizedBox(
                              height: 55,
                              width: size.width * 0.9,
                              child: ReusableTextField(
                                controllerField: emailController,
                                readonly: false,
                                label: "Email",
                                keybord: TextInputType.emailAddress,
                                prefixicon: const Icon(
                                  Icons.email,
                                  size: 30,
                                ),
                                radiusValue: 4.0,
                              ),
                            ),
                            const SizedBox(height: 10),
                            SizedBox(
                              height: 55,
                              width: size.width * 0.9,
                              child: ReusableTextField(
                                controllerField: whatsappController,
                                label: "Whatsapp No",
                                keybord: TextInputType.phone,
                                prefixicon: const ImageIcon(
                                  AssetImage("assets/images/whatsappicon.png"),
                                ),
                                readonly: false,
                                radiusValue: 4.0,
                              ),
                            ),
                            const SizedBox(height: 10),
                            Visibility(
                              visible: location,
                              child: SizedBox(
                                height: 55,
                                width: size.width * 0.9,
                                child: ReusableTextField(
                                  controllerField: locationController,
                                  label: "Audit Location",
                                  keybord: TextInputType.phone,
                                  prefixicon: GestureDetector(
                                    onTap: () {
                                      Navigator.of(context).push(
                                        MaterialPageRoute(
                                          builder: (context) {
                                            return PlacePicker(
                                              apiKey: gMapKey,
                                              initialPosition:
                                              LatLng(37.7749, -122.4194),
                                              useCurrentLocation: true,
                                              selectInitialPosition: true,
                                              onPlacePicked: (result) {
                                                auditLatitude =
                                                    result.geometry!.location.lat;
                                                auditLongitude =
                                                    result.geometry!.location.lng;
                                                setState(() {
                                                  locationController.text =
                                                  "Lat: $auditLatitude, Long: $auditLongitude";
                                                });

                                                Navigator.of(context)
                                                    .pop(); // Close the PlacePicker
                                              },
                                            );
                                          },
                                        ),
                                      );
                                    },
                                    child: const Icon(Icons.location_on, size: 30),
                                  ),
                                  readonly: true,
                                  radiusValue: 4.0,
                                ),
                              ),
                            ),
                            const SizedBox(height: 10),
                          SizedBox(
                              width: size.width * 0.9,
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  const Text(
                                    'Financial Critical',
                                    style: TextStyle(
                                        fontSize: 12,
                                        fontFamily: 'avenirMedium',
                                        color: ConstColors.white),
                                  ),
                                  Transform.scale(
                                    scale: 1,
                                    child: Checkbox(
                                      shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(5.0)),
                                      side: const BorderSide(
                                          color: ConstColors.white, width: 9.0),
                                      activeColor: ConstColors.white,
                                      checkColor: ConstColors.orange,
                                      value: isfinCritical,
                                      onChanged: (value) {
                                        setState(() {
                                          isfinCritical = value!;
                                        });
                                      },
                                    ),
                                  ),


                                ],
                              ),
                            ),
                            SizedBox(
                              width: size.width * 0.95,
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  const Text(
                                    'Non-Financial Critical',
                                    style: TextStyle(
                                        fontSize: 12,
                                        fontFamily: 'avenirMedium',
                                        color: ConstColors.white),
                                  ),
                                  Transform.scale(
                                    scale: 1,
                                    child: Checkbox(
                                      shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(5.0)),
                                      side: const BorderSide(
                                          color: ConstColors.white, width: 9.0),
                                      activeColor: ConstColors.white,
                                      checkColor: ConstColors.orange,
                                      value: isCritical,
                                      onChanged: (value) {
                                        setState(() {
                                          isCritical = value!;
                                        });
                                      },
                                    ),
                                  ),
                                  const SizedBox(width: 5),
                                  const Text(
                                    'Manual Location',
                                    style: TextStyle(
                                        fontSize: 12,
                                        fontFamily: 'avenirMedium',
                                        color: ConstColors.white),
                                  ),
                                  Transform.scale(
                                    scale: 1,
                                    child: Checkbox(
                                      materialTapTargetSize:
                                      MaterialTapTargetSize.shrinkWrap,
                                      shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(5.0)),
                                      side: const BorderSide(
                                          color: ConstColors.white, width: 9.0),
                                      activeColor: ConstColors.white,
                                      checkColor: ConstColors.orange,
                                      value: location,
                                      onChanged: (value) {
                                        setState(() {
                                          location = value!;
                                        });
                                      },
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),

                      Padding(
                        padding: const EdgeInsets.all(15.0),
                        child: Stack(
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(top: 50),
                              child: GridView.builder(
                                  itemCount: base64Strings.length,
                                  physics: const NeverScrollableScrollPhysics(),
                                  shrinkWrap: true,
                                  gridDelegate:
                                  const SliverGridDelegateWithFixedCrossAxisCount(
                                      childAspectRatio: 5 / 6.6,
                                      crossAxisCount: 3,
                                      crossAxisSpacing: 10,
                                      mainAxisSpacing: 10),
                                  itemBuilder: (_, index) {
                                    return Column(
                                      children: [
                                        SizedBox(
                                          height: 130,
                                          width: size.width * 0.26,
                                          child: Stack(
                                            children: [
                                              Container(
                                                height: 120,
                                                width: size.width * 0.25,
                                                decoration: BoxDecoration(
                                                    border: Border.all(
                                                        color: Colors.blue)),
                                                child: ClipRRect(
                                                  borderRadius:
                                                  BorderRadius.circular(8),
                                                  child: Image.memory(
                                                    base64Decode(
                                                        base64Strings[index]!),
                                                    fit: BoxFit.fill,
                                                  ),
                                                ),
                                              ),
                                              Align(
                                                alignment: Alignment.topRight,
                                                child: CircleAvatar(
                                                  backgroundColor:
                                                  ConstColors.white,
                                                  radius: 18,
                                                  child: IconButton(
                                                    onPressed: () {
                                                      base64Strings.removeAt(index);
                                                      setState(() {});
                                                    },
                                                    icon: const Icon(
                                                      Icons.delete,
                                                      color: Colors.red,
                                                    ),
                                                  ),
                                                ),
                                              )
                                            ],
                                          ),
                                        ),
                                        index == 0
                                            ? const Text('Image1')
                                            : index == 1
                                            ? const Text('Image2')
                                            : index == 2
                                            ? const Text('Image3')
                                            : index == 3
                                            ? const Text('Image4')
                                            : index == 4
                                            ? const Text('Image5')
                                            : index == 5
                                            ? const Text(
                                            'Image6')
                                            : index == 6
                                            ? const Text(
                                            'Image7')
                                            : index == 7
                                            ? const Text(
                                            'Image8')
                                            : index == 8
                                            ? const Text(
                                            'Image9')
                                            : index ==
                                            9
                                            ? const Text('Image10')
                                            : index == 10
                                            ? const Text('Image11')
                                            : const Text('Image12'),
                                      ],
                                    );
                                  }),
                            ),
                            Positioned(
                              left: 10,
                              right: 10,
                              top: 0,
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Container(
                                    height: 35,
                                    padding: const EdgeInsets.only(
                                        bottom: 4, left: 10, right: 10),
                                    decoration: BoxDecoration(
                                      border: Border.all(
                                          color: ConstColors.white, width: 3),
                                      borderRadius: BorderRadius.circular(4),
                                      color: ConstColors.yellowColor,
                                    ),
                                    child: const Center(
                                      child: Text(
                                        "Pictures",
                                        style: TextStyle(
                                            color: ConstColors.black,
                                            fontSize: 16,
                                            fontWeight: FontWeight.w600,
                                            fontFamily: 'avenirMedium.ttf'),
                                      ),
                                    ),
                                  ),
                                  GestureDetector(
                                    onTap: () async {
                                      if (base64Strings.length <= 11) {
                                        File? selectedImage =
                                        await compressImage.pickImage();
                                        if (selectedImage != null) {
                                          File? compressedFile = await compressImage
                                              .compressImage(selectedImage.path);
                                          List<int> imgIntList =
                                          await compressedFile!.readAsBytes();

                                          setState(() {
                                            base64Strings
                                                .add(base64Encode(imgIntList));
                                          });

                                          for (var i = 0;
                                          i < base64Strings.length;
                                          i++) {
                                            // ... your existing conditions ...

                                            if (i == 0) {
                                              frontSide = base64Strings[i];
                                            } else if (i == 1) {
                                              freezerInside = base64Strings[i];
                                            } else if (i == 2) {
                                              freezerOutside = base64Strings[i];
                                            } else if (i == 3) {
                                              priceList = base64Strings[i];
                                            } else if (i == 4) {
                                              barcode = base64Strings[i];
                                            } else if (i == 5) {
                                              extra1 = base64Strings[i];
                                            } else if (i == 6) {
                                              extra2 = base64Strings[i];
                                            } else if (i == 7) {
                                              extra3 = base64Strings[i];
                                            } else if (i == 8) {
                                              extra4 = base64Strings[i];
                                            } else if (i == 9) {
                                              extra5 = base64Strings[i];
                                            } else if (i == 10) {
                                              extra6 = base64Strings[i];
                                            } else if (i == 11) {
                                              extra7 = base64Strings[i];
                                            } else {
                                              debugPrint("Unexpected index: $i");
                                            }
                                          }
                                          setState(() {});
                                        }
                                      } else {
                                        Fluttertoast.showToast(
                                            msg: "Maximum 12 image allowed!");
                                      }
                                    },
                                    child: ClipRRect(
                                        borderRadius: BorderRadius.circular(8),
                                        child: const Icon(
                                          size: 40,
                                          color: Colors.white,
                                          Icons.add_a_photo,
                                        )),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),

                                Padding(
                        padding: const EdgeInsets.all(15.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            SizedBox(
                              height: 40,
                              width: 120,
                              child: ReusableButtons(
                                onPressed: () {
                                  Navigator.push(context,
                                      MaterialPageRoute(builder: (_) {
                                        return  BootomNavigation();
                                      }));
                                  _formKey.currentState?.reset();
                                  // Navigator.pop(context);
                                  setState(() {});
                                },
                                icon: const Icon(
                                  Icons.cancel_rounded,
                                  color: ConstColors.black,
                                ),
                                name: "Cancel",
                                colors: ConstColors.orange,
                              ),
                            ),
                            SizedBox(
                              height: 40,
                              width: 120,
                              child: Consumer<DbmsController>(
                                  builder: (context, rac, c) {
                                    return rac.isLoading
                                        ? const Center(
                                      child: SizedBox(
                                          height: 30,
                                          width: 30,
                                          child: CircularProgressIndicator()),
                                    )
                                        : ReusableButtons(
                                      onPressed: () async {
                                        final currentDate = DateTime.now().toIso8601String().split("T")[0];
                                        String? userId = AppPreferences.getString(AppPreferences.userID);

                                        try {
                                          await Provider.of<AssetsRepository>(context, listen: false).scanAsset(
                                            customerName: userId.toString(),
                                            createdBy: currentDate,
                                            scanDate: currentDate,
                                            auditBy: userId.toString(),
                                            customerId: selectedCustomer?.customerId ?? 0,

                                          );
                                          print("Asset audit sent successfully");
                                        } catch (e) {
                                          print("Asset audit failed: $e");
                                        }
                                        if (_controller.isNotEmpty) {
                                          var data =
                                          await _controller.toPngBytes();
                                          if (data != null) {
                                            base64String = base64Encode(data);
                                            ScaffoldMessenger.of(context)
                                                .showSnackBar(
                                              const SnackBar(
                                                  content: Text(
                                                      'Signature saved as image')),
                                            );
                                          }
                                        }

                                        if (auditLatitude != null) {
                                          // Add debug prints to verify remarks
                                          print("=== REMARKS VERIFICATION ===");
                                          print("concatenatedRemarks: '$concatenatedRemarks'");
                                          print("AORController.text: '${AORController.text}'");
                                          print("Final auditor_remarks value: '${concatenatedRemarks ?? (AORController.text.isNotEmpty ? AORController.text : "")}'");
                                          print("=== END REMARKS VERIFICATION ===");
                                          final surveyData = {
                                            "regions": "${regions?.regionValue}",
                                            "sale_persons":
                                            "${selectedSalesPerson?.salesPersonId}",
                                            "customer":
                                             selectedCustomer?.customerId??0,
                                           "sub_customer_id": selectedSubCustomer?.subCustomerId ?? 0,
                                            "last_invoice_amount":
                                            lastInvoiceAmountController.text
                                                .toString()
                                                .replaceAll(',', ''),
                                            "last_invoice_date":
                                            lastInvoiceDateController.text,
                                            "last_recieved_amount":
                                            lastReceivedAmountController.text
                                                .toString()
                                                .replaceAll(',', ''),
                                            "last_recieved_date":
                                            lastReceivedDateController.text,
                                            // "freezer_condition": "GOOD",
                                            "propery_stacked":
                                            properlyStackedValue ?? "",
                                            "price_list_updated":
                                            priceListUpdatedValue ?? "",
                                            "expired_stock":
                                            stockConditionValue ?? "",
                                            "damaged": "15",
                                            "products_availibility":
                                            productsAvailibiltyValue ?? "",

                                            "customer_run_away":
                                            customerStatusValue ?? '',
                                            "mr_no_if_any": cashList.length > 1
                                                ? cashList[1]!
                                                .cashNoController
                                                .text
                                                : "",
                                            "sale_ofcr_visits_rglr":
                                            salesOfficerVisitsValue ?? "",
                                            // "balance_match": "1515",
                                            "customer_satisfactin":
                                            customerSatisfactionValue ?? "",
                                            "freezer_location":
                                            freezerLocationValue ?? "",
                                            // "other_brands_in_freezer": "15",
                                            //  "other_brands": "15",
                                            "email": emailController.text,
                                            "whatsapp_no":
                                            whatsappController.text,
                                            "promoters_at_shop":
                                            promotersAtShopValue ?? "",
                                            "created_by":  userId.toString(),
                                            "amount": cashList.isNotEmpty
                                                ? cashList[0]!
                                                .cashAmountController
                                                .text
                                                : "",
                                            "check_no": chequeList.isNotEmpty
                                                ? chequeList[0]!
                                                .chequeNoController
                                                .text
                                                : "",
                                            "mr_no": cashList.isNotEmpty
                                                ? cashList[0]!
                                                .cashNoController
                                                .text
                                                : "",
                                            "customer_balance":
                                            closingBalanceController.text,
                                            // "stock_return": "151",
                                            //  "invoice_return": "151",
                                            "rent": freezerRentController.text,
                                            "difference":
                                            differenceController.text,
                                            "remarks":
                                            customerRemarksController.text,
                                            "freezer_qty":
                                            freezerInERPController.text,
                                            "freezers_present":
                                            freezerQtyValue ?? "",
                                            "lat": // auditLatitude != null
                                            //     ?
                                            auditLatitude.toString(),
                                            // : currentLatLng?.latitude.toString(),
                                            "lon": // auditLongitude != null
                                            //     ?

                                            auditLongitude.toString(),
                                            // ?currentLatLng?.longitude.toString(),
                                            "old_so": oldSoNameController.text,
                                            "old_so_amount":
                                            oldSoAmountController.text,
                                            "centralized_payment":centrializedBalanceController.text,

                                            "confirmed_balance":
                                            confirmedBalanceController.text,
                                            "city": dbmscustdetails?.cityId ?? "",
                                            // "bill_payable": "151",
                                            "frezer_prsnt":
                                            freezerPresentValue ?? "",
//tax list save
//tax list index 1

                                            "tax_challan":taxFields.isNotEmpty
                                                ? taxFields[0]!.taxchallanamountController.text
                                                : "",
                                            "tax_challan_month":
                                            taxFields.isNotEmpty
                                                ? taxFields[0]!
                                                .taxchallanmonthController.text
                                                : "",
                                            "tax_from_date":
                                            taxFields.isNotEmpty
                                                ? taxFields[0]!
                                                .fromDateController.text
                                                : "",
                                            // "tax_to_date": "21-02-2023",
                                            "tax_to_date": taxFields.isNotEmpty
                                                ? taxFields[0]!
                                                .toDateController
                                                .text
                                                : "",
//tax list index 2
                                            "tax_challan_2": taxFields.length > 1
                                                ? taxFields[1]!.taxchallanamountController.text
                                                : "",

                                            "tax_challan_month_2":
                                            taxFields.length > 1
                                                ? taxFields[1]!.taxchallanmonthController.text
                                                : "",
                                            "tax_from_date_2":
                                            taxFields.length > 1
                                                ? taxFields[1]!.fromDateController.text
                                                : "",

                                            "tax_to_date_2":
                                            taxFields.length > 1
                                                ? taxFields[1]!.toDateController.text
                                                : "",
// // //tax list index 3
                                            "tax_challan_3": taxFields.length > 2
                                                ? taxFields[2]!.taxchallanamountController.text
                                                : "",

                                            "tax_challan_month_3":
                                            taxFields.length > 2
                                                ? taxFields[2]!.taxchallanmonthController.text
                                                : "",
                                            "tax_from_date_3":
                                            taxFields.length > 2
                                                ? taxFields[2]!.fromDateController.text
                                                : "",

                                            "tax_to_date_3":
                                            taxFields.length > 2
                                                ? taxFields[2]!.toDateController.text
                                                : "",
// // //tax list index 4
                                            "tax_challan_4": taxFields.length > 3
                                                ? taxFields[3]!.taxchallanamountController.text
                                                : "",

                                            "tax_challan_month_4":
                                            taxFields.length > 3
                                                ? taxFields[3]!.taxchallanmonthController.text
                                                : "",
                                            "tax_from_date_4":
                                            taxFields.length > 3
                                                ? taxFields[3]!.fromDateController.text
                                                : "",

                                            "tax_to_date_4":
                                            taxFields.length > 3
                                                ? taxFields[3]!.toDateController.text
                                                : "",
// // //tax list index 5
                                            "tax_challan_5": taxFields.length > 4
                                                ? taxFields[4]!.taxchallanamountController.text
                                                : "",

                                            "tax_challan_month_5":
                                            taxFields.length > 4
                                                ? taxFields[4]!.taxchallanmonthController.text
                                                : "",
                                            "tax_from_date_5":
                                            taxFields.length > 4
                                                ? taxFields[4]!.fromDateController.text
                                                : "",

                                            "tax_to_date_5":
                                            taxFields.length > 5
                                                ? taxFields[4]!.toDateController.text
                                                : "",
// // //tax list index 6
                                            "tax_challan_6": taxFields.length > 5
                                                ? taxFields[5]!.taxchallanamountController.text
                                                : "",

                                            "tax_challan_month_6":
                                            taxFields.length > 5
                                                ? taxFields[5]!.taxchallanmonthController.text
                                                : "",
                                            "tax_from_date_6":
                                            taxFields.length > 5
                                                ? taxFields[5]!.fromDateController.text
                                                : "",

                                            "tax_to_date_6":
                                            taxFields.length > 5
                                                ? taxFields[5]!.toDateController.text
                                                : "",
// // //tax list index 7
                                            "tax_challan_7": taxFields.length > 6
                                                ? taxFields[6]!.taxchallanamountController.text
                                                : "",

                                            "tax_challan_month_7":
                                            taxFields.length > 6
                                                ? taxFields[6]!.taxchallanmonthController.text
                                                : "",
                                            "tax_from_date_7":
                                            taxFields.length > 6
                                                ? taxFields[6]!.fromDateController.text
                                                : "",

                                            "tax_to_date_7":
                                            taxFields.length > 6
                                                ? taxFields[6]!.toDateController.text
                                                : "",
// // //tax list index 8
                                            "tax_challan_8": taxFields.length > 7
                                                ? taxFields[7]!.taxchallanamountController.text
                                                : "",

                                            "tax_challan_month_8":
                                            taxFields.length > 7
                                                ? taxFields[7]!.taxchallanmonthController.text
                                                : "",
                                            "tax_from_date_8":
                                            taxFields.length > 7
                                                ? taxFields[7]!.fromDateController.text
                                                : "",

                                            "tax_to_date_8":
                                            taxFields.length > 7
                                                ? taxFields[7]!.toDateController.text
                                                : "",
// // //tax list index 9
                                            "tax_challan_9": taxFields.length > 2
                                                ? taxFields[8]!.taxchallanamountController.text
                                                : "",

                                            "tax_challan_month_9":
                                            taxFields.length > 8
                                                ? taxFields[8]!.taxchallanmonthController.text
                                                : "",
                                            "tax_from_date_9":
                                            taxFields.length > 8
                                                ? taxFields[8]!.fromDateController.text
                                                : "",

                                            "tax_to_date_9":
                                            taxFields.length > 8
                                                ? taxFields[8]!.toDateController.text
                                                : "",
// // //tax list index 10
                                            "tax_challan_10": taxFields.length > 9
                                                ? taxFields[9]!.taxchallanamountController.text
                                                : "",

                                            "tax_challan_month_10":
                                            taxFields.length > 9
                                                ? taxFields[9]!.taxchallanmonthController.text
                                                : "",
                                            "tax_from_date_10":
                                            taxFields.length > 9
                                                ? taxFields[9]!.fromDateController.text
                                                : "",

                                            "tax_to_date_10":
                                            taxFields.length > 9
                                                ? taxFields[9]!.toDateController.text
                                                : "",
                                            // "tax_challan":
                                            //     taxChallanController.text,
                                            // "tax_challan_month":
                                            //     taxChallanMonthController.text,

                                            // sra list save
                                            // sra list save

                                            //sra list index 1
                                            "sr_no_if_any": sraList.isNotEmpty
                                                ? sraList[0]!.sraNoController.text
                                                : "",
                                            "sr_date": sraList.isNotEmpty
                                                ? sraList[0]!
                                                .sraDateController
                                                .text
                                                : "",
                                            "sr_product_name": sraList.isNotEmpty
                                                ? sraList[0]!
                                                .productnameController
                                                .text
                                                : "",
                                            "sr_no_of_packets": sraList.isNotEmpty
                                                ? sraList[0]!
                                                .packetnumberController
                                                .text
                                                : "",
                                            "sr_packet_rate": sraList.isNotEmpty
                                                ? sraList[0]!
                                                .packetrateController
                                                .text
                                                : "",
                                            "damaged_stock": sraList.isNotEmpty
                                                ? sraList[0]!
                                                .sraDamagedAmountController
                                                .text
                                                : "",

                                            //sra list index 2
                                            "sr_no_if_any_2": sraList.length > 1
                                                ? sraList[1]!.sraNoController.text
                                                : "",
                                            "sr_date_2": sraList.length > 1
                                                ? sraList[1]!
                                                .sraDateController
                                                .text
                                                : "",
                                            "sr_product_name_2":
                                            sraList.length > 1
                                                ? sraList[1]!
                                                .productnameController
                                                .text
                                                : "",
                                            "sr_no_of_packets_2":
                                            sraList.length > 1
                                                ? sraList[1]!
                                                .packetnumberController
                                                .text
                                                : "",
                                            "sr_packet_rate_2": sraList.length > 1
                                                ? sraList[1]!
                                                .packetrateController
                                                .text
                                                : "",
                                            "damaged_stock_2": sraList.length > 1
                                                ? sraList[1]!
                                                .sraDamagedAmountController
                                                .text
                                                : "",

                                            //sra list index 3
                                            "sr_no_if_any_3": sraList.length > 2
                                                ? sraList[2]!.sraNoController.text
                                                : "",
                                            "sr_date_3": sraList.length > 2
                                                ? sraList[2]!
                                                .sraDateController
                                                .text
                                                : "",
                                            "sr_product_name_3":
                                            sraList.length > 2
                                                ? sraList[2]!
                                                .productnameController
                                                .text
                                                : "",
                                            "sr_no_of_packets_3":
                                            sraList.length > 2
                                                ? sraList[2]!
                                                .packetnumberController
                                                .text
                                                : "",
                                            "sr_packet_rate_3": sraList.length > 2
                                                ? sraList[2]!
                                                .packetrateController
                                                .text
                                                : "",
                                            "damaged_stock_3": sraList.length > 2
                                                ? sraList[2]!
                                                .sraDamagedAmountController
                                                .text
                                                : "",

                                            //sra list index 4
                                            "sr_no_if_any_4": sraList.length > 3
                                                ? sraList[3]!.sraNoController.text
                                                : "",
                                            "sr_date_4": sraList.length > 3
                                                ? sraList[3]!
                                                .sraDateController
                                                .text
                                                : "",
                                            "sr_product_name_4":
                                            sraList.length > 3
                                                ? sraList[3]!
                                                .productnameController
                                                .text
                                                : "",
                                            "sr_no_of_packets_4":
                                            sraList.length > 3
                                                ? sraList[3]!
                                                .packetnumberController
                                                .text
                                                : "",
                                            "sr_packet_rate_4": sraList.length > 3
                                                ? sraList[3]!
                                                .packetrateController
                                                .text
                                                : "",
                                            "damaged_stock_4": sraList.length > 3
                                                ? sraList[3]!
                                                .sraDamagedAmountController
                                                .text
                                                : "",

                                            //sra list index 5
                                            "sr_no_if_any_5": sraList.length > 4
                                                ? sraList[4]!.sraNoController.text
                                                : "",
                                            "sr_date_5": sraList.length > 4
                                                ? sraList[4]!
                                                .sraDateController
                                                .text
                                                : "",
                                            "sr_product_name_5":
                                            sraList.length > 4
                                                ? sraList[4]!
                                                .productnameController
                                                .text
                                                : "",
                                            "sr_no_of_packets_5":
                                            sraList.length > 4
                                                ? sraList[4]!
                                                .packetnumberController
                                                .text
                                                : "",
                                            "sr_packet_rate_5": sraList.length > 4
                                                ? sraList[4]!
                                                .packetrateController
                                                .text
                                                : "",
                                            "damaged_stock_5": sraList.length > 4
                                                ? sraList[4]!
                                                .sraDamagedAmountController
                                                .text
                                                : "",

                                            //sra list index 6
                                            "sr_no_if_any_6": sraList.length > 5
                                                ? sraList[5]!.sraNoController.text
                                                : "",
                                            "sr_date_6": sraList.length > 5
                                                ? sraList[5]!
                                                .sraDateController
                                                .text
                                                : "",
                                            "sr_product_name_6":
                                            sraList.length > 5
                                                ? sraList[5]!
                                                .productnameController
                                                .text
                                                : "",
                                            "sr_no_of_packets_6":
                                            sraList.length > 5
                                                ? sraList[5]!
                                                .packetnumberController
                                                .text
                                                : "",
                                            "sr_packet_rate_6": sraList.length > 5
                                                ? sraList[5]!
                                                .packetrateController
                                                .text
                                                : "",
                                            "damaged_stock_6": sraList.length > 5
                                                ? sraList[5]!
                                                .sraDamagedAmountController
                                                .text
                                                : "",

                                            //sra list index 7
                                            "sr_no_if_any_7": sraList.length > 6
                                                ? sraList[6]!.sraNoController.text
                                                : "",
                                            "sr_date_7": sraList.length > 6
                                                ? sraList[6]!
                                                .sraDateController
                                                .text
                                                : "",
                                            "sr_product_name_7":
                                            sraList.length > 6
                                                ? sraList[6]!
                                                .productnameController
                                                .text
                                                : "",
                                            "sr_no_of_packets_7":
                                            sraList.length > 6
                                                ? sraList[6]!
                                                .packetnumberController
                                                .text
                                                : "",
                                            "sr_packet_rate_7": sraList.length > 6
                                                ? sraList[6]!
                                                .packetrateController
                                                .text
                                                : "",
                                            "damaged_stock_7": sraList.length > 6
                                                ? sraList[6]!
                                                .sraDamagedAmountController
                                                .text
                                                : "",

                                            //sra list index 8
                                            "sr_no_if_any_8": sraList.length > 7
                                                ? sraList[7]!.sraNoController.text
                                                : "",
                                            "sr_date_8": sraList.length > 7
                                                ? sraList[7]!
                                                .sraDateController
                                                .text
                                                : "",
                                            "sr_product_name_8":
                                            sraList.length > 7
                                                ? sraList[7]!
                                                .productnameController
                                                .text
                                                : "",
                                            "sr_no_of_packets_8":
                                            sraList.length > 7
                                                ? sraList[7]!
                                                .packetnumberController
                                                .text
                                                : "",
                                            "sr_packet_rate_8": sraList.length > 7
                                                ? sraList[7]!
                                                .packetrateController
                                                .text
                                                : "",
                                            "damaged_stock_8": sraList.length > 7
                                                ? sraList[7]!
                                                .sraDamagedAmountController
                                                .text
                                                : "",

                                            //sra list index 9
                                            "sr_no_if_any_9": sraList.length > 8
                                                ? sraList[8]!.sraNoController.text
                                                : "",
                                            "sr_date_9": sraList.length > 8
                                                ? sraList[8]!
                                                .sraDateController
                                                .text
                                                : "",
                                            "sr_product_name_9":
                                            sraList.length > 8
                                                ? sraList[8]!
                                                .productnameController
                                                .text
                                                : "",
                                            "sr_no_of_packets_9":
                                            sraList.length > 8
                                                ? sraList[8]!
                                                .packetnumberController
                                                .text
                                                : "",
                                            "sr_packet_rate_9": sraList.length > 8
                                                ? sraList[8]!
                                                .packetrateController
                                                .text
                                                : "",
                                            "damaged_stock_9": sraList.length > 8
                                                ? sraList[8]!
                                                .sraDamagedAmountController
                                                .text
                                                : "",

                                            //sra list index 10
                                            "sr_no_if_any_10": sraList.length > 9
                                                ? sraList[9]!.sraNoController.text
                                                : "",
                                            "sr_date_10": sraList.length > 9
                                                ? sraList[9]!
                                                .sraDateController
                                                .text
                                                : "",
                                            "sr_product_name_10":
                                            sraList.length > 9
                                                ? sraList[9]!
                                                .productnameController
                                                .text
                                                : "",
                                            "sr_no_of_packets_10":
                                            sraList.length > 9
                                                ? sraList[9]!
                                                .packetnumberController
                                                .text
                                                : "",
                                            "sr_packet_rate_10":
                                            sraList.length > 9
                                                ? sraList[9]!
                                                .packetrateController
                                                .text
                                                : "",
                                            "damaged_stock_10": sraList.length > 9
                                                ? sraList[9]!
                                                .sraDamagedAmountController
                                                .text
                                                : "",
//sra total amount

                                            "sra_total_amount":
                                            alltotalamountController.text,


                                            //sra#2 list index 1
                                            "sec_sr_no_if_any": SraItem2LIST.isNotEmpty
                                                ? SraItem2LIST[0]!.sraNoController.text
                                                : "",
                                            "sec_sr_date": SraItem2LIST.isNotEmpty
                                                ? SraItem2LIST[0]!
                                                .sraDateController
                                                .text
                                                : "",
                                            "sec_sr_product_name": SraItem2LIST.isNotEmpty && SraItem2LIST[0]?.selectedsra != null
                                                ? SraItem2LIST[0]!.selectedsra!.itemDesc.toString()
                                                : "",

                                            "sec_sr_no_of_packets": SraItem2LIST.isNotEmpty
                                                ? SraItem2LIST[0]!
                                                .packetnumberController
                                                .text
                                                : "",
                                            "sec_sr_packet_rate": SraItem2LIST.isNotEmpty
                                                ? SraItem2LIST[0]!
                                                .packetrateController
                                                .text
                                                : "",
                                            "sec_damaged_stock": SraItem2LIST.isNotEmpty
                                                ? SraItem2LIST[0]!
                                                .sraDamagedAmountController
                                                .text
                                                : "",

                                            //sra#2 list index 2
                                            "sec_sr_no_if_any_2": SraItem2LIST.length > 1
                                                ? SraItem2LIST[1]!.sraNoController.text
                                                : "",
                                            "sec_sr_date_2": SraItem2LIST.length > 1
                                                ? SraItem2LIST[1]!
                                                .sraDateController
                                                .text
                                                : "",
                                            "sec_sr_product_name_2": SraItem2LIST.length > 1 && SraItem2LIST[1]?.selectedsra != null
                                                ? SraItem2LIST[1]!.selectedsra!.itemDesc.toString()
                                                : "",

                                            "sec_sr_no_of_packets_2":
                                            SraItem2LIST.length > 1
                                                ? SraItem2LIST[1]!
                                                .packetnumberController
                                                .text
                                                : "",
                                            "sec_sr_packet_rate_2": SraItem2LIST.length > 1
                                                ? SraItem2LIST[1]!
                                                .packetrateController
                                                .text
                                                : "",
                                            "sec_damaged_stock_2": SraItem2LIST.length > 1
                                                ? SraItem2LIST[1]!
                                                .sraDamagedAmountController
                                                .text
                                                : "",

                                            //sra#2 list index 3
                                            "sec_sr_no_if_any_3": SraItem2LIST.length > 2
                                                ? SraItem2LIST[2]!.sraNoController.text
                                                : "",
                                            "sec_sr_date_3": SraItem2LIST.length > 2
                                                ? SraItem2LIST[2]!
                                                .sraDateController
                                                .text
                                                : "",
                                            "sec_sr_product_name_3": SraItem2LIST.length > 2 && SraItem2LIST[2]?.selectedsra != null
                                                ? SraItem2LIST[2]!.selectedsra!.itemDesc.toString()
                                                : "",

                                            "sec_sr_no_of_packets_3":
                                            SraItem2LIST.length > 2
                                                ? SraItem2LIST[2]!
                                                .packetnumberController
                                                .text
                                                : "",
                                            "sec_sr_packet_rate_3": SraItem2LIST.length > 2
                                                ? SraItem2LIST[2]!
                                                .packetrateController
                                                .text
                                                : "",
                                            "sec_damaged_stock_3": SraItem2LIST.length > 2
                                                ? SraItem2LIST[2]!
                                                .sraDamagedAmountController
                                                .text
                                                : "",

                                            //sra#2 list index 4
                                            "sec_sr_no_if_any_4": SraItem2LIST.length > 3
                                                ? SraItem2LIST[3]!.sraNoController.text
                                                : "",
                                            "sec_sr_date_4": SraItem2LIST.length > 3
                                                ? SraItem2LIST[3]!
                                                .sraDateController
                                                .text
                                                : "",
                                            "sec_sr_product_name_4": SraItem2LIST.length > 3 && SraItem2LIST[3]?.selectedsra != null
                                                ? SraItem2LIST[3]!.selectedsra!.itemDesc.toString()
                                                : "",

                                            "sec_sr_no_of_packets_4":
                                            SraItem2LIST.length > 3
                                                ? SraItem2LIST[3]!
                                                .packetnumberController
                                                .text
                                                : "",
                                            "sec_sr_packet_rate_4": SraItem2LIST.length > 3
                                                ? SraItem2LIST[3]!
                                                .packetrateController
                                                .text
                                                : "",
                                            "sec_damaged_stock_4": SraItem2LIST.length > 3
                                                ? SraItem2LIST[3]!
                                                .sraDamagedAmountController
                                                .text
                                                : "",

                                            //sra#2 list index 5
                                            "sec_sr_no_if_any_5": SraItem2LIST.length > 4
                                                ? SraItem2LIST[4]!.sraNoController.text
                                                : "",
                                            "sec_sr_date_5": SraItem2LIST.length > 4
                                                ? SraItem2LIST[4]!
                                                .sraDateController
                                                .text
                                                : "",
                                            "sec_sr_product_name_5": SraItem2LIST.length > 4 && SraItem2LIST[4]?.selectedsra != null
                                                ? SraItem2LIST[4]!.selectedsra!.itemDesc.toString()
                                                : "",

                                            "sec_sr_no_of_packets_5":
                                            SraItem2LIST.length > 4
                                                ? SraItem2LIST[4]!
                                                .packetnumberController
                                                .text
                                                : "",
                                            "sec_sr_packet_rate_5": SraItem2LIST.length > 4
                                                ? SraItem2LIST[4]!
                                                .packetrateController
                                                .text
                                                : "",
                                            "sec_damaged_stock_5": SraItem2LIST.length > 4
                                                ? SraItem2LIST[4]!
                                                .sraDamagedAmountController
                                                .text
                                                : "",

                                            //sra#2 list index 6
                                            "sec_sr_no_if_any_6": SraItem2LIST.length > 5
                                                ? SraItem2LIST[5]!.sraNoController.text
                                                : "",
                                            "sec_sr_date_6": SraItem2LIST.length > 5
                                                ? SraItem2LIST[5]!
                                                .sraDateController
                                                .text
                                                : "",
                                            "sec_sr_product_name_6": SraItem2LIST.length > 5 && SraItem2LIST[5]?.selectedsra != null
                                                ? SraItem2LIST[5]!.selectedsra!.itemDesc.toString()
                                                : "",

                                            "sec_sr_no_of_packets_6":
                                            SraItem2LIST.length > 5
                                                ? SraItem2LIST[5]!
                                                .packetnumberController
                                                .text
                                                : "",
                                            "sec_sr_packet_rate_6": SraItem2LIST.length > 5
                                                ? SraItem2LIST[5]!
                                                .packetrateController
                                                .text
                                                : "",
                                            "sec_damaged_stock_6": SraItem2LIST.length > 5
                                                ? SraItem2LIST[5]!
                                                .sraDamagedAmountController
                                                .text
                                                : "",

                                            //sra#2 list index 7
                                            "sec_sr_no_if_any_7": SraItem2LIST.length > 6
                                                ? SraItem2LIST[6]!.sraNoController.text
                                                : "",
                                            "sec_sr_date_7": SraItem2LIST.length > 6
                                                ? SraItem2LIST[6]!
                                                .sraDateController
                                                .text
                                                : "",
                                            "sec_sr_product_name_7": SraItem2LIST.length > 6 && SraItem2LIST[6]?.selectedsra != null
                                                ? SraItem2LIST[6]!.selectedsra!.itemDesc.toString()
                                                : "",

                                            "sec_sr_no_of_packets_7":
                                            SraItem2LIST.length > 6
                                                ? SraItem2LIST[6]!
                                                .packetnumberController
                                                .text
                                                : "",
                                            "sec_sr_packet_rate_7": SraItem2LIST.length > 6
                                                ? SraItem2LIST[6]!
                                                .packetrateController
                                                .text
                                                : "",
                                            "sec_damaged_stock_7": SraItem2LIST.length > 6
                                                ? SraItem2LIST[6]!
                                                .sraDamagedAmountController
                                                .text
                                                : "",

                                            //sra#2 list index 8
                                            "sec_sr_no_if_any_8": SraItem2LIST.length > 7
                                                ? SraItem2LIST[7]!.sraNoController.text
                                                : "",
                                            "sec_sr_date_8": SraItem2LIST.length > 7
                                                ? SraItem2LIST[7]!
                                                .sraDateController
                                                .text
                                                : "",
                                            "sec_sr_product_name_8": SraItem2LIST.length > 7 && SraItem2LIST[7]?.selectedsra != null
                                                ? SraItem2LIST[7]!.selectedsra!.itemDesc.toString()
                                                : "",

                                            "sec_sr_no_of_packets_8":
                                            SraItem2LIST.length > 7
                                                ? SraItem2LIST[7]!
                                                .packetnumberController
                                                .text
                                                : "",
                                            "sec_sr_packet_rate_8": SraItem2LIST.length > 7
                                                ? SraItem2LIST[7]!
                                                .packetrateController
                                                .text
                                                : "",
                                            "sec_damaged_stock_8": SraItem2LIST.length > 7
                                                ? SraItem2LIST[7]!
                                                .sraDamagedAmountController
                                                .text
                                                : "",

                                            //sra#2 list index 9
                                            "sec-sr_no_if_any_9": SraItem2LIST.length > 8
                                                ? SraItem2LIST[8]!.sraNoController.text
                                                : "",
                                            "sec_sr_date_9": SraItem2LIST.length > 8
                                                ? SraItem2LIST[8]!
                                                .sraDateController
                                                .text
                                                : "",
                                            "sec_sr_product_name_9": SraItem2LIST.length > 8 && SraItem2LIST[8]?.selectedsra != null
                                                ? SraItem2LIST[8]!.selectedsra!.itemDesc.toString()
                                                : "",

                                            "sec_sr_no_of_packets_9":
                                            SraItem2LIST.length > 8
                                                ? SraItem2LIST[8]!
                                                .packetnumberController
                                                .text
                                                : "",
                                            "sec_sr_packet_rate_9": SraItem2LIST.length > 8
                                                ? SraItem2LIST[8]!
                                                .packetrateController
                                                .text
                                                : "",
                                            "sec_damaged_stock_9": SraItem2LIST.length > 8
                                                ? SraItem2LIST[8]!
                                                .sraDamagedAmountController
                                                .text
                                                : "",

                                            //sra#2 list index 10
                                            "sec_sr_no_if_any_10": SraItem2LIST.length > 9
                                                ? SraItem2LIST[9]!.sraNoController.text
                                                : "",
                                            "sec_sr_date_10": SraItem2LIST.length > 9
                                                ? SraItem2LIST[9]!
                                                .sraDateController
                                                .text
                                                : "",
                                            "sec_sr_product_name_10": SraItem2LIST.length > 9 && SraItem2LIST[9]?.selectedsra != null
                                                ? SraItem2LIST[9]!.selectedsra!.itemDesc.toString()
                                                : "",

                                            "sec_sr_no_of_packets_10":
                                            SraItem2LIST.length > 9
                                                ? SraItem2LIST[9]!
                                                .packetnumberController
                                                .text
                                                : "",
                                            "sec_sr_packet_rate_10":
                                            SraItem2LIST.length > 9
                                                ? SraItem2LIST[9]!
                                                .packetrateController
                                                .text
                                                : "",
                                            "sec_damaged_stock_10": SraItem2LIST.length > 9
                                                ? SraItem2LIST[9]!
                                                .sraDamagedAmountController
                                                .text
                                                : "",
                                            //sra#2 total amount

                                            "sec_sra_total_amount":
                                            sra2alltotalamountController.text,

                                            // "sr_no": "15",
                                            "chk_amt": chequeList.isNotEmpty
                                                ? chequeList[0]!
                                                .chequeAmountController
                                                .text
                                                : "",
                                            "customer_status":
                                            statusController.text,
                                            "customer_behavior":
                                            customerBehaviourValue ?? "",
                                            // "curent_so": "15",
                                            //  "complaint_price": "545",
                                            // "auditor_remarks":
                                            //     auditorRemarksController.text,
                                            // "auditor_remarks": concatenatedRemarks ??
                                            //     (AORController.text.isNotEmpty
                                            //         ? AORController.text
                                            //         : ""),
                                            // "auditor_remarks": (concatenatedRemarks != null && concatenatedRemarks!.isNotEmpty)
                                            //     ? concatenatedRemarks!
                                            //     : (AORController.text.isNotEmpty
                                            //     ? AORController.text
                                            //     : ""),
                                            // Then in JSON, check for empty string instead of null:
                                            "auditor_remarks": concatenatedRemarks,
                                            "additional_remarks":AORController.text,
                                            "mr_no_if_any1": cashList.length > 2
                                                ? cashList[2]!
                                                .cashNoController
                                                .text
                                                : "",
                                            "mr_no_if_any2": cashList.length > 3
                                                ? cashList[3]!
                                                .cashNoController
                                                .text
                                                : "",
                                            "mr_no_if_any3": cashList.length > 4
                                                ? cashList[4]!
                                                .cashNoController
                                                .text
                                                : "",
                                            "mr_no_if_any4": cashList.length > 5
                                                ? cashList[5]!
                                                .cashNoController
                                                .text
                                                : "",
                                            "mr_no_if_any6": cashList.length > 6
                                                ? cashList[6]!
                                                .cashNoController
                                                .text
                                                : "",
                                            "mr_no_if_any7": cashList.length > 7
                                                ? cashList[7]!
                                                .cashNoController
                                                .text
                                                : "",
                                            "mr_no_if_any8": cashList.length > 8
                                                ? cashList[8]!
                                                .cashNoController
                                                .text
                                                : "",
                                            "mr_no_if_any9": cashList.length > 9
                                                ? cashList[9]!
                                                .cashNoController
                                                .text
                                                : "",
                                            "mr_no_if_any10": cashList.length > 10
                                                ? cashList[10]!
                                                .cashNoController
                                                .text
                                                : "",
                                            "mr_no_if_any11": cashList.length > 11
                                                ? cashList[11]!
                                                .cashNoController
                                                .text
                                                : "",
                                            // "mr_no_if_any12": cashList.length > 12
                                            // ? cashList[12]!
                                            //     .cashNoController
                                            //     .text
                                            // : "",
                                            "mr_amt2": cashList.length > 1
                                                ? cashList[1]!
                                                .cashAmountController
                                                .text
                                                : "",
                                            "mr_amt3": cashList.length > 2
                                                ? cashList[2]!
                                                .cashAmountController
                                                .text
                                                : "",
                                            "mr_amt4": cashList.length > 3
                                                ? cashList[3]!
                                                .cashAmountController
                                                .text
                                                : "",
                                            "mr_amt5": cashList.length > 4
                                                ? cashList[4]!
                                                .cashAmountController
                                                .text
                                                : "",
                                            "mr_amt6": cashList.length > 5
                                                ? cashList[5]!
                                                .cashAmountController
                                                .text
                                                : "",
                                            "mr_amt7": cashList.length > 6
                                                ? cashList[7]!
                                                .cashAmountController
                                                .text
                                                : "",
                                            "mr_amt8": cashList.length > 7
                                                ? cashList[7]!
                                                .cashAmountController
                                                .text
                                                : "",
                                            "mr_amt9": cashList.length > 8
                                                ? cashList[8]!
                                                .cashAmountController
                                                .text
                                                : "",
                                            "mr_amt10": cashList.length > 9
                                                ? cashList[9]!
                                                .cashAmountController
                                                .text
                                                : "",
                                            "mr_amt11": cashList.length > 10
                                                ? cashList[10]!
                                                .cashAmountController
                                                .text
                                                : "",
                                            "mr_amt12": cashList.length > 11
                                                ? cashList[11]!
                                                .cashAmountController
                                                .text
                                                : "",
                                            "check_no2": chequeList.length > 1
                                                ? chequeList[1]!
                                                .chequeNoController
                                                .text
                                                : "",
                                            "check_no3": chequeList.length > 2
                                                ? chequeList[2]!
                                                .chequeNoController
                                                .text
                                                : "",
                                            "check_no4": chequeList.length > 3
                                                ? chequeList[3]!
                                                .chequeNoController
                                                .text
                                                : "",
                                            "check_no5": chequeList.length > 4
                                                ? chequeList[4]!
                                                .chequeNoController
                                                .text
                                                : "",
                                            "check_no6": chequeList.length > 5
                                                ? chequeList[5]!
                                                .chequeNoController
                                                .text
                                                : "",
                                            "check_no7": chequeList.length > 6
                                                ? chequeList[6]!
                                                .chequeNoController
                                                .text
                                                : "",
                                            "check_no8": chequeList.length > 7
                                                ? chequeList[7]!
                                                .chequeNoController
                                                .text
                                                : "",
                                            "check_no9": chequeList.length > 8
                                                ? chequeList[8]!
                                                .chequeNoController
                                                .text
                                                : "",
                                            "check_no10": chequeList.length > 9
                                                ? chequeList[9]!
                                                .chequeNoController
                                                .text
                                                : "",
                                            "check_no11": chequeList.length > 10
                                                ? chequeList[10]!
                                                .chequeNoController
                                                .text
                                                : "",
                                            "check_no12": chequeList.length > 11
                                                ? chequeList[11]!
                                                .chequeNoController
                                                .text
                                                : "",
                                            "chk_amt2": chequeList.length > 1
                                                ? chequeList[1]!
                                                .chequeAmountController
                                                .text
                                                : "",
                                            "chk_amt3": chequeList.length > 2
                                                ? chequeList[2]!
                                                .chequeAmountController
                                                .text
                                                : "",
                                            "chk_amt4": chequeList.length > 3
                                                ? chequeList[3]!
                                                .chequeAmountController
                                                .text
                                                : "",
                                            "chk_amt5": chequeList.length > 4
                                                ? chequeList[4]!
                                                .chequeAmountController
                                                .text
                                                : "",
                                            "chk_amt6": chequeList.length > 5
                                                ? chequeList[5]!
                                                .chequeAmountController
                                                .text
                                                : "",
                                            "chk_amt7": chequeList.length > 6
                                                ? chequeList[6]!
                                                .chequeAmountController
                                                .text
                                                : "",
                                            "chk_amt8": chequeList.length > 7
                                                ? chequeList[7]!
                                                .chequeAmountController
                                                .text
                                                : "",
                                            "chk_amt9": chequeList.length > 8
                                                ? chequeList[8]!
                                                .chequeAmountController
                                                .text
                                                : "",
                                            "chk_amt10": chequeList.length > 9
                                                ? chequeList[9]!
                                                .chequeAmountController
                                                .text
                                                : "",
                                            "chk_amt11": chequeList.length > 10
                                                ? chequeList[10]!
                                                .chequeAmountController
                                                .text
                                                : "",
                                            "chk_amt12": chequeList.length > 11
                                                ? chequeList[11]!
                                                .chequeAmountController
                                                .text
                                                : "",
                                              "financial_critical":isfinCritical ?"y":"N",
                                              
                                               "non_financial_critical":isCritical ?"y":"N" ,

                                            "crt_ncrt": isCritical
                                                ? 'Critical'
                                                : 'Non-Critical',
                                            "stock_no_of_pkts":
                                            noOfPacketsController.text,
                                            "audior_visit":
                                            auditorVisitValue ?? "",

                                            //Promoter at shop yes name//
                                            "promoter_name":
                                            promoterNameController.text,
                                            "promoter_name_2":
                                            promoterNameController2.text,
                                            "promoter_name_3":
                                            promoterNameController3.text,

                                            //"prmt_shft_start": "start",
                                            //  "prmt_shft_end": "end",

                                            //Promoter at shop yes day off
                                            "prmt_day_off": dayOfValue ?? '',
                                            "prmt_day_off_2": dayOfValue2 ?? '',
                                            "prmt_day_off_3": dayOfValue3 ?? '',

                                            "auditor_visit":
                                            auditorVisitValue ?? "",
                                            "customer_type":
                                            "${customerTypes!.customerTypeValue}",
                                            "payment_terms":
                                            paymentTermsController.text,
                                            "credit_limit":
                                            creditLimitController.text,

                                            // "sr_no_if_any_2": sraList.length > 1
                                            //     ? sraList[1]!.sraNoController.text
                                            //     : "",

                                            //

                                            // "sr_date_2": sraList.length > 1
                                            //     ? sraList[1]!
                                            //         .sraDateController
                                            //         .text
                                            //     : "",

                                            // "damaged_stock_2": sraList.length > 1
                                            //     ? sraList[1]!
                                            //         .sraDamagedAmountController
                                            //         .text
                                            //     : "",

                                            "created_date":
                                            auditDateController.text,
                                            "post_date": cashList.isNotEmpty
                                                ? cashList[0]!
                                                .cashDateController
                                                .text
                                                : "",
                                            "post_date2": cashList.length > 1
                                                ? cashList[1]!
                                                .cashDateController
                                                .text
                                                : "",
                                            "post_date3": cashList.length > 2
                                                ? cashList[2]!
                                                .cashDateController
                                                .text
                                                : "",
                                            "post_date4": cashList.length > 3
                                                ? cashList[3]!
                                                .cashDateController
                                                .text
                                                : "",

                                            "post_date5": cashList.length > 4
                                                ? cashList[4]!
                                                .cashDateController
                                                .text
                                                : "",
                                            "post_date6": cashList.length > 5
                                                ? cashList[5]!
                                                .cashDateController
                                                .text
                                                : "",
                                            "post_date7": cashList.length > 6
                                                ? cashList[6]!
                                                .cashDateController
                                                .text
                                                : "",
                                            "post_date8": cashList.length > 7
                                                ? cashList[7]!
                                                .cashDateController
                                                .text
                                                : "",
                                            "post_date9": cashList.length > 8
                                                ? cashList[8]!
                                                .cashDateController
                                                .text
                                                : "",
                                            "post_date10": cashList.length > 9
                                                ? cashList[9]!
                                                .cashDateController
                                                .text
                                                : "",
                                            "post_date11": cashList.length > 10
                                                ? cashList[10]!
                                                .cashDateController
                                                .text
                                                : "",
                                            "post_date12": cashList.length > 11
                                                ? cashList[11]!
                                                .cashDateController
                                                .text
                                                : "",
                                            "check_date": chequeList.isNotEmpty
                                                ? chequeList[0]!
                                                .chequeDateController
                                                .text
                                                : "",
                                            "check_date2": chequeList.length > 1
                                                ? chequeList[1]!
                                                .chequeDateController
                                                .text
                                                : "",
                                            "check_date3": chequeList.length > 2
                                                ? chequeList[2]!
                                                .chequeDateController
                                                .text
                                                : "",
                                            "check_date4": chequeList.length > 3
                                                ? chequeList[3]!
                                                .chequeDateController
                                                .text
                                                : "",
                                            "check_date5": chequeList.length > 4
                                                ? chequeList[4]!
                                                .chequeDateController
                                                .text
                                                : "",
                                            "check_date6": chequeList.length > 5
                                                ? chequeList[5]!
                                                .chequeDateController
                                                .text
                                                : "",
                                            "check_date7": chequeList.length > 6
                                                ? chequeList[6]!
                                                .chequeDateController
                                                .text
                                                : "",
                                            "check_date8": chequeList.length > 7
                                                ? chequeList[7]!
                                                .chequeDateController
                                                .text
                                                : "",
                                            "check_date9": chequeList.length > 8
                                                ? chequeList[8]!
                                                .chequeDateController
                                                .text
                                                : "",
                                            "check_date10": chequeList.length > 9
                                                ? chequeList[9]!
                                                .chequeDateController
                                                .text
                                                : "",
                                            "check_date11": chequeList.length > 10
                                                ? chequeList[10]!
                                                .chequeDateController
                                                .text
                                                : "",
                                            "check_date12": chequeList.length > 11
                                                ? chequeList[11]!
                                                .chequeDateController
                                                .text
                                                : "",
                                            "chk_mr_date_1": chequeList.isNotEmpty
                                                ? chequeList[0]!
                                                .chequeMrDateController
                                                .text
                                                : "",
                                            "chk_mr_date_2": chequeList.length > 1
                                                ? chequeList[1]!
                                                .chequeMrDateController
                                                .text
                                                : "",
                                            "chk_mr_date_3": chequeList.length > 2
                                                ? chequeList[2]!
                                                .chequeMrDateController
                                                .text
                                                : "",
                                            "chk_mr_date_4": chequeList.length > 3
                                                ? chequeList[3]!
                                                .chequeMrDateController
                                                .text
                                                : "",
                                            "chk_mr_date_5": chequeList.length > 4
                                                ? chequeList[4]!
                                                .chequeMrDateController
                                                .text
                                                : "",
                                            "chk_mr_date_6": chequeList.length > 5
                                                ? chequeList[5]!
                                                .chequeMrDateController
                                                .text
                                                : "",
                                            "chk_mr_date_7": chequeList.length > 6
                                                ? chequeList[6]!
                                                .chequeMrDateController
                                                .text
                                                : "",
                                            "chk_mr_date_8": chequeList.length > 7
                                                ? chequeList[7]!
                                                .chequeMrDateController
                                                .text
                                                : "",
                                            "chk_mr_date_9": chequeList.length > 8
                                                ? chequeList[8]!
                                                .chequeMrDateController
                                                .text
                                                : "",
                                            "chk_mr_date_10":
                                            chequeList.length > 9
                                                ? chequeList[9]!
                                                .chequeMrDateController
                                                .text
                                                : "",
                                            "chk_mr_date_11":
                                            chequeList.length > 10
                                                ? chequeList[10]!
                                                .chequeMrDateController
                                                .text
                                                : "",
                                            "chk_mr_date_12":
                                            chequeList.length > 11
                                                ? chequeList[11]!
                                                .chequeMrDateController
                                                .text
                                                : "",

                                            //"excell": "1515",
                                            // "sales_team_remark":
                                            //     selectedRemark ?? "",
                                            // "sale_team_rem_date": "2024_02_04",
                                            // "sale_remark_date": "2024_02_04",
                                            // "updated_by": "155",
                                            // "updated_date": "2024_02_04",
                                            "chk_mr_no": chequeList.isNotEmpty
                                                ? chequeList[0]!
                                                .chequeMrNoController
                                                .text
                                                : "",
                                            "chk_mr_no2": chequeList.length > 1
                                                ? chequeList[1]!
                                                .chequeMrNoController
                                                .text
                                                : "",
                                            "chk_mr_no3": chequeList.length > 2
                                                ? chequeList[2]!
                                                .chequeMrNoController
                                                .text
                                                : "",
                                            "chk_mr_no4": chequeList.length > 3
                                                ? chequeList[3]!
                                                .chequeMrNoController
                                                .text
                                                : "",
                                            "chk_mr_no5": chequeList.length > 4
                                                ? chequeList[4]!
                                                .chequeMrNoController
                                                .text
                                                : "",
                                            "chk_mr_no6": chequeList.length > 5
                                                ? chequeList[5]!
                                                .chequeMrNoController
                                                .text
                                                : "",
                                            "chk_mr_no7": chequeList.length > 6
                                                ? chequeList[6]!
                                                .chequeMrNoController
                                                .text
                                                : "",
                                            "chk_mr_no8": chequeList.length > 7
                                                ? chequeList[7]!
                                                .chequeMrNoController
                                                .text
                                                : "",
                                            "chk_mr_no9": chequeList.length > 8
                                                ? chequeList[8]!
                                                .chequeMrNoController
                                                .text
                                                : "",
                                            "chk_mr_no10": chequeList.length > 9
                                                ? chequeList[9]!
                                                .chequeMrNoController
                                                .text
                                                : "",
                                            "chk_mr_no11": chequeList.length > 10
                                                ? chequeList[10]!
                                                .chequeMrNoController
                                                .text
                                                : "",
                                            "chk_mr_no12": chequeList.length > 11
                                                ? chequeList[11]!
                                                .chequeMrNoController
                                                .text
                                                : "",
                                            "cust_own_freezer":
                                            customerOwnedFreezerValue ?? '',
                                            "nuggets_270g_std":
                                            productResults[0] == "Y"
                                                ? "Y"
                                                : "N",
                                            "crispy_poppers_250g_std":
                                            productResults[1] == "Y"
                                                ? "Y"
                                                : "N",
                                            "seekh_kabab_540g_ep":
                                            productResults[2] == "Y"
                                                ? "Y"
                                                : "N",
                                            "zesty_fillet_550g_ep":
                                            productResults[3] == "Y"
                                                ? "Y"
                                                : "N",
                                            "chicorn_fries_760g_ep":
                                            productResults[4] == "Y"
                                                ? "Y"
                                                : "N",
                                            "crispy_burger_patty_500g_std":
                                            productResults[5] == "Y"
                                                ? "Y"
                                                : "N",
                                            "crispy_chicken_strips_600g_ep":
                                            productResults[6] == "Y"
                                                ? "Y"
                                                : "N",
                                            "chapli_kabab_296g_std":
                                            productResults[7] == "Y"
                                                ? "Y"
                                                : "N",
                                            "wingers_600g_ep":
                                            productResults[8] == "Y"
                                                ? "Y"
                                                : "N",
                                            "kofta_800g_ep":
                                            productResults[9] == "Y"
                                                ? "Y"
                                                : "N",
                                            "audit_status": "PREPARED",
                                            "current_lat":
                                            auditLatitude.toString(),
                                            "current_long":
                                            auditLongitude.toString(),
                                            //"current_lat":
                                            //     "${currentLatLng?.latitude}",
                                            // "current_long":
                                            //     "${currentLatLng?.longitude}",
                                            "f_bad_condition":
                                            fBadConditionValue ?? "",
                                            "f_good_condition":
                                            fGoodConditionValue ?? "",
                                            "surprise_audit": "N",
                                          };
                                          print("amount: '${surveyData["auditor_remarks"]}'");
                                          print("Survey data to pass json: ${jsonEncode(surveyData)}");
                                          retailId ??= await rac.postDbmsData(
                                              surveyData, context);
                                          await Future.delayed(
                                              const Duration(milliseconds: 2))
                                              .then((value) {
                                            if (retailId != null) {
                                              final imagesData = {
                                                "idd": 0,
                                                "front_side_pic": frontSide ?? "",
                                                "freezer_out_pic": freezerOutside ?? "",
                                                "freezer_inside_pic":freezerInside ?? "",
                                                "price_list_pic": priceList ?? "",
                                                "barcode_pic": barcode ?? "",
                                                "optional_1": extra1 ?? "",
                                                "optional_2": extra2 ?? "",
                                                "optional_3": extra3 ?? "",
                                                "optional_4": extra4 ?? "",
                                                "optional_5": extra5 ?? "",
                                                "optional_6": extra6 ?? "",
                                                "optional_7": extra7 ?? ""
                                                ,
                                                "signature":
                                                base64String.toString(),
                                              };
                                              print(
                                                  "Signature: ${_base64Controller.text}");
                                              print(
                                                  "retailing: ${retailId}");
                                              rac.imagePutPostData(
                                                  imagesData, context, retailId);
                                            }
                                          });
                                        } else {
                                          Fluttertoast.showToast(
                                              msg: "Please access your location");
                                        }
                                        setState(() {
                                          for (var product in selectedProducts) {
                                            product.isSelected = false;
                                          }
                                          selectedProducts.clear();
                                        });
                                        setState(() {});
                                      },
                                      icon: const Icon(Icons.save,
                                          color: ConstColors.black),
                                      name: "Save",
                                      colors: ConstColors.orange,
                                    );
                                  }),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          }),
    );
  }
  Widget buildTaxRow(int index) {
    return Column(
      children: [
        SizedBox(
          width: MediaQuery.of(context).size.width * 0.9,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              SizedBox(
                height: 55,
                width: MediaQuery.of(context).size.width * 0.44,
                child: ReusableTextField(
                  controllerField: taxFields[index]?.taxchallanamountController,
                  readonly: false,
                  label: "Challan Amount",
                  radiusValue: 4,
                  onChanged: (p0) {
                    damageStockController.text =
                        calculateTotalAmounttax().toString();
                    differenceController.text =
                        calculateDifferenceAmount().toString();
                    setState(() {});
                  },
                  keybord: TextInputType.number,
                ),
              ),
              SizedBox(
                height: 55,
                width: MediaQuery.of(context).size.width * 0.44,
                child: ReusableTextField(
                  controllerField: taxFields[index]?.taxchallanmonthController,
                  readonly: false,
                  label: "Tax Challan Month",
                  radiusValue: 4,
                  keybord: TextInputType.name,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 10),
        SizedBox(
          width: MediaQuery.of(context).size.width * 0.9,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              SizedBox(
                height: 55,
                width: MediaQuery.of(context).size.width * 0.44,
                child: ReusableTextField(
                  readonly: true,
                  label: "From Date",
                  radiusValue: 4,
                  controllerField: taxFields[index]?.fromDateController,
                  sufixicon: IconButton(
                    onPressed: () async {
                      taxFields[index]?.fromDateController.text =
                      await selectDate(
                          taxFields[index]!.fromDateController.text);
                    },
                    icon: const Icon(Icons.date_range),
                  ),
                ),
              ),
              SizedBox(
                height: 55,
                width: MediaQuery.of(context).size.width * 0.44,
                child: ReusableTextField(
                  readonly: true,
                  label: "To Date",
                  radiusValue: 4,
                  controllerField: taxFields[index]?.toDateController,
                  sufixicon: IconButton(
                    onPressed: () async {
                      taxFields[index]?.toDateController.text =
                      await selectDate(
                          taxFields[index]!.toDateController.text);
                      print("Selected date ${taxFields[index]?.toDateController.text}");
                    },
                    icon: const Icon(Icons.date_range),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget buildSraRow(int index) {
    return Column(
      children: [
        // SizedBox(
        //   width: MediaQuery.of(context).size.width * 0.9,
        //   child: Row(
        //     mainAxisAlignment: MainAxisAlignment.spaceBetween,
        //     children: [
        //
        //       SizedBox(
        //         height: 55,
        //         width: MediaQuery.of(context).size.width * 0.44,
        //         child: ReusableTextField(
        //           readonly: true,
        //           label: "Date",
        //           radiusValue: 4,
        //           controllerField: sraList[index]?.sraDateController,
        //           sufixicon: IconButton(
        //             onPressed: () async {
        //               sraList[index]?.sraDateController.text = await selectDate(
        //                   sraList[index]!.sraDateController.text);
        //             },
        //             icon: const Icon(Icons.date_range),
        //           ),
        //         ),
        //       ),
        //     ],
        //   ),
        // ),
        const SizedBox(height: 10),
        SizedBox(
          width: MediaQuery.of(context).size.width * 0.9,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              SizedBox(
                height: 55,
                width: MediaQuery.of(context).size.width * 0.44,
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: DropdownButtonHideUnderline(
                    child: SearchableDropdown<Products>.paginated(
                      hintText: const Text('Select Products'),
                      dropDownMaxHeight: 300, // Ensure dropdown height
                      margin: const EdgeInsets.all(15),
                      // Paginated request to fetch products
                      paginatedRequest: (index, String? searchKey) async {
                        // Fetch paginated products with the search query
                        final List<Products>? paginatedList = await context.read<ProductController>().getAllProducts(
                          offset: index * 10, // Example pagination
                          query: searchKey?.trim().toLowerCase(),
                        );

                        // Ensure the list is not null, otherwise return an empty list
                        if (paginatedList == null) return [];

                        return paginatedList.map<SearchableDropdownMenuItem<Products>>((Products e) {
                          return SearchableDropdownMenuItem<Products>(
                            value: e,
                            label: e.itemDesc ?? 'No Description',
                            child: Text(e.itemDesc ?? 'No Description'),
                          );
                        }).toList();
                      },
                      requestItemCount: 10, // Match this to your pagination size
                      onChanged: (Products? selectedProduct) {
                        if (selectedProduct != null) {
                          // Handle the selected product here (update your UI, controllers, etc.)
                          setState(() {
                            // You can update your model, form controllers, etc.
                            print("Selected Product: ${selectedProduct.itemDesc}");
                          });
                        }
                      },
                    ),
                  ),
                ),
              ),
              SizedBox(
                height: 55,
                width: MediaQuery.of(context).size.width * 0.44,
                child: ReusableTextField(
                  controllerField: sraList[index]?.packetnumberController,
                  readonly: false,
                  label: "No. of Packets",
                  radiusValue: 4,
                  keybord: TextInputType.number,
                  onChanged: (p0) {
                    damageStockController.text =
                        calculateTotalAmountSra().toString();
                    differenceController.text =
                        calculateDifferenceAmount().toString();
                    updateTotalAmount();
                    setState(() {});
                  },
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 10),
        SizedBox(
          width: MediaQuery.of(context).size.width * 0.9,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              SizedBox(
                height: 55,
                width: MediaQuery.of(context).size.width * 0.44,
                child: ReusableTextField(
                  controllerField: sraList[index]?.packetrateController,
                  readonly: false,
                  label: "Packet Rate",
                  radiusValue: 4,
                  keybord: TextInputType.number,
                  onChanged: (p0) {
                    damageStockController.text =
                        calculateTotalAmountSra().toString();
                    differenceController.text =
                        calculateDifferenceAmount().toString();
                    updateTotalAmount();
                    setState(() {});
                  },
                ),
              ),
              SizedBox(
                height: 55,
                width: MediaQuery.of(context).size.width * 0.44,
                child: ReusableTextField(
                  controllerField: sraList[index]?.sraDamagedAmountController,
                  readonly: true,
                  label: "Amount",
                  radiusValue: 4,
                  onChanged: (p0) {
                    damageStockController.text =
                        calculateTotalAmountSra().toString();
                    differenceController.text =
                        calculateDifferenceAmount().toString();
                    sraList[index]?.sraDamagedAmountController.text =
                        calculateTotalAmountSra().toString();
                    updateTotalAmount();
                    setState(() {});
                  },
                  keybord: TextInputType.number,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
  Widget buildSraRow1(int index) {
    return Column(
      children: [
        // SizedBox(
        //   width: MediaQuery.of(context).size.width * 0.9,
        //   child: Row(
        //     mainAxisAlignment: MainAxisAlignment.spaceBetween,
        //     children: [
        //
        //       SizedBox(
        //         height: 55,
        //         width: MediaQuery.of(context).size.width * 0.44,
        //         child: ReusableTextField(
        //           readonly: true,
        //           label: "Date",
        //           radiusValue: 4,
        //           controllerField: SraItem2LIST[index]?.sraDateController,
        //           sufixicon: IconButton(
        //             onPressed: () async {
        //               SraItem2LIST[index]?.sraDateController.text = await selectDate(
        //                   SraItem2LIST[index]!.sraDateController.text);
        //             },
        //             icon: const Icon(Icons.date_range),
        //           ),
        //         ),
        //       ),
        //     ],
        //   ),
        // ),
        const SizedBox(height: 10),
        SizedBox(
          width: MediaQuery.of(context).size.width * 0.9,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              SizedBox(
                height: 55,
                width: MediaQuery.of(context).size.width * 0.44,
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: DropdownButtonHideUnderline(
                    child: SearchableDropdown<Products>.paginated(
                      hintText: const Text('Select Products'),
                      dropDownMaxHeight: 300, // Ensure dropdown height
                      margin: const EdgeInsets.all(15),
                      // Paginated request to fetch products
                      paginatedRequest: (index, String? searchKey) async {
                        // Fetch paginated products with the search query
                        final List<Products>? paginatedList = await context.read<ProductController>().getAllProducts(
                          offset: index * 10, // Example pagination
                          query: searchKey?.trim().toLowerCase(),
                        );

                        // Ensure the list is not null, otherwise return an empty list
                        if (paginatedList == null) return [];

                        return paginatedList.map<SearchableDropdownMenuItem<Products>>((Products e) {
                          return SearchableDropdownMenuItem<Products>(
                            value: e,
                            label: e.itemDesc ?? 'No Description',
                            child: Text(e.itemDesc ?? 'No Description'),
                          );
                        }).toList();
                      },
                      requestItemCount: 10, // Match this to your pagination size
                      onChanged: (Products? selectedProduct) {
                        if (selectedProduct != null) {
                          // Handle the selected product here (update your UI, controllers, etc.)
                          setState(() {
                            // You can update your model, form controllers, etc.
                            print("Selected Product: ${selectedProduct.itemDesc}");
                          });
                        }
                      },
                    ),
                  ),
                ),
              ),
              SizedBox(
                height: 55,
                width: MediaQuery.of(context).size.width * 0.44,
                child: ReusableTextField(
                  controllerField: SraItem2LIST[index]?.packetnumberController,
                  readonly: false,
                  label: "No. of Packets",
                  radiusValue: 4,
                  keybord: TextInputType.number,
                  onChanged: (p0) {
                    setState(() {
                      damageStockController.text =
                          calculateTotalAmountSra2().toString();
                      differenceController.text =
                          calculateDifferenceAmount().toString();
                      updateTotalAmountforsra2();
                    });
                  },
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 10),
        SizedBox(
          width: MediaQuery.of(context).size.width * 0.9,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              SizedBox(
                height: 55,
                width: MediaQuery.of(context).size.width * 0.44,
                child: ReusableTextField(
                  controllerField: SraItem2LIST[index]?.packetrateController,
                  readonly: false,
                  label: "Packet Rate",
                  radiusValue: 4,
                  keybord: TextInputType.number,
                  onChanged: (p0) {
                    setState(() {
                      damageStockController.text =
                          calculateTotalAmountSra2().toString();
                      differenceController.text =
                          calculateDifferenceAmount().toString();
                      updateTotalAmountforsra2();
                    });
                  },
                ),
              ),
              SizedBox(
                height: 55,
                width: MediaQuery.of(context).size.width * 0.44,
                child: ReusableTextField(
                  controllerField: SraItem2LIST[index]?.sraDamagedAmountController,
                  readonly: true,
                  label: "Amount",
                  radiusValue: 4,
                  onChanged: (p0) {
                    setState(() {
                      damageStockController.text =
                          calculateTotalAmountSra2().toString();
                      differenceController.text =
                          calculateDifferenceAmount().toString();
                      SraItem2LIST[index]?.sraDamagedAmountController.text =
                          calculateTotalAmountSra2().toString();
                      updateTotalAmountforsra2();
                    });
                  },
                  keybord: TextInputType.number,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget buildCashRow(int index) {
    return Column(
      children: [
        SizedBox(
          width: MediaQuery.of(context).size.width * 0.9,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              SizedBox(
                height: 55,
                width: MediaQuery.of(context).size.width * 0.29,
                child: ReusableTextField(
                  controllerField: cashList[index]?.cashNoController,
                  readonly: false,
                  label: "MR NO#",
                  radiusValue: 4,
                  keybord: TextInputType.number,
                ),
              ),
              SizedBox(
                height: 55,
                width: MediaQuery.of(context).size.width * 0.29,
                child: ReusableTextField(
                  controllerField: cashList[index]?.cashAmountController,
                  readonly: false,
                  label: "Amount",
                  radiusValue: 4,
                  keybord: TextInputType.number,
                  onChanged: (p0) {
                    sumOfMRController.text =
                        calculateTotalAmountMr().toString();
                    differenceController.text =
                        calculateDifferenceAmount().toString();
                    setState(() {});
                  },
                ),
              ),
              SizedBox(
                width: MediaQuery.of(context).size.width * 0.29,
                height: 55,
                child: ReusableTextField(
                  readonly: true,
                  label: "Date",
                  radiusValue: 4,
                  controllerField: cashList[index]?.cashDateController,
                  sufixicon: IconButton(
                    onPressed: () async {
                      cashList[index]?.cashDateController.text =
                      await selectDate(
                          cashList[index]!.cashDateController.text);
                      print("${cashList[index]?.cashDateController.text}");
                    },
                    icon: const Icon(Icons.date_range),
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 10),
      ],
    );
  }

  Widget buildChequeRow(int index) {
    return Container(
      decoration: const BoxDecoration(
        border: Border(
          bottom: BorderSide(width: 1.5, color: Colors.grey),
          // top: BorderSide(width: 1.5, color: Colors.grey)
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.only(bottom: 10, top: 15),
        child: Column(
          children: [
            SizedBox(
              width: MediaQuery.of(context).size.width * 0.9,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  SizedBox(
                    width: MediaQuery.of(context).size.width * 0.44,
                    height: 55,
                    child: ReusableTextField(
                      controllerField: chequeList[index]!.chequeMrNoController,
                      readonly: false,
                      label: "MR NO#",
                      radiusValue: 4,
                      keybord: TextInputType.number,
                    ),
                  ),
                  SizedBox(
                    height: 55,
                    width: MediaQuery.of(context).size.width * 0.44,
                    child: ReusableTextField(
                      readonly: true,
                      label: "MR Date",
                      radiusValue: 4,
                      controllerField:
                      chequeList[index]!.chequeMrDateController,
                      sufixicon: IconButton(
                        onPressed: () async {
                          chequeList[index]!.chequeMrDateController.text =
                          await selectDate(chequeList[index]!
                              .chequeAmountController
                              .text);
                        },
                        icon: const Icon(Icons.date_range),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),
            SizedBox(
              width: MediaQuery.of(context).size.width * 0.9,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  SizedBox(
                    height: 55,
                    width: MediaQuery.of(context).size.width * 0.29,
                    child: ReusableTextField(
                      controllerField: chequeList[index]!.chequeNoController,
                      readonly: false,
                      label: "Cheque No",
                      radiusValue: 4,
                      keybord: TextInputType.number,
                    ),
                  ),
                  SizedBox(
                    height: 55,
                    width: MediaQuery.of(context).size.width * 0.29,
                    child: ReusableTextField(
                      controllerField:
                      chequeList[index]!.chequeAmountController,
                      readonly: false,
                      label: "Amount",
                      radiusValue: 4,
                      onChanged: (p0) {
                        sumOfMRController.text =
                            calculateTotalAmountMr().toString();
                        differenceController.text =
                            calculateDifferenceAmount().toString();
                        setState(() {});
                      },
                      keybord: TextInputType.number,
                    ),
                  ),
                  SizedBox(
                    height: 55,
                    width: MediaQuery.of(context).size.width * 0.29,
                    child: ReusableTextField(
                      readonly: true,
                      label: "Cheque Date",
                      radiusValue: 4,
                      controllerField: chequeList[index]!.chequeDateController,
                      sufixicon: IconButton(
                        onPressed: () async {
                          chequeList[index]!.chequeDateController.text =
                          await selectDate(chequeList[index]!
                              .chequeDateController.text);
                          print("${chequeList[index]!.chequeDateController.text}");
                        },
                        icon: const Icon(Icons.date_range),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),
          ],
        ),
      ),
    );
  }
}
