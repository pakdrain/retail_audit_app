import 'dart:convert';
import 'dart:io';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:keep_screen_on/keep_screen_on.dart';
import 'package:retail_audit_app/constants/constants.dart';
import 'package:retail_audit_app/models/survey_models.dart';
import 'package:retail_audit_app/ui/widgets/product.dart';
import 'package:retail_audit_app/ui/widgets/reuseable_buttons.dart';
import 'package:retail_audit_app/ui/widgets/reuseable_text_field.dart';
import 'package:provider/provider.dart';
import 'package:signature/signature.dart';
import '../../constants/dropdown_values.dart';
import '../../controller/Ar_customer_controller.dart';
import '../../controller/auditorremarks.dart';
import '../../controller/customerdetails_controller.dart';
import '../../controller/survey_controller.dart';
import '../../models/CustomerDetails_model.dart';
import '../../models/auditoremarks.dart';
import '../widgets/reuseable_dropdownbutton.dart';
import '../widgets/reuseble_conatiner.dart';

enum MrEnum { cash, cheque }

MrEnum? _mrType;

class EditSurveyForm extends StatefulWidget {
  final String? surveyReportId;
  EditSurveyForm({required this.surveyData, this.surveyReportId, super.key});
  SurveyData? surveyData;

  @override
  State<EditSurveyForm> createState() => _EditSurveyFormState();
}

// ignore: duplicate_ignore
class _EditSurveyFormState extends State<EditSurveyForm> {
  // late SignatureController _controller;
  // late TextEditingController _base64Controller; // Controller for TextField
  late SignatureController _controller;
  late TextEditingController _base64Controller; // Controller for TextField
  final Color _penColor = Colors.black;
  final double _penStrokeWidth = 5.0;
  @override
  void initState() {
    super.initState();
    _controller = SignatureController(
      penStrokeWidth: _penStrokeWidth,
      penColor: _penColor,
    );
    _base64Controller = TextEditingController();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      final provider =
      Provider.of<RetailAuditController>(context, listen: false);
      provider.getImagesData(reatilId: widget.surveyData?.retailId);
    });
    regionController.text = widget.surveyData?.regions.toString() ?? '';
    customerTypeController.text = widget.surveyData?.customerType ?? '';
    salesPersonNameController.text =
    '${widget.surveyData?.salePersons ?? ''} - ${widget.surveyData?.salesPersonName ?? ''}';
    customerNameController.text =
    '${widget.surveyData?.customer ?? ''} - ${widget.surveyData?.customerName ?? ''}';
    statusValue = widget.surveyData?.customerStatus ?? '';
    auditDateController.text = widget.surveyData?.createdDate != null
        ? DateFormat('dd-MM-yyyy')
        .format(DateTime.parse(widget.surveyData!.createdDate!))
        : '';
    cityController.text = widget.surveyData?.city ?? '';
    freezerRentController.text = widget.surveyData?.rent ?? '';
    closingBalanceController.text =
        (widget.surveyData?.customerBalance ?? '0').toString();
    differenceController.text = widget.surveyData?.difference.toString() ?? '';
    lastInvoiceAmountController.text =
        widget.surveyData?.lastInvoiceAmount.toString() ?? '';
    lastInvoiceDateController.text = widget.surveyData?.lastInvoiceDate != null
        ? DateFormat('dd-MM-yyyy').format(
        DateTime.parse(widget.surveyData!.lastInvoiceDate.toString()))
        : '';
    confirmedBalanceController.text = widget.surveyData?.confirmedBalance ?? '';
    lastReceivedAmountController.text =
        widget.surveyData?.lastRecievedAmount.toString() ?? '';
    lastReceivedDateController.text =
    widget.surveyData?.lastRecievedDate != null
        ? DateFormat('dd-MM-yyyy')
        .format(DateTime.parse(widget.surveyData!.lastRecievedDate!))
        : '';
    paymentTermsController.text = widget.surveyData?.paymentTerms ?? '';
    creditLimitController.text = widget.surveyData?.creditLimit ?? '0';
    taxChallanController.text =
        (widget.surveyData?.taxChallan ?? '').toString();
    taxChallanMonthController.text = widget.surveyData?.taxChallanMonth ?? '';
    freezerInERPController.text = widget.surveyData?.freezerQty ?? '';
    freezerQtyValue = widget.surveyData?.freezersPresent ?? "0";
    freezerPresentValue = widget.surveyData?.upperRaFrezerPrsnt ?? '';
    customerOwnedFreezerValue = widget.surveyData?.custOwnFreezer ?? '';
    freezerLocationValue = widget.surveyData?.freezerLocation ?? '';
    fBadConditionValue = widget.surveyData?.fBadCondition?.toString() ?? "";
    fGoodConditionValue = widget.surveyData?.fGoodCondition?.toString() ?? "";
    properlyStackedValue = widget.surveyData?.properyStacked ?? '';
    stockConditionValue = widget.surveyData?.expiredStock ?? '';
    priceListUpdatedValue = widget.surveyData?.priceListUpdated ?? '';
    productsAvailibiltyValue = widget.surveyData?.productsAvailibilty ?? '';
    noOfPacketsController.text =
        (widget.surveyData?.stockNoOfPkts ?? 0).toString();
    customerBehaviourValue = widget.surveyData?.customerBehavior ?? '';
    customerSatisfactionValue = (widget.surveyData?.customerSatisfactin ?? "");
    promotersAtShopValue = widget.surveyData?.promotersAtShop ?? '';
    // salesOfficerVisitsValue = widget.surveyData?.saleOfcrVisitsRglr ?? '';
    final rawValue = widget.surveyData?.saleOfcrVisitsRglr;
    print("Raw visit value: $rawValue");

    const visitMap = {
      "ONE WEEK": "ONCE A WEEK",
      "TWO WEEK": "TWICE IN WEEK",
      "THREE WEEK": "AFTER THREE WEEK",
      "FOUR WEEK": "AFTER FOUR WEEK",
    };

    salesOfficerVisitsValue = visitMap[rawValue] ?? rawValue ?? '';
    print("Sales Officer Visit Time: $salesOfficerVisitsValue");

    customerStatusValue = widget.surveyData?.customerRunAway ?? "";
    promoterNameController.text = widget.surveyData?.promoterName ?? '';
    dayOfValue = widget.surveyData?.prmtDayOff ?? '';
    auditorVisitValue = widget.surveyData?.auditorVisit ?? '';
    oldSoNameController.text = widget.surveyData?.oldSo ?? '';
    oldSoAmountController.text = widget.surveyData?.oldSoAmount ?? '';
    customerRemarksController.text = widget.surveyData?.remarks ?? '';
    auditorRemarksController.text = widget.surveyData?.auditorRemarks ?? '';
    salesTeamRemarksController.text = widget.surveyData?.salesTeamRemark ?? '';
    emailController.text = widget.surveyData?.email ?? '';
    whatsappController.text = widget.surveyData?.whatsappNo ?? '';
    isCritical = widget.surveyData?.crtNcrt == "Critical";
    locationController.text =
    '${widget.surveyData?.lat ?? ''}${widget.surveyData?.lon ?? ''} ';
    sra1NoController.text = widget.surveyData?.srNoIfAny ?? '';
    sra1DateController.text = widget.surveyData?.srDate != null
        ? DateFormat('dd-MM-yyyy')
        .format(DateTime.parse(widget.surveyData!.srDate!))
        : '';
    sra1AmountController.text = widget.surveyData?.damagedStock ?? '';
    sra2NoController.text = widget.surveyData?.srNoIfAny2 ?? '';
    sra2DateController.text = widget.surveyData?.srDate2 != null
        ? DateFormat('dd-MM-yyyy')
        .format(DateTime.parse(widget.surveyData!.srDate2!))
        : '';
    sra2AmountController.text = widget.surveyData?.damagedStock2 ?? '';
    sra3NoController.text = widget.surveyData?.srNoIfAny3 ?? '';
    sra3DateController.text = widget.surveyData?.srDate3 != null
        ? DateFormat('dd-MM-yyyy')
        .format(DateTime.parse(widget.surveyData!.srDate3!))
        : '';
    sra3AmountController.text = widget.surveyData?.damagedStock3 ?? '';
    sra4NoController.text = widget.surveyData?.srNoIfAny4 ?? '';
    sra4DateController.text = widget.surveyData?.srDate4 != null
        ? DateFormat('dd-MM-yyyy')
        .format(DateTime.parse(widget.surveyData!.srDate4!))
        : '';
    sra4AmountController.text = widget.surveyData?.damagedStock4 ?? '';
    sra4NoController.text = widget.surveyData?.srNoIfAny4 ?? '';
    sra4DateController.text = widget.surveyData?.srDate4 != null
        ? DateFormat('dd-MM-yyyy')
        .format(DateTime.parse(widget.surveyData!.srDate4!))
        : '';
    sra4AmountController.text = widget.surveyData?.damagedStock4 ?? '';

    cash1NoController.text = widget.surveyData?.mrNo ?? '';
    cash1DateController.text = widget.surveyData?.postDate != null
        ? DateFormat('dd-MM-yyyy')
        .format(DateTime.parse(widget.surveyData!.postDate!))
        : '';
    cash1AmountController.text = widget.surveyData?.amount ?? '';
    cash2NoController.text = widget.surveyData?.mrNoIfAny ?? '';
    cash2DateController.text = widget.surveyData?.postDate2 != null
        ? DateFormat('dd-MM-yyyy')
        .format(DateTime.parse(widget.surveyData!.postDate2!))
        : '';
    cash2AmountController.text = widget.surveyData?.mrAmt2 ?? '';
    cash3NoController.text = widget.surveyData?.mrNoIfAny2 ?? '';
    cash3DateController.text = widget.surveyData?.postDate3 != null
        ? DateFormat('dd-MM-yyyy')
        .format(DateTime.parse(widget.surveyData!.postDate3!))
        : '';
    cash3AmountController.text = widget.surveyData?.mrAmt3 ?? '';
    cash4NoController.text = widget.surveyData?.mrNoIfAny3 ?? '';
    cash4DateController.text = widget.surveyData?.postDate4 != null
        ? DateFormat('dd-MM-yyyy')
        .format(DateTime.parse(widget.surveyData!.postDate4!))
        : '';
    cash4AmountController.text = widget.surveyData?.mrAmt4 ?? '';

    cash5NoController.text = widget.surveyData?.mrNoIfAny4 ?? '';
    cash5DateController.text = widget.surveyData?.postDate5 != null
        ? DateFormat('dd-MM-yyyy')
        .format(DateTime.parse(widget.surveyData!.postDate5!))
        : '';
    cash5AmountController.text = widget.surveyData?.mrAmt5 ?? '';

    cash6NoController.text = widget.surveyData?.mrNoIfAny5 ?? '';
    cash6DateController.text = widget.surveyData?.postDate6 != null
        ? DateFormat('dd-MM-yyyy')
        .format(DateTime.parse(widget.surveyData!.postDate6!))
        : '';
    cash6AmountController.text = widget.surveyData?.mrAmt6 ?? '';

    cash7NoController.text = widget.surveyData?.mrNoIfAny6 ?? '';
    cash7DateController.text = widget.surveyData?.postDate7 != null
        ? DateFormat('dd-MM-yyyy')
        .format(DateTime.parse(widget.surveyData!.postDate7!))
        : '';
    cash7AmountController.text = widget.surveyData?.mrAmt7 ?? '';

    cash8NoController.text = widget.surveyData?.mrNoIfAny7 ?? '';
    cash8DateController.text = widget.surveyData?.postDate8 != null
        ? DateFormat('dd-MM-yyyy')
        .format(DateTime.parse(widget.surveyData!.postDate8!))
        : '';
    cash8AmountController.text = widget.surveyData?.mrAmt8 ?? '';

    cash9NoController.text = widget.surveyData?.mrNoIfAny8 ?? '';
    cash9DateController.text = widget.surveyData?.postDate9 != null
        ? DateFormat('dd-MM-yyyy')
        .format(DateTime.parse(widget.surveyData!.postDate9!))
        : '';
    cash9AmountController.text = widget.surveyData?.mrAmt9 ?? '';

    cash10NoController.text = widget.surveyData?.mrNoIfAny9 ?? '';
    cash9DateController.text = widget.surveyData?.postDate9 != null
        ? DateFormat('dd-MM-yyyy')
        .format(DateTime.parse(widget.surveyData!.postDate9!))
        : '';
    cash10AmountController.text = widget.surveyData?.mrAmt9 ?? '';

    cash11NoController.text = widget.surveyData?.mrNoIfAny10 ?? '';
    cash11DateController.text = widget.surveyData?.postDate11 != null
        ? DateFormat('dd-MM-yyyy')
        .format(DateTime.parse(widget.surveyData!.postDate11!))
        : '';
    cash11AmountController.text = widget.surveyData?.mrAmt11 ?? '';

    cash12NoController.text = widget.surveyData?.mrNoIfAny11 ?? '';
    cash12DateController.text = widget.surveyData?.postDate12 != null
        ? DateFormat('dd-MM-yyyy')
        .format(DateTime.parse(widget.surveyData!.postDate12!))
        : '';
    cash12AmountController.text = widget.surveyData?.mrAmt12 ?? '';

    cheque1AmountController.text = widget.surveyData?.chkAmt ?? '';
    cheque1NoController.text = widget.surveyData?.checkNo ?? '';
    cheque1DateController.text = widget.surveyData?.checkDate != null
        ? DateFormat('dd-MM-yyyy')
        .format(DateTime.parse(widget.surveyData!.checkDate!))
        : '';
    cheque5MrNoController.text = (widget.surveyData?.chkMrNo ?? 0).toString();
    cheque1MrDateController.text = widget.surveyData?.chkMrDate1 != null
        ? DateFormat('dd-MM-yyyy')
        .format(DateTime.parse(widget.surveyData!.chkMrDate1!))
        : '';
    cheque2AmountController.text = widget.surveyData?.chkAmt2 ?? '';
    cheque2NoController.text = widget.surveyData?.checkNo2 ?? '';
    cheque2DateController.text = widget.surveyData?.checkDate2 != null
        ? DateFormat('dd-MM-yyyy')
        .format(DateTime.parse(widget.surveyData!.checkDate2!))
        : '';
    cheque5MrNoController.text = (widget.surveyData?.chkMrNo2 ?? 0).toString();
    cheque2MrDateController.text = widget.surveyData?.chkMrDate2 != null
        ? DateFormat('dd-MM-yyyy')
        .format(DateTime.parse(widget.surveyData!.chkMrDate2!))
        : '';
    cheque3AmountController.text = widget.surveyData?.chkAmt3 ?? '';
    cheque3NoController.text = widget.surveyData?.checkNo3 ?? '';
    cheque3DateController.text = widget.surveyData?.checkDate3 != null
        ? DateFormat('dd-MM-yyyy')
        .format(DateTime.parse(widget.surveyData!.checkDate3!))
        : '';
    cheque5MrNoController.text = (widget.surveyData?.chkMrNo3 ?? 0).toString();
    cheque3MrDateController.text = widget.surveyData?.chkMrDate3 != null
        ? DateFormat('dd-MM-yyyy')
        .format(DateTime.parse(widget.surveyData!.chkMrDate3!))
        : '';
    cheque4AmountController.text = widget.surveyData?.chkAmt4 ?? '';
    cheque4NoController.text = widget.surveyData?.checkNo4 ?? '';
    cheque4DateController.text = widget.surveyData?.checkDate4 != null
        ? DateFormat('dd-MM-yyyy')
        .format(DateTime.parse(widget.surveyData!.checkDate4!))
        : '';
    cheque5MrNoController.text = (widget.surveyData?.chkMrNo4 ?? 0).toString();
    cheque4MrDateController.text = widget.surveyData?.chkMrDate4 != null
        ? DateFormat('dd-MM-yyyy')
        .format(DateTime.parse(widget.surveyData!.chkMrDate4!))
        : '';
    cheque5AmountController.text = widget.surveyData?.chkAmt5 ?? '';
    cheque5NoController.text = widget.surveyData?.checkNo5 ?? '';
    cheque5DateController.text = widget.surveyData?.checkDate5 != null
        ? DateFormat('dd-MM-yyyy')
        .format(DateTime.parse(widget.surveyData!.checkDate5!))
        : '';
    cheque5MrNoController.text = (widget.surveyData?.chkMrNo5 ?? 0).toString();
    cheque5MrDateController.text = widget.surveyData?.chkMrDate5 != null
        ? DateFormat('dd-MM-yyyy')
        .format(DateTime.parse(widget.surveyData!.chkMrDate5!))
        : '';
    cheque6AmountController.text = widget.surveyData?.chkAmt6 ?? '';
    cheque6NoController.text = widget.surveyData?.checkNo6 ?? '';
    cheque6DateController.text = widget.surveyData?.checkDate6 != null
        ? DateFormat('dd-MM-yyyy')
        .format(DateTime.parse(widget.surveyData!.checkDate6!))
        : '';
    cheque6MrNoController.text = (widget.surveyData?.chkMrNo6 ?? 0).toString();
    cheque6MrDateController.text = widget.surveyData?.chkMrDate6 != null
        ? DateFormat('dd-MM-yyyy')
        .format(DateTime.parse(widget.surveyData!.chkMrDate6!))
        : '';
    cheque7AmountController.text = widget.surveyData?.chkAmt7 ?? '';
    cheque7NoController.text = widget.surveyData?.checkNo7 ?? '';
    cheque7DateController.text = widget.surveyData?.checkDate7 != null
        ? DateFormat('dd-MM-yyyy')
        .format(DateTime.parse(widget.surveyData!.checkDate7!))
        : '';
    cheque7MrNoController.text = (widget.surveyData?.chkMrNo7 ?? 0).toString();
    cheque7MrDateController.text = widget.surveyData?.chkMrDate7 != null
        ? DateFormat('dd-MM-yyyy')
        .format(DateTime.parse(widget.surveyData!.chkMrDate7!))
        : '';
    cheque8AmountController.text = widget.surveyData?.chkAmt8 ?? '';
    cheque8NoController.text = widget.surveyData?.checkNo8 ?? '';
    cheque8DateController.text = widget.surveyData?.checkDate8 != null
        ? DateFormat('dd-MM-yyyy')
        .format(DateTime.parse(widget.surveyData!.checkDate8!))
        : '';
    cheque8MrNoController.text = (widget.surveyData?.chkMrNo8 ?? 0).toString();
    cheque8MrDateController.text = widget.surveyData?.chkMrDate8 != null
        ? DateFormat('dd-MM-yyyy')
        .format(DateTime.parse(widget.surveyData!.chkMrDate8!))
        : '';
    cheque9AmountController.text = widget.surveyData?.chkAmt9 ?? '';
    cheque9NoController.text = widget.surveyData?.checkNo9 ?? '';
    cheque9DateController.text = widget.surveyData?.checkDate9 != null
        ? DateFormat('dd-MM-yyyy')
        .format(DateTime.parse(widget.surveyData!.checkDate9!))
        : '';
    cheque9MrNoController.text = (widget.surveyData?.chkMrNo9 ?? 0).toString();
    cheque9MrDateController.text = widget.surveyData?.chkMrDate9 != null
        ? DateFormat('dd-MM-yyyy')
        .format(DateTime.parse(widget.surveyData!.chkMrDate9!))
        : '';
    cheque10AmountController.text = widget.surveyData?.chkAmt10 ?? '';
    cheque10NoController.text = widget.surveyData?.checkNo10 ?? '';
    cheque10DateController.text = widget.surveyData?.checkDate10 != null
        ? DateFormat('dd-MM-yyyy')
        .format(DateTime.parse(widget.surveyData!.checkDate10!))
        : '';
    cheque10MrNoController.text =
        (widget.surveyData?.chkMrNo10 ?? 0).toString();
    cheque10MrDateController.text = widget.surveyData?.chkMrDate10 != null
        ? DateFormat('dd-MM-yyyy')
        .format(DateTime.parse(widget.surveyData!.chkMrDate10!))
        : '';
    cheque11AmountController.text = widget.surveyData?.chkAmt11 ?? '';
    cheque11NoController.text = widget.surveyData?.checkNo11 ?? '';
    cheque11DateController.text = widget.surveyData?.checkDate11 != null
        ? DateFormat('dd-MM-yyyy')
        .format(DateTime.parse(widget.surveyData!.checkDate11!))
        : '';
    cheque11MrNoController.text =
        (widget.surveyData?.chkMrNo11 ?? 0).toString();
    cheque11MrDateController.text = widget.surveyData?.chkMrDate11 != null
        ? DateFormat('dd-MM-yyyy')
        .format(DateTime.parse(widget.surveyData!.chkMrDate11!))
        : '';
    cheque12AmountController.text = widget.surveyData?.chkAmt12 ?? '';
    cheque12NoController.text = widget.surveyData?.checkNo12 ?? '';
    cheque12DateController.text = widget.surveyData?.checkDate12 != null
        ? DateFormat('dd-MM-yyyy')
        .format(DateTime.parse(widget.surveyData!.checkDate12!))
        : '';
    cheque12MrNoController.text =
        (widget.surveyData?.chkMrNo12 ?? 0).toString();
    cheque12MrDateController.text = widget.surveyData?.chkMrDate12 != null
        ? DateFormat('dd-MM-yyyy')
        .format(DateTime.parse(widget.surveyData!.chkMrDate12!))
        : '';
    nuggets = widget.surveyData?.nuggets270gStd == "Y";
    crispyPoppers = widget.surveyData?.crispyPoppers250gStd == "Y";
    seekhKabab = widget.surveyData?.seekhKabab540gEp == "Y";
    zestyFillet = widget.surveyData?.zestyFillet550gEp == "Y";
    chiconFries = widget.surveyData?.chicornFries760gEp == "Y";
    crispyBurgerP = widget.surveyData?.crispyBurgerPatty500gStd == "Y";
    crispyChickenS = widget.surveyData?.crispyChickenStrips600gEp == "Y";
    chapliKabab = widget.surveyData?.chapliKabab296gStd == "Y";
    wingers = widget.surveyData?.wingers600gEp == "Y";
    kofta = widget.surveyData?.kofta800gEp == "Y";
    _loadRemarks();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      //final provider =
      Provider.of<CustomersDetailsController>(context, listen: false)
          .getCustomerDetailData();
      //selectedCustomer = provider.arCustomersList.first;
    });
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      Provider.of<RetailAuditController>(context, listen: false)
          .getSurveyData();
    });
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      //final provider =
      Provider.of<ArCustomersController>(context, listen: false)
          .getCustomerData();

      //selectedCustomer = provider.arCustomersList.first;
    });
    KeepScreenOn.turnOn(withAllowLockWhileScreenOn: true);

  }

  final TextEditingController mrsum = TextEditingController();
  String? selectedSalesPerson1;

  List<String> formattedRemarks = [];
  List<TaxItems> taxFields = [];
  List<Remarks> auditorRemarksList = [];
  String? selectedRemark;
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



  Future<void> _deleteImage(int index) async {
    Provider.of<RetailAuditController>(context, listen: false)
        .deleteImageData(index);

    setState(() {});
  }



  void onChangedDifference() {
    List<TextEditingController> controllers = [
      sra1AmountController,
      sra2AmountController,
      sra3AmountController,
      sra4AmountController,
      sra5AmountController,
      sra6AmountController,
      sra7AmountController,
      sra8AmountController,
      sra9AmountController,
      sra10AmountController,
      cash1AmountController,
      cash2AmountController,
      cash3AmountController,
      cash4AmountController,
      cash5AmountController,
      cash6AmountController,
      cash7AmountController,
      cash8AmountController,
      cash9AmountController,
      cash10AmountController,
      cash11AmountController,
      cash12AmountController,
      cheque1AmountController,
      cheque2AmountController,
      cheque3AmountController,
      cheque4AmountController,
      cheque5AmountController,
      cheque6AmountController,
      cheque7AmountController,
      cheque8AmountController,
      cheque9AmountController,
      cheque10AmountController,
      cheque11AmountController,
      cheque12AmountController,
      confirmedBalanceController,
      tax1challanamountController,
      tax2challanamountController,
      tax3challanamountController,
      tax4challanamountController,
      tax5challanamountController,
      tax6challanamountController,
      tax7challanamountController,
      tax8challanamountController,
      tax9challanamountController,
      tax10challanamountController,
      closingBalanceController,
    ];

    var totalAmount = calculateDifferenceAmount(controllers).toString();
    differenceController.text = totalAmount;

    print("difference :::${differenceController.text}");

    setState(() {}); // Refresh UI
  }

  CustomerDetails? customerDetails;


  int calculateDifferenceAmount(List<TextEditingController> controllers) {
    int differenceTotalAmount = 0;
    int closingBalance = 0;

    try {
      // Loop through controllers from index 0 to 44 (first 45 controllers)
      for (int i = 0; i < 45; i++) {
        if (controllers[i].text.isNotEmpty) {
          differenceTotalAmount += int.tryParse(controllers[i].text) ?? 0;
        }
      }
    } catch (e) {
      debugPrint("Error in differenceTotalAmount calculation: $e");
    }

    try {
      // Handle closing balance separately (controller at index 45)
      if (controllers.length > 45 && controllers[45].text.isNotEmpty) {
        closingBalance = int.tryParse(controllers[45].text) ?? 0;
      }
    } catch (e) {
      debugPrint("Error in closingBalance calculation: $e");
    }

    int differ = closingBalance - differenceTotalAmount;
    debugPrint("differenceTotalAmount: $differenceTotalAmount");
    debugPrint("closingBalance: $closingBalance");
    debugPrint("Final Difference: $differ");

    return differ;
  }

  void onChangedCallback() {
    var totalAmount = calculateTotalAmountMr(
      cash1AmountController,
      cash2AmountController,
      cash3AmountController,
      cash4AmountController,
      cash5AmountController,
      cash6AmountController,
      cash7AmountController,
      cash8AmountController,
      cash9AmountController,
      cash10AmountController,
      cash11AmountController,
      cash12AmountController,
      cheque1AmountController,
      cheque2AmountController,
      cheque3AmountController,
      cheque4AmountController,
      cheque5AmountController,
      cheque6AmountController,
      cheque7AmountController,
      cheque8AmountController,
      cheque9AmountController,
      cheque10AmountController,
      cheque11AmountController,
      cheque12AmountController,
    ).toString();
    sumOfMRController.text = totalAmount;
    setState(() {});
  }

  int calculateTotalAmountMr(
      TextEditingController controller1,
      TextEditingController controller2,
      TextEditingController controller3,
      TextEditingController controller4,
      TextEditingController controller5,
      TextEditingController controller6,
      TextEditingController controller7,
      TextEditingController controller8,
      TextEditingController controller9,
      TextEditingController controller10,
      TextEditingController controller11,
      TextEditingController controller12,
      TextEditingController controller13,
      TextEditingController controller14,
      TextEditingController controller15,
      TextEditingController controller16,
      TextEditingController controller17,
      TextEditingController controller18,
      TextEditingController controller19,
      TextEditingController controller20,
      TextEditingController controller21,
      TextEditingController controller22,
      TextEditingController controller23,
      TextEditingController controller24,
      ) {
    int mrTotalAmount = 0;
    try {
      mrTotalAmount +=
      controller1.text.isNotEmpty ? int.parse(controller1.text) : 0;

      mrTotalAmount +=
      controller2.text.isNotEmpty ? int.parse(controller2.text) : 0;

      mrTotalAmount +=
      controller3.text.isNotEmpty ? int.parse(controller3.text) : 0;

      mrTotalAmount +=
      controller4.text.isNotEmpty ? int.parse(controller4.text) : 0;
      mrTotalAmount +=
      controller5.text.isNotEmpty ? int.parse(controller5.text) : 0;
      mrTotalAmount +=
      controller6.text.isNotEmpty ? int.parse(controller6.text) : 0;
      mrTotalAmount +=
      controller7.text.isNotEmpty ? int.parse(controller7.text) : 0;
      mrTotalAmount +=
      controller8.text.isNotEmpty ? int.parse(controller8.text) : 0;
      mrTotalAmount +=
      controller9.text.isNotEmpty ? int.parse(controller9.text) : 0;
      mrTotalAmount +=
      controller10.text.isNotEmpty ? int.parse(controller10.text) : 0;
      mrTotalAmount +=
      controller11.text.isNotEmpty ? int.parse(controller11.text) : 0;
      mrTotalAmount +=
      controller12.text.isNotEmpty ? int.parse(controller12.text) : 0;
      mrTotalAmount +=
      controller13.text.isNotEmpty ? int.parse(controller13.text) : 0;
      mrTotalAmount +=
      controller14.text.isNotEmpty ? int.parse(controller14.text) : 0;
      mrTotalAmount +=
      controller15.text.isNotEmpty ? int.parse(controller15.text) : 0;
      mrTotalAmount +=
      controller16.text.isNotEmpty ? int.parse(controller16.text) : 0;
      mrTotalAmount +=
      controller17.text.isNotEmpty ? int.parse(controller17.text) : 0;
      mrTotalAmount +=
      controller18.text.isNotEmpty ? int.parse(controller18.text) : 0;
      mrTotalAmount +=
      controller19.text.isNotEmpty ? int.parse(controller19.text) : 0;
      mrTotalAmount +=
      controller20.text.isNotEmpty ? int.parse(controller20.text) : 0;
      mrTotalAmount +=
      controller21.text.isNotEmpty ? int.parse(controller21.text) : 0;
      mrTotalAmount +=
      controller22.text.isNotEmpty ? int.parse(controller22.text) : 0;
      mrTotalAmount +=
      controller23.text.isNotEmpty ? int.parse(controller23.text) : 0;
      mrTotalAmount +=
      controller24.text.isNotEmpty ? int.parse(controller24.text) : 0;
    } catch (e) {
      debugPrint("$e");
    }

    return mrTotalAmount;
  }


  void calculateAllPacketRates() {
    int totalAmount = 0;

    try {
      sra1AmountController.text = (int.parse(
          srapacketrate1Controller.text.isNotEmpty
              ? srapacketrate1Controller.text
              : '0') *
          int.parse(srapacketnumber1Controller.text.isNotEmpty
              ? srapacketnumber1Controller.text
              : '0'))
          .toString();
      totalAmount += int.parse(sra1AmountController.text);

      sra2AmountController.text = (int.parse(
          srapacketrate2Controller.text.isNotEmpty
              ? srapacketrate2Controller.text
              : '0') *
          int.parse(srapacketnumber2Controller.text.isNotEmpty
              ? srapacketnumber2Controller.text
              : '0'))
          .toString();
      totalAmount += int.parse(sra2AmountController.text);

      sra3AmountController.text = (int.parse(
          srapacketrate3Controller.text.isNotEmpty
              ? srapacketrate3Controller.text
              : '0') *
          int.parse(srapacketnumber3Controller.text.isNotEmpty
              ? srapacketnumber3Controller.text
              : '0'))
          .toString();
      totalAmount += int.parse(sra3AmountController.text);

      sra4AmountController.text = (int.parse(
          srapacketrate4Controller.text.isNotEmpty
              ? srapacketrate4Controller.text
              : '0') *
          int.parse(srapacketnumber4Controller.text.isNotEmpty
              ? srapacketnumber4Controller.text
              : '0'))
          .toString();
      totalAmount += int.parse(sra4AmountController.text);

      sra5AmountController.text = (int.parse(
          srapacketrate5Controller.text.isNotEmpty
              ? srapacketrate5Controller.text
              : '0') *
          int.parse(srapacketnumber5Controller.text.isNotEmpty
              ? srapacketnumber5Controller.text
              : '0'))
          .toString();
      totalAmount += int.parse(sra5AmountController.text);

      sra6AmountController.text = (int.parse(
          srapacketrate6Controller.text.isNotEmpty
              ? srapacketrate6Controller.text
              : '0') *
          int.parse(srapacketnumber6Controller.text.isNotEmpty
              ? srapacketnumber6Controller.text
              : '0'))
          .toString();
      totalAmount += int.parse(sra6AmountController.text);

      sra7AmountController.text = (int.parse(
          srapacketrate7Controller.text.isNotEmpty
              ? srapacketrate7Controller.text
              : '0') *
          int.parse(srapacketnumber7Controller.text.isNotEmpty
              ? srapacketnumber7Controller.text
              : '0'))
          .toString();
      totalAmount += int.parse(sra7AmountController.text);

      sra8AmountController.text = (int.parse(
          srapacketrate8Controller.text.isNotEmpty
              ? srapacketrate8Controller.text
              : '0') *
          int.parse(srapacketnumber8Controller.text.isNotEmpty
              ? srapacketnumber8Controller.text
              : '0'))
          .toString();
      totalAmount += int.parse(sra8AmountController.text);

      sra9AmountController.text = (int.parse(
          srapacketrate9Controller.text.isNotEmpty
              ? srapacketrate9Controller.text
              : '0') *
          int.parse(srapacketnumber9Controller.text.isNotEmpty
              ? srapacketnumber9Controller.text
              : '0'))
          .toString();
      totalAmount += int.parse(sra9AmountController.text);

      sra10AmountController.text = (int.parse(
          srapacketrate10Controller.text.isNotEmpty
              ? srapacketrate10Controller.text
              : '0') *
          int.parse(srapacketnumber10Controller.text.isNotEmpty
              ? srapacketnumber10Controller.text
              : '0'))
          .toString();
      totalAmount += int.parse(sra10AmountController.text);

      // **Total Amount ko allTotalAmountController me set karna**
      alltotalamountController.text = totalAmount.toString();
      damageStockController.text = totalAmount.toString();
      // differenceController.text = (-totalAmount).toString();
    } catch (e) {
      debugPrint("Error: $e");
    }
  }

  bool shouldHideSizedBox() {
    return customerTypeController.text == "FS" &&
        freezerInERPController.text == "0";
  }

  String generateResultString(List<Product> selectedProducts) {
    String result = "";
    for (var product in selectedProducts) {
      result += product.isSelected ? "Y" : "N";
    }
    return result;
  }

  List<String> productResults = List.filled(products.length, "");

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
  List<Product> selectedProducts = [];
  bool isSubmitPressed = false;
  String? customerTypeValue;
  String? freezerQtyValue;
  String? customerStatusValue;
  String? customerBehaviourValue;
  String? customerSatisfactionValue;
  String? promotersAtShopValue;
  String? salesOfficerVisitsValue;
  String? auditorVisitValue;
  // String? dayOfValue;
  String? dayOfValue;
  String? dayOfValue2;
  String? dayOfValue3;
  String? freezerPresentValue;
  String? customerOwnedFreezerValue;
  String? freezerLocationValue;
  String? fBadConditionValue;
  String? fGoodConditionValue;
  String? properlyStackedValue;
  String? stockConditionValue;
  String? priceListUpdatedValue;
  String? statusValue;
  String? productsAvailibiltyValue;
  bool freezerQtySelected = false;
  bool selectPromoterAtshop = false;
  bool selectCustomOnFreezer = false;
  String? email;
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
  bool isCritical = false;
  bool location = false;
  bool showFirstContainer = false;
  bool showSecondContainer = false;
  bool availableStockVisible = false;
  bool isBuildSraVisible = false;
  bool isBuildTaxVisible = false;

  bool isBuildCashVisible = false;
  bool isBuildChkVisible = false;
  bool nuggets = false;
  bool crispyPoppers = false;
  bool seekhKabab = false;
  bool zestyFillet = false;
  bool chiconFries = false;
  bool crispyBurgerP = false;
  bool crispyChickenS = false;
  bool wingers = false;
  bool kofta = false;
  bool chapliKabab = false;

  List<File?> compressedImageFiles = [];
  List<String?> base64Strings = [];
  bool isMrCashSelected = false;
  bool isMrChequeSelected = false;

  ConstValues constValue = ConstValues();
  // CompressImage compressImage = CompressImage();
  final damagedStockController = TextEditingController();
  final regionController = TextEditingController();
  final customerTypeController = TextEditingController();
  final salesPersonNameController = TextEditingController();
  final customerNameController = TextEditingController();
  final auditDateController = TextEditingController();
  final confirmedBalanceController = TextEditingController();
  final damageStockController = TextEditingController();
  final sumOfMRController = TextEditingController();
  final differenceController = TextEditingController();
  final noOfPacketsController = TextEditingController();
  final oldSoNameController = TextEditingController();
  final promoterNameController = TextEditingController();
  final promoterName2Controller = TextEditingController();
  final promoterName3Controller = TextEditingController();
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
  final taxChallanController = TextEditingController();
  final taxChallanMonthController = TextEditingController();
  final freezerInERPController = TextEditingController();
  final sra1NoController = TextEditingController();
  final sra5NoController = TextEditingController();
  final sra6NoController = TextEditingController();
  final sra7NoController = TextEditingController();
  final sra8NoController = TextEditingController();
  final sra9NoController = TextEditingController();
  final sra10NoController = TextEditingController();
  final sra1DateController = TextEditingController();
  final tax1challanamountController = TextEditingController();
  final tax2challanamountController = TextEditingController();
  final tax3challanamountController = TextEditingController();
  final tax4challanamountController = TextEditingController();
  final tax5challanamountController = TextEditingController();
  final tax6challanamountController = TextEditingController();
  final tax7challanamountController = TextEditingController();
  final tax8challanamountController = TextEditingController();
  final tax9challanamountController = TextEditingController();
  final tax10challanamountController = TextEditingController();
  final taxchallanmonth1Controller = TextEditingController();
  final taxchallanmonth2Controller = TextEditingController();
  final taxchallanmonth3Controller = TextEditingController();
  final taxchallanmonth4Controller = TextEditingController();
  final taxchallanmonth5Controller = TextEditingController();
  final taxchallanmonth6Controller = TextEditingController();
  final taxchallanmonth7Controller = TextEditingController();
  final taxchallanmonth8Controller = TextEditingController();
  final taxchallanmonth9Controller = TextEditingController();
  final taxchallanmonth10Controller = TextEditingController();

  final tax1toDateController = TextEditingController();
  final tax2toDateController = TextEditingController();
  final tax3toDateController = TextEditingController();
  final tax4toDateController = TextEditingController();
  final tax5toDateController = TextEditingController();
  final tax6toDateController = TextEditingController();
  final tax7toDateController = TextEditingController();
  final tax8toDateController = TextEditingController();
  final tax9toDateController = TextEditingController();
  final tax10toDateController = TextEditingController();
  final tax1fromDateController = TextEditingController();
  final tax2fromDateController = TextEditingController();
  final tax3fromDateController = TextEditingController();
  final tax4fromDateController = TextEditingController();
  final tax5fromDateController = TextEditingController();
  final tax6fromDateController = TextEditingController();
  final tax7fromDateController = TextEditingController();
  final tax8fromDateController = TextEditingController();
  final tax9fromDateController = TextEditingController();
  final tax10fromDateController = TextEditingController();

  final sra5DateController = TextEditingController();
  final sra6DateController = TextEditingController();
  final sra7DateController = TextEditingController();
  final sra8DateController = TextEditingController();
  final sra9DateController = TextEditingController();
  final sra10DateController = TextEditingController();
  final sra1AmountController = TextEditingController();
  final sra5AmountController = TextEditingController();
  final sra6AmountController = TextEditingController();
  final sra7AmountController = TextEditingController();
  final sra8AmountController = TextEditingController();
  final sra9AmountController = TextEditingController();
  final sra10AmountController = TextEditingController();
  final alltotalamountController = TextEditingController();

  final sra2NoController = TextEditingController();
  final sra2DateController = TextEditingController();
  final sra2AmountController = TextEditingController();
  final sra3NoController = TextEditingController();
  final sra3DateController = TextEditingController();
  final sra3AmountController = TextEditingController();
  final sra4NoController = TextEditingController();
  final sra4DateController = TextEditingController();
  final sra4AmountController = TextEditingController();
  final sraproductname1Controller = TextEditingController();
  final sraproductname2Controller = TextEditingController();
  final sraproductname3Controller = TextEditingController();
  final sraproductname4Controller = TextEditingController();
  final sraproductname5Controller = TextEditingController();
  final sraproductname6Controller = TextEditingController();
  final sraproductname7Controller = TextEditingController();
  final sraproductname8Controller = TextEditingController();
  final sraproductname9Controller = TextEditingController();
  final sraproductname10Controller = TextEditingController();
  final srapacketnumber1Controller = TextEditingController();
  final srapacketnumber2Controller = TextEditingController();
  final srapacketnumber3Controller = TextEditingController();
  final srapacketnumber4Controller = TextEditingController();
  final srapacketnumber5Controller = TextEditingController();
  final srapacketnumber6Controller = TextEditingController();
  final srapacketnumber7Controller = TextEditingController();
  final srapacketnumber8Controller = TextEditingController();
  final srapacketnumber9Controller = TextEditingController();
  final srapacketnumber10Controller = TextEditingController();
  final srapacketrate1Controller = TextEditingController();
  final srapacketrate2Controller = TextEditingController();
  final srapacketrate3Controller = TextEditingController();
  final srapacketrate4Controller = TextEditingController();
  final srapacketrate5Controller = TextEditingController();
  final srapacketrate6Controller = TextEditingController();
  final srapacketrate7Controller = TextEditingController();
  final srapacketrate8Controller = TextEditingController();
  final srapacketrate9Controller = TextEditingController();
  final srapacketrate10Controller = TextEditingController();

  final cash1NoController = TextEditingController();
  final cash1AmountController = TextEditingController();
  final cash1DateController = TextEditingController();
  final cash2NoController = TextEditingController();
  final cash2AmountController = TextEditingController();
  final cash2DateController = TextEditingController();
  final cash3NoController = TextEditingController();
  final cash3AmountController = TextEditingController();
  final cash3DateController = TextEditingController();
  final cash4NoController = TextEditingController();
  final cash4AmountController = TextEditingController();
  final cash4DateController = TextEditingController();
  final cash5NoController = TextEditingController();
  final cash5AmountController = TextEditingController();
  final cash5DateController = TextEditingController();
  final cash6NoController = TextEditingController();
  final cash6AmountController = TextEditingController();
  final cash6DateController = TextEditingController();
  final cash7NoController = TextEditingController();
  final cash7AmountController = TextEditingController();
  final cash7DateController = TextEditingController();
  final cash8NoController = TextEditingController();
  final cash8AmountController = TextEditingController();
  final cash8DateController = TextEditingController();
  final cash9NoController = TextEditingController();
  final cash9AmountController = TextEditingController();
  final cash9DateController = TextEditingController();
  final cash10NoController = TextEditingController();
  final cash10AmountController = TextEditingController();
  final cash10DateController = TextEditingController();
  final cash11NoController = TextEditingController();
  final cash11AmountController = TextEditingController();
  final cash11DateController = TextEditingController();
  final cash12NoController = TextEditingController();
  final cash12AmountController = TextEditingController();
  final cash12DateController = TextEditingController();
  final cheque1AmountController = TextEditingController();
  final cheque1NoController = TextEditingController();
  final cheque1DateController = TextEditingController();
  final cheque1MrNoController = TextEditingController();
  final cheque1MrDateController = TextEditingController();
  final cheque2AmountController = TextEditingController();
  final cheque2NoController = TextEditingController();
  final cheque2DateController = TextEditingController();
  final cheque2MrNoController = TextEditingController();
  final cheque2MrDateController = TextEditingController();
  final cheque3AmountController = TextEditingController();
  final cheque3NoController = TextEditingController();
  final cheque3DateController = TextEditingController();
  final cheque3MrNoController = TextEditingController();
  final cheque3MrDateController = TextEditingController();
  final cheque4AmountController = TextEditingController();
  final cheque4NoController = TextEditingController();
  final cheque4DateController = TextEditingController();
  final cheque4MrNoController = TextEditingController();
  final cheque4MrDateController = TextEditingController();
  final cheque5AmountController = TextEditingController();
  final cheque5NoController = TextEditingController();
  final cheque5DateController = TextEditingController();
  final cheque6AmountController = TextEditingController();
  final cheque6NoController = TextEditingController();
  final cheque6DateController = TextEditingController();
  final cheque7AmountController = TextEditingController();
  final cheque7NoController = TextEditingController();
  final cheque7DateController = TextEditingController();
  final cheque8AmountController = TextEditingController();
  final cheque8NoController = TextEditingController();
  final cheque8DateController = TextEditingController();
  final cheque9AmountController = TextEditingController();
  final cheque9NoController = TextEditingController();
  final cheque9DateController = TextEditingController();
  final cheque10AmountController = TextEditingController();
  final cheque10NoController = TextEditingController();
  final cheque10DateController = TextEditingController();
  final cheque11AmountController = TextEditingController();
  final cheque11NoController = TextEditingController();
  final cheque11DateController = TextEditingController();
  final cheque12AmountController = TextEditingController();
  final cheque12NoController = TextEditingController();
  final cheque12DateController = TextEditingController();

  final cheque5MrNoController = TextEditingController();
  final cheque5MrDateController = TextEditingController();
  final cheque6MrNoController = TextEditingController();
  final cheque6MrDateController = TextEditingController();
  final cheque7MrNoController = TextEditingController();
  final cheque7MrDateController = TextEditingController();
  final cheque8MrNoController = TextEditingController();
  final cheque8MrDateController = TextEditingController();
  final cheque9MrNoController = TextEditingController();
  final cheque9MrDateController = TextEditingController();
  final cheque10MrNoController = TextEditingController();
  final cheque10MrDateController = TextEditingController();
  final cheque11MrNoController = TextEditingController();
  final cheque11MrDateController = TextEditingController();
  final cheque12MrNoController = TextEditingController();
  final cheque12MrDateController = TextEditingController();

  @override
  void dispose() {
    super.dispose();
    damagedStockController.dispose();
    regionController.dispose();
    customerTypeController.dispose();
    salesPersonNameController.dispose();
    customerNameController.dispose();
    auditDateController.dispose();
    confirmedBalanceController.dispose();
    damageStockController.dispose();
    sumOfMRController.dispose();
    differenceController.dispose();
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
    taxChallanController.dispose();
    taxChallanMonthController.dispose();
    freezerInERPController.dispose();
    sra1NoController.dispose();
    sra1DateController.dispose();
    sra1AmountController.dispose();
    sra2NoController.dispose();
    sra2DateController.dispose();
    sra2AmountController.dispose();
    sra3NoController.dispose();
    sra3DateController.dispose();
    sra3AmountController.dispose();
    sra4NoController.dispose();
    sra4DateController.dispose();
    sra4AmountController.dispose();
    cash1NoController.dispose();
    cash1DateController.dispose();
    cash1AmountController.dispose();
    cash2NoController.dispose();
    cash2DateController.dispose();
    cash2AmountController.dispose();
    cash3NoController.dispose();
    cash3DateController.dispose();
    cash3AmountController.dispose();
    cash4NoController.dispose();
    cash4DateController.dispose();
    cash4AmountController.dispose();
    cash5NoController.dispose();
    cash5DateController.dispose();
    cash5AmountController.dispose();
    cheque1AmountController.dispose();
    cheque1NoController.dispose();
    cheque1DateController.dispose();
    cheque1MrNoController.dispose();
    cheque1MrDateController.dispose();
    cheque2AmountController.dispose();
    cheque2NoController.dispose();
    cheque2DateController.dispose();
    cheque2MrNoController.dispose();
    cheque2MrDateController.dispose();
    cheque3AmountController.dispose();
    cheque3NoController.dispose();
    cheque3DateController.dispose();
    cheque3MrNoController.dispose();
    cheque3MrDateController.dispose();
    cheque4AmountController.dispose();
    cheque4NoController.dispose();
    cheque4DateController.dispose();
    cheque4MrNoController.dispose();
    cheque4MrDateController.dispose();
    cheque5AmountController.dispose();
    cheque5NoController.dispose();
    cheque5DateController.dispose();
    cheque5MrNoController.dispose();
    cheque5MrDateController.dispose();
    cheque5AmountController.dispose();
    cheque6NoController.dispose();
    cheque6DateController.dispose();
    cheque6MrNoController.dispose();
    cheque6MrDateController.dispose();
    cheque7AmountController.dispose();
    cheque7NoController.dispose();
    cheque7DateController.dispose();
    cheque7MrNoController.dispose();
    cheque7MrDateController.dispose();
    cheque8AmountController.dispose();
    cheque8NoController.dispose();
    cheque8DateController.dispose();
    cheque8MrNoController.dispose();
    cheque8MrDateController.dispose();
    cheque9AmountController.dispose();
    cheque9NoController.dispose();
    cheque9DateController.dispose();
    cheque9MrNoController.dispose();
    cheque9MrDateController.dispose();
    cheque10AmountController.dispose();
    cheque10NoController.dispose();
    cheque10DateController.dispose();
    cheque10MrNoController.dispose();
    cheque10MrDateController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    var theme = Theme.of(context);
    final size = MediaQuery.of(context).size;
    List<String> parts = locationController.text.split(',');
    String latPart = parts.isNotEmpty ? parts[0].trim() : '';
    String lonPart = parts.length > 1 ? parts[1].trim() : '';
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 40,
        leading: IconButton(
            onPressed: () {
              Navigator.pop(context);
            },
            icon: const Icon(
              Icons.arrow_back_ios_new_outlined,
              size: 15,
            )),
        automaticallyImplyLeading: false,
        backgroundColor: ConstColors.greenColor,
        elevation: 0.0,
        iconTheme: const IconThemeData(color: Colors.white),
        title: const Text("Edit Survey Form",
            style: TextStyle(
                color: ConstColors.white,
                fontFamily: 'avenirMedium',
                fontSize: 16,
                fontWeight: FontWeight.w700)),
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
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(15.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          ResuableContainer(title: "Customer Information"),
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
                                    controllerField: regionController,
                                    readonly: true,
                                    label: "Region Name",
                                    //hintText: data?.regions.toString(),
                                    radiusValue: 4.0,
                                  ),
                                ),
                                SizedBox(
                                  height: 55,
                                  width: size.width * 0.44,
                                  child: ReusableTextField(
                                    controllerField: customerTypeController,
                                    readonly: true,
                                    label: "Customer Type",
                                    radiusValue: 4.0,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 10),
                          SizedBox(
                            height: 55,
                            width: size.width * 0.9,
                            child: ReusableTextField(
                              controllerField: salesPersonNameController,
                              readonly: true,
                              label: "Sales Person Name",
                              radiusValue: 4.0,
                            ),
                          ),
                          const SizedBox(height: 10),
                          SizedBox(
                            height: 55,
                            width: size.width * 0.9,
                            child: ReusableTextField(
                              controllerField: customerNameController,
                              readonly: true,
                              label: "Customer Name",
                              radiusValue: 4.0,
                            ),
                          ),
                          const SizedBox(height: 12),
                          SizedBox(
                            width: size.width * 0.9,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceAround,
                              children: [
                                SizedBox(
                                  height: 55,
                                  width: size.width * 0.44,
                                  child: ReusableDropDownField(
                                    dropDownValue: statusValue,
                                    dropDownList: constValue.status,
                                    label: "Status",
                                    onChange: (value) {
                                      statusValue = value!;
                                      setState(() {});
                                    },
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
                            height: 55,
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
                                // if (customerDetails != null)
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
                                onChanged: (p0) {
                                  onChangedDifference();
                                  setState(() {});
                                },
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
                      padding: const EdgeInsets.only(top: 10, right: 15, left: 15),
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
                                    onChanged: (p0) {
                                      onChangedDifference();
                                      setState(() {});
                                    },
                                  ),
                                ),
                                SizedBox(
                                  height: 55,
                                  width: size.width * 0.44,
                                  child: ReusableTextField(
                                    controllerField: sumOfMRController,
                                    readonly: true,
                                    maxvalue: 1,
                                    radiusValue: 4.0,
                                    label: "Sum Of MR",
                                  ),
                                ),
                              ],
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
                                    controllerField: damageStockController,
                                    readonly: true,
                                    radiusValue: 6.0,
                                    keybord: TextInputType.number,
                                    maxvalue: 1,
                                    //label: "Damaged Stock Amount",
                                    label: "D/R Stock Amount",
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
                                    onChanged: (value) {
                                      onChangedDifference();
                                      // differenceController.text =
                                      //     (calculateDifferenceAmount).toString();
                                    },
                                  ),
                                ),
                              ],
                            ),
                          ),

                          const SizedBox(height: 15),
                          Column(
                            children: [
                              Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    ElevatedButton(
                                        style: ElevatedButton.styleFrom(
                                          shape: RoundedRectangleBorder(
                                              borderRadius:
                                              BorderRadius.circular(8)),
                                          side: BorderSide(
                                              color: isBuildTaxVisible
                                                  ? ConstColors.yellowColor
                                                  : ConstColors.white,
                                              width: 3),
                                          backgroundColor: isBuildTaxVisible
                                              ? ConstColors.white
                                              : ConstColors
                                              .yellowColor, // Background color
                                        ),
                                        onPressed: () {
                                          setState(() {
                                            isBuildTaxVisible = !isBuildTaxVisible;
                                            isBuildCashVisible = false;
                                            isBuildChkVisible =
                                            false; // Toggle the visibility
                                          });
                                        },
                                        child: const Text("TAX",
                                            style: TextStyle(
                                                fontFamily: 'avenirMedium',
                                                fontSize: 20,
                                                color: ConstColors.black))),
                                  ]),
                            ],
                          ),
                          const SizedBox(height: 10),
                          Visibility(
                            visible: isBuildTaxVisible,
                            child: buildTax(),
                          ),



                          const SizedBox(height: 15),
                          // SRA,chek,cash
                          Column(
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  ElevatedButton(
                                      style: ElevatedButton.styleFrom(
                                        shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(8)),
                                        side: BorderSide(
                                            color: isBuildSraVisible
                                                ? ConstColors.yellowColor
                                                : ConstColors.white,
                                            width: 3),
                                        backgroundColor: isBuildSraVisible
                                            ? ConstColors.white
                                            : ConstColors
                                            .yellowColor, // Background color
                                      ),
                                      onPressed: () {
                                        setState(() {
                                          isBuildSraVisible = !isBuildSraVisible;
                                          isBuildCashVisible = false;
                                          isBuildChkVisible =
                                          false; // Toggle the visibility
                                        });
                                      },
                                      child: const Text("SRA",
                                          style: TextStyle(
                                              fontFamily: 'avenirMedium',
                                              fontSize: 20,
                                              color: ConstColors.black))),
                                  // SizedBox(
                                  //   width: 2,
                                  // ),
                                  ElevatedButton(
                                      style: ElevatedButton.styleFrom(
                                        shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(8)),
                                        side: BorderSide(
                                            color: isBuildCashVisible
                                                ? ConstColors.yellowColor
                                                : ConstColors.white,
                                            width: 3),
                                        backgroundColor: isBuildCashVisible
                                            ? ConstColors.white
                                            : ConstColors
                                            .yellowColor, // Background color
                                      ),
                                      onPressed: () {
                                        setState(() {
                                          isBuildCashVisible = !isBuildCashVisible;
                                          isBuildSraVisible = false;
                                          isBuildChkVisible =
                                          false; // Toggle the visibility
                                        });
                                      },
                                      child: const Text("Cash",
                                          style: TextStyle(
                                              fontSize: 20,
                                              fontFamily: 'avenirMedium',
                                              color: ConstColors.black))),
                                  SizedBox(
                                    width: 120, // Adjust the width as needed
                                    child: ElevatedButton(
                                      style: ElevatedButton.styleFrom(
                                        shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(8)),
                                        side: BorderSide(
                                          color: isBuildChkVisible
                                              ? ConstColors.yellowColor
                                              : ConstColors.white,
                                          width: 3,
                                        ),
                                        backgroundColor: isBuildChkVisible
                                            ? ConstColors.white
                                            : ConstColors.yellowColor,
                                      ),
                                      onPressed: () {
                                        setState(() {
                                          isBuildChkVisible = !isBuildChkVisible;
                                          isBuildCashVisible = false;
                                          isBuildSraVisible = false;
                                        });
                                      },
                                      child: const Text(
                                        "Cheque",
                                        style: TextStyle(
                                          fontSize: 20,
                                          fontFamily: 'avenirMedium',
                                          color: ConstColors.black,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 10),
                              Visibility(
                                visible: isBuildSraVisible,
                                child: buildSra(),
                              ),
                              const SizedBox(height: 10),
                              Visibility(
                                visible: isBuildCashVisible,
                                child: buildCash(),
                              ),
                              const SizedBox(height: 10),
                              Visibility(
                                visible: isBuildChkVisible,
                                child: buildCheque(),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    // // Freezer Information
                    if (!shouldHideSizedBox())
                      Padding(
                        padding: const EdgeInsets.only(top: 0, left: 15, right: 15),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            ResuableContainer(title: "Freezer Information"),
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
                                  freezerQtyValue = newvalue!;
                                  if (customerOwnedFreezerValue == "NO" &&
                                      (freezerQtyValue == '0' ||
                                          freezerQtyValue == "")) {
                                    showFirstContainer = false;
                                    showSecondContainer = false;
                                  } else if (customerOwnedFreezerValue == "YES" &&
                                      freezerQtyValue != '0') {
                                    showFirstContainer = true;
                                    showSecondContainer = true;
                                  } else if (customerOwnedFreezerValue == "NO" &&
                                      freezerQtyValue != '0') {
                                    showFirstContainer = true;
                                    showSecondContainer = false;
                                  } else if (customerOwnedFreezerValue == "YES" &&
                                      freezerQtyValue == '0') {
                                    showFirstContainer = false;
                                    showSecondContainer = true;
                                  } else {
                                    showFirstContainer = false;
                                    showSecondContainer = false;
                                  }
                                  // ignore: avoid_print
                                  print('drp value: $freezerQtyValue');
                                  setState(() {});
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
                                  customerOwnedFreezerValue = newvalue!;
                                  if (customerOwnedFreezerValue == "NO" &&
                                      (freezerQtyValue == '0' ||
                                          freezerQtyValue == "")) {
                                    showFirstContainer = false;
                                    showSecondContainer = false;
                                  } else if (customerOwnedFreezerValue == "YES" &&
                                      freezerQtyValue != '0') {
                                    showFirstContainer = true;
                                    showSecondContainer = true;
                                  } else if (customerOwnedFreezerValue == "NO" &&
                                      freezerQtyValue != '0') {
                                    showFirstContainer = true;
                                    showSecondContainer = false;
                                  } else if (customerOwnedFreezerValue == "YES" &&
                                      freezerQtyValue == '0') {
                                    showFirstContainer = false;
                                    showSecondContainer = true;
                                  } else {
                                    showFirstContainer = false;
                                    showSecondContainer = false;
                                  }
                                  // ignore: avoid_print
                                  print('drp value: $customerOwnedFreezerValue');
                                  setState(() {});
                                },
                              ),
                            ),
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
                                                dropDownValue: freezerLocationValue,
                                                dropDownList:
                                                constValue.freezerLocation,
                                                label: "Freezer Location",
                                                onChange: (newvalue) {
                                                  freezerLocationValue = newvalue!;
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
                                              child: ReusableTextField(
                                                keybord: TextInputType.number,
                                                label: "No Of Packets",
                                                controllerField:
                                                noOfPacketsController,
                                                readonly: false,
                                                radiusValue: 4.0,
                                                onChanged: (value) {
                                                  differenceController.text =
                                                      (calculateDifferenceAmount)
                                                          .toString();
                                                },
                                              ),
                                            ),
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
                                                dropDownValue: fGoodConditionValue,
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
                                                dropDownValue: freezerPresentValue,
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
                                            SizedBox(
                                              height: 55,
                                              width: size.width * 0.44,
                                              child: ReusableDropDownField(
                                                dropDownValue: properlyStackedValue,
                                                dropDownList:
                                                constValue.properlyStacked,
                                                label: "Properly Stacked",
                                                onChange: (newvalue) {
                                                  properlyStackedValue = newvalue!;
                                                  setState(() {});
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
                                              width: size.width * 0.46,
                                              child: ReusableDropDownField(
                                                dropDownValue:
                                                priceListUpdatedValue,
                                                dropDownList:
                                                constValue.priceListUpdated,
                                                label: "Price List Updated",
                                                onChange: (newvalue) {
                                                  priceListUpdatedValue = newvalue!;
                                                  setState(() {});
                                                },
                                              ),
                                            ),
                                            SizedBox(
                                              height: 55,
                                              width: size.width * 0.43,
                                              child: ReusableDropDownField(
                                                dropDownValue: stockConditionValue,
                                                dropDownList:
                                                constValue.stockCondition,
                                                label: "Stock Condition",
                                                onChange: (newvalue) {
                                                  stockConditionValue = newvalue!;
                                                  setState(() {});
                                                },
                                              ),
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
                            const SizedBox(height: 10),
                            Column(
                              children: [
                                ElevatedButton(
                                    style: ElevatedButton.styleFrom(
                                      shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(8)),
                                      side: BorderSide(
                                          color: availableStockVisible
                                              ? ConstColors.yellowColor
                                              : ConstColors.white,
                                          width: 3),
                                      backgroundColor: availableStockVisible
                                          ? ConstColors.white
                                          : ConstColors
                                          .yellowColor, // Background color
                                    ),
                                    onPressed: () {
                                      setState(() {
                                        availableStockVisible =
                                        !availableStockVisible;
                                        // Toggle the visibility
                                      });
                                    },
                                    child: const Text("Available Stock",
                                        style: TextStyle(
                                            fontSize: 20,
                                            fontFamily: 'avenirMedium',
                                            color: ConstColors.black))),
                                const SizedBox(height: 10),
                                Visibility(
                                  visible: availableStockVisible,
                                  child: availableStock(),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
            Padding(
            padding: const EdgeInsets.only(top: 10, left: 15, right: 15),
            child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
            ResuableContainer(title: "Customer & Sales Officer Status"),
SizedBox(height: 10,),
            // Auditor Visit (Show only for "RUN AWAY" and "SHOP CLOSE PERMANENTLY")
            if (["RUN AWAY", "SHOP CLOSE PERMANENTLY"]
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
            if (["RUN AWAY", "SHOP CLOSE PERMANENTLY"]
                .contains(customerStatusValue))
            const SizedBox(height: 10),

            // Conditionally show other fields for "DEFAULTED" and "BUISNESS CLOSE"
            if (["DEFAULTED", "BUISNESS CLOSE",""]
                .contains(customerStatusValue)) ...[
            SizedBox(
            width: size.width * 0.9,
            child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
            SizedBox(
            height: 55,
            width: size.width * 0.44,
            child: ReusableDropDownField(
            dropDownValue: promotersAtShopValue,
            dropDownList: constValue.promotersAtShop,
            label: "Promoter at Shop",
            onChange: (value) {
            promotersAtShopValue = value!;
            selectPromoterAtshop = promotersAtShopValue == "YES";
            setState(() {});
            },
            ),
            ),
            SizedBox(
            height: 55,
            width: size.width * 0.44,
            child: ReusableDropDownField(
            dropDownValue: salesOfficerVisitsValue,
            dropDownList: constValue.salesOfficerVisits.toSet().toList(),
            label: "Sales Officer Visits",
            onChange: (newvalue) {
            salesOfficerVisitsValue = newvalue!;
            setState(() {});
            },
            ),
            ),
            ],
            ),
            ),
            const SizedBox(height: 10),
            if (selectPromoterAtshop)
            Column(
            children: [
            buildPromoterRow(promoterNameController, dayOfValue, 1),
            const SizedBox(height: 10),
            buildPromoterRow(promoterName2Controller, dayOfValue2, 2),
            const SizedBox(height: 10),
            buildPromoterRow(promoterName3Controller, dayOfValue3, 3),
            ],
            ),
            const SizedBox(height: 10),
            SizedBox(
            height: 55,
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
            child: ReusableTextField(
            label: "Auditor's Remarks",
            controllerField: auditorRemarksController,
            readonly: false,
            maxvalue: 2,
            radiusValue: 4.0),
            ),
            const SizedBox(height: 10),
            SizedBox(
            height: 200,
            width: size.width * 0.9,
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
            icon: const Icon(Icons.clear, color: Colors.black),
            onPressed: () {
            _controller.clear();
            _base64Controller.clear();
            },
            ),
            ),
            ],
            ),
            ),
            ),
            const SizedBox(height: 10),
            SizedBox(
            height: 55,
            width: size.width * 0.9,
            child: Container(
            decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
            children: [
            Expanded(
            child: DropdownButtonHideUnderline(
            child: DropdownButton2<String>(
            iconStyleData: const IconStyleData(iconSize: 30),
            isExpanded: true,
            value: selectedRemark,
            hint: const Text(
            'Auditor Remarks',
            style: TextStyle(fontFamily: 'avenirMedium.ttf'),
            ),
            onChanged: (newValue) {
            setState(() {
            selectedRemark = newValue;
            });
            },
            items: formattedRemarks
                .map((remark) => DropdownMenuItem<String>(
            value: remark,
            child: Text(
            remark,
            style: const TextStyle(
            fontSize: 12.5,
            fontWeight: FontWeight.bold,
            ),
            maxLines: 50,
            ),
            ))
                .toList(),
            dropdownStyleData: const DropdownStyleData(
            maxHeight: 350,
            ),
            dropdownSearchData: DropdownSearchData(
            searchController: auditorRemarksController,
            searchInnerWidgetHeight: 50,
            searchInnerWidget: Container(
            height: 60,
            padding: const EdgeInsets.all(8),
            child: TextFormField(
            expands: true,
            maxLines: null,
            controller: auditorRemarksController,
            decoration: InputDecoration(
            prefixIcon: const Icon(Icons.search),
            isDense: true,
            contentPadding: const EdgeInsets.symmetric(
            horizontal: 10, vertical: 8),
            hintStyle: const TextStyle(fontSize: 12),
            border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(1)),
            ),
            ),
            ),
            ),
            onMenuStateChange: (isOpen) {
            if (!isOpen) {
            auditorRemarksController.clear();
            }
            },
            ),
            ),
            ),
            if (selectedRemark != null)
            IconButton(
            icon: const Icon(Icons.clear, color: Colors.grey),
            onPressed: () {
            setState(() {
            selectedRemark = null; // Clear the selection
            });
            },
            ),
            ],
            ),
            ),
            ),
            const SizedBox(height: 10),
            SizedBox(
            width: size.width * 0.9,
            child: ReusableTextField(
            label: "Sales Team Remark",
            controllerField: salesTeamRemarksController,
            readonly: false,
            maxvalue: 2,
            radiusValue: 4.0),
            ),
            ],
            ],
            ),
            ),
                    // Padding(
                    //   padding: const EdgeInsets.only(top: 10, left: 15, right: 15),
                    //   child: Column(
                    //     crossAxisAlignment: CrossAxisAlignment.start,
                    //     children: [
                    //       ResuableContainer(
                    //           title: "Customer & Sales Officer Status"),
                    //
                    //       //   const SizedBox(height: 15),
                    //       // // if (!["DEFAULTED", "RUN AWAY", "SHOP CLOSE PERMANENT"]
                    //       // //     .contains(customerStatusValue))
                    //       // //   SizedBox(
                    //       // //     height: 55,
                    //       // //     width: size.width * 0.9,
                    //       // //     child: ReusableDropDownField(
                    //       // //       dropDownValue: customerBehaviourValue,
                    //       // //       dropDownList: constValue.customerBehaviour,
                    //       // //       label: "Customer Behaviour",
                    //       // //       onChange: (newvalue) {
                    //       // //         customerBehaviourValue = newvalue!;
                    //       // //
                    //       // //         setState(() {});
                    //       // //       },
                    //       // //     ),
                    //       // //   ),
                    //       // //Text("Customer Satisfaction", style: textsize),
                    //       // // const SizedBox(height: 10),
                    //       // // if (!["DEFAULTED", "RUN AWAY", "SHOP CLOSE PERMANENT"]
                    //       // //     .contains(customerStatusValue))
                    //       // //   SizedBox(
                    //       // //     height: 55,
                    //       // //     width: size.width * 0.9,
                    //       // //     child: ReusableDropDownField(
                    //       // //       dropDownValue: customerSatisfactionValue,
                    //       // //       dropDownList: constValue.customerSatisfaction,
                    //       // //       label: "Customer Satisfaction",
                    //       // //       onChange: (newvalue) {
                    //       // //         customerSatisfactionValue = newvalue!;
                    //       // //         // ignore: avoid_print
                    //       // //         print('drp value: $customerSatisfactionValue');
                    //       // //         setState(() {});
                    //       // //       },
                    //       // //     ),
                    //       // //   ),
                    //       if (["RUN AWAY", "SHOP CLOSE PERMANENTLY"]
                    //           .contains(customerStatusValue))
                    //         SizedBox(
                    //           height: 55,
                    //           width: size.width * 0.9,
                    //           child: ReusableDropDownField(
                    //             dropDownValue: auditorVisitValue,
                    //             dropDownList: constValue.auditorVisit,
                    //             hintText: "Auditor Visit",
                    //             label: "Auditor Visit",
                    //             onChange: (newvalue) {
                    //               auditorVisitValue = newvalue!;
                    //
                    //               setState(() {});
                    //             },
                    //           ),
                    //         ),
                    //       const SizedBox(height: 10),
                    //       if (["DEFAULTED", "BUISNESS CLOSE"]
                    //           .contains(customerStatusValue))
                    //         SizedBox(
                    //           width: size.width * 0.9,
                    //           child: Row(
                    //             mainAxisAlignment: MainAxisAlignment.spaceAround,
                    //             children: [
                    //               SizedBox(
                    //                 height: 55,
                    //                 width: size.width * 0.44,
                    //                 child: ReusableDropDownField(
                    //                   dropDownValue: promotersAtShopValue,
                    //                   dropDownList: constValue.promotersAtShop,
                    //                   label: "Promoter at Shop",
                    //                   onChange: (value) {
                    //                     promotersAtShopValue = value!;
                    //
                    //                     if (promotersAtShopValue == "NO") {
                    //                       selectPromoterAtshop = false;
                    //                     } else {
                    //                       selectPromoterAtshop = true;
                    //                     }
                    //
                    //                     setState(() {});
                    //                   },
                    //                 ),
                    //               ),
                    //               SizedBox(
                    //                 height: 55,
                    //                 width: size.width * 0.44,
                    //                 child: ReusableDropDownField(
                    //                   dropDownValue: salesOfficerVisitsValue,
                    //                   // dropDownList: constValue.salesOfficerVisits,
                    //                   dropDownList: constValue.salesOfficerVisits.toSet().toList(),
                    //
                    //                   label: "Sales Officer Visits",
                    //                   onChange: (newvalue) {
                    //                     salesOfficerVisitsValue = newvalue!;
                    //                     // ignore: avoid_print
                    //                     print(
                    //                         'drp value: $salesOfficerVisitsValue');
                    //                     setState(() {});
                    //                   },
                    //                 ),
                    //               ),
                    //             ],
                    //           ),
                    //         ),
                    //       // if (selectPromoterAtshop != false)
                    //       //   const SizedBox(height: 10),
                    //       // if (selectPromoterAtshop != false)
                    //       //   SizedBox(
                    //       //     width: size.width * 0.9,
                    //       //     child: Row(
                    //       //       mainAxisAlignment: MainAxisAlignment.spaceAround,
                    //       //       children: [
                    //       //         SizedBox(
                    //       //           height: 55,
                    //       //           width: size.width * 0.44,
                    //       //           child: ReusableTextField(
                    //       //               label: "Promoter Name 1",
                    //       //               controllerField: promoterNameController,
                    //       //               readonly: false,
                    //       //               radiusValue: 4.0),
                    //       //         ),
                    //       //         SizedBox(
                    //       //           height: 55,
                    //       //           width: size.width * 0.44,
                    //       //           child: ReusableDropDownField(
                    //       //             dropDownValue: dayOfValue,
                    //       //             dropDownList: constValue.dayOfList,
                    //       //             // hintText: "Day Of",
                    //       //             label: "Day Off",
                    //       //             onChange: (newvalue) {
                    //       //               dayOfValue = newvalue!;
                    //       //
                    //       //               setState(() {});
                    //       //             },
                    //       //           ),
                    //       //         ),
                    //       //       ],
                    //       //     ),
                    //       //   ),
                    //       // const SizedBox(height: 10),
                    //       // if (selectPromoterAtshop != false)
                    //       //   if (selectPromoterAtshop != false)
                    //       //     SizedBox(
                    //       //       width: size.width * 0.9,
                    //       //       child: Row(
                    //       //         mainAxisAlignment: MainAxisAlignment.spaceAround,
                    //       //         children: [
                    //       //           SizedBox(
                    //       //             height: 55,
                    //       //             width: size.width * 0.44,
                    //       //             child: ReusableTextField(
                    //       //                 label: "Promoter Name 2",
                    //       //                 controllerField: promoterName2Controller,
                    //       //                 readonly: false,
                    //       //                 radiusValue: 4.0),
                    //       //           ),
                    //       //           SizedBox(
                    //       //             height: 55,
                    //       //             width: size.width * 0.44,
                    //       //             child: ReusableDropDownField(
                    //       //               dropDownValue: dayOfValue2,
                    //       //               dropDownList: constValue.dayOfList,
                    //       //               // hintText: "Day Of",
                    //       //               label: "Day Off",
                    //       //               onChange: (newvalue) {
                    //       //                 dayOfValue2 = newvalue!;
                    //       //
                    //       //                 setState(() {});
                    //       //               },
                    //       //             ),
                    //       //           ),
                    //       //         ],
                    //       //       ),
                    //       //     ),
                    //       // const SizedBox(height: 10),
                    //       // if (selectPromoterAtshop != false)
                    //       //   if (selectPromoterAtshop != false)
                    //       //     SizedBox(
                    //       //       width: size.width * 0.9,
                    //       //       child: Row(
                    //       //         mainAxisAlignment: MainAxisAlignment.spaceAround,
                    //       //         children: [
                    //       //           SizedBox(
                    //       //             height: 55,
                    //       //             width: size.width * 0.44,
                    //       //             child: ReusableTextField(
                    //       //                 label: "Promoter Name 3",
                    //       //                 controllerField: promoterName3Controller,
                    //       //                 readonly: false,
                    //       //                 radiusValue: 4.0),
                    //       //           ),
                    //       //           SizedBox(
                    //       //             height: 55,
                    //       //             width: size.width * 0.44,
                    //       //             child: ReusableDropDownField(
                    //       //               dropDownValue: dayOfValue3,
                    //       //               dropDownList: constValue.dayOfList,
                    //       //               // hintText: "Day Off",
                    //       //               label: "Day Off",
                    //       //               onChange: (newvalue) {
                    //       //                 dayOfValue3 = newvalue!;
                    //       //                 setState(() {});
                    //       //               },
                    //       //             ),
                    //       //           ),
                    //       //         ],
                    //       //       ),
                    //       //     ),
                    //       if (selectPromoterAtshop)
                    //         Column(
                    //           children: [
                    //             buildPromoterRow(promoterNameController, dayOfValue, 1),
                    //             const SizedBox(height: 10),
                    //             buildPromoterRow(promoterName2Controller, dayOfValue2, 2),
                    //             const SizedBox(height: 10),
                    //             buildPromoterRow(promoterName3Controller, dayOfValue3, 3),
                    //           ],
                    //         ),
                    //
                    //       const SizedBox(height: 10),
                    //       SizedBox(
                    //         height: 55,
                    //         width: size.width * 0.9,
                    //         child: ReusableDropDownField(
                    //           dropDownValue: auditorVisitValue,
                    //           dropDownList: constValue.auditorVisit,
                    //           hintText: "Auditor Visit",
                    //           label: "Auditor Visit",
                    //           onChange: (newvalue) {
                    //             auditorVisitValue = newvalue!;
                    //
                    //             setState(() {});
                    //           },
                    //         ),
                    //       ),
                    //       const SizedBox(height: 10),
                    //       SizedBox(
                    //         height: 55,
                    //         width: size.width * 0.9,
                    //         child: ReusableTextField(
                    //             label: "Old SO Name",
                    //             controllerField: oldSoNameController,
                    //             readonly: false,
                    //             radiusValue: 4.0),
                    //       ),
                    //       const SizedBox(height: 10),
                    //       SizedBox(
                    //         height: 55,
                    //         width: size.width * 0.9,
                    //         child: ReusableTextField(
                    //             label: "Old SO Amount",
                    //             controllerField: oldSoAmountController,
                    //             readonly: false,
                    //             keybord: TextInputType.number,
                    //             radiusValue: 4.0),
                    //       ),
                    //       const SizedBox(height: 10),
                    //       SizedBox(
                    //         // height: 55,
                    //         width: size.width * 0.9,
                    //         child: ReusableTextField(
                    //             label: "Customer's Remarks",
                    //             controllerField: customerRemarksController,
                    //             readonly: false,
                    //             maxvalue: 2,
                    //             radiusValue: 4.0),
                    //       ),
                    //       const SizedBox(height: 10),
                    //       SizedBox(
                    //         //height:55,
                    //         width: size.width * 0.9,
                    //         child: ReusableTextField(
                    //             label: "Auditor's Remarks",
                    //             controllerField: auditorRemarksController,
                    //             readonly: false,
                    //             maxvalue: 2,
                    //             radiusValue: 4.0),
                    //       ),
                    //       const SizedBox(height: 10),
                    //       SizedBox(
                    //         height: 200, // Adjust height as needed
                    //         width: size.width * 0.9, // Adjust width as needed
                    //         child: Container(
                    //           decoration: BoxDecoration(
                    //             color: Colors.red,
                    //             borderRadius: BorderRadius.circular(50),
                    //           ),
                    //           width: 800,
                    //           height: 200,
                    //           child: Stack(
                    //             children: [
                    //               Signature(
                    //                 controller: _controller,
                    //                 backgroundColor: Colors.white,
                    //               ),
                    //               const Positioned(
                    //                   top: 2,
                    //                   left: 10,
                    //                   child: Text(
                    //                     "Signature",
                    //                     style: TextStyle(fontSize: 17),
                    //                   )),
                    //               Positioned(
                    //                 top: 2,
                    //                 right: 5,
                    //                 child: IconButton(
                    //                   icon: const Icon(Icons.clear,
                    //                       color: Colors.black),
                    //                   onPressed: () {
                    //                     _controller.clear();
                    //                     _base64Controller
                    //                         .clear(); // Clear Base64 TextField
                    //                   },
                    //                 ),
                    //               ),
                    //             ],
                    //           ),
                    //         ),
                    //       ),
                    //       SizedBox(
                    //         height: 10,
                    //       ),
                    //       SizedBox(
                    //         height: 55,
                    //         width: size.width * 0.9,
                    //         child: Container(
                    //           decoration: BoxDecoration(
                    //             color: Colors.white,
                    //             borderRadius: BorderRadius.circular(12),
                    //           ),
                    //           child: Row(
                    //             children: [
                    //               Expanded(
                    //                 child: DropdownButtonHideUnderline(
                    //                   child: DropdownButton2<String>(
                    //                     iconStyleData:
                    //                     const IconStyleData(iconSize: 30),
                    //                     isExpanded: true,
                    //                     value: selectedRemark,
                    //                     hint: const Text(
                    //                       'Auditor Remarks',
                    //                       style: TextStyle(
                    //                           fontFamily: 'avenirMedium.ttf'),
                    //                     ),
                    //                     onChanged: (newValue) {
                    //                       setState(() {
                    //                         selectedRemark = newValue;
                    //                       });
                    //                     },
                    //                     items: formattedRemarks
                    //                         .map(
                    //                           (remark) => DropdownMenuItem<String>(
                    //                         value: remark,
                    //                         child: Text(
                    //                           remark,
                    //                           style: const TextStyle(
                    //                             fontSize: 12.5,
                    //                             fontWeight: FontWeight.bold,
                    //                           ),
                    //                           maxLines: 50,
                    //                         ),
                    //                       ),
                    //                     )
                    //                         .toList(),
                    //                     dropdownStyleData: const DropdownStyleData(
                    //                       maxHeight: 350,
                    //                     ),
                    //                     dropdownSearchData: DropdownSearchData(
                    //                       searchController:
                    //                       auditorRemarksController,
                    //                       searchInnerWidgetHeight: 50,
                    //                       searchInnerWidget: Container(
                    //                         height: 60,
                    //                         padding: const EdgeInsets.all(8),
                    //                         child: TextFormField(
                    //                           expands: true,
                    //                           maxLines: null,
                    //                           controller: auditorRemarksController,
                    //                           decoration: InputDecoration(
                    //                             prefixIcon:
                    //                             const Icon(Icons.search),
                    //                             isDense: true,
                    //                             contentPadding:
                    //                             const EdgeInsets.symmetric(
                    //                               horizontal: 10,
                    //                               vertical: 8,
                    //                             ),
                    //                             hintStyle:
                    //                             const TextStyle(fontSize: 12),
                    //                             border: OutlineInputBorder(
                    //                               borderRadius:
                    //                               BorderRadius.circular(1),
                    //                             ),
                    //                           ),
                    //                         ),
                    //                       ),
                    //                     ),
                    //                     onMenuStateChange: (isOpen) {
                    //                       if (!isOpen) {
                    //                         auditorRemarksController.clear();
                    //                       }
                    //                     },
                    //                   ),
                    //                 ),
                    //               ),
                    //               if (selectedRemark != null)
                    //                 IconButton(
                    //                   icon: const Icon(Icons.clear,
                    //                       color: Colors.grey),
                    //                   onPressed: () {
                    //                     setState(() {
                    //                       selectedRemark =
                    //                       null; // Clear the selection
                    //                     });
                    //                   },
                    //                 ),
                    //             ],
                    //           ),
                    //         ),
                    //       ),
                    //
                    //       const SizedBox(height: 10),
                    //       SizedBox(
                    //         // height: 55,
                    //         width: size.width * 0.9,
                    //         child: ReusableTextField(
                    //             label: "Sales Team Remark",
                    //             controllerField: salesTeamRemarksController,
                    //             readonly: false,
                    //             maxvalue: 2,
                    //             radiusValue: 4.0),
                    //       ),
                    //
                    //     ],
                    //   ),
                    // ),
                    Padding(
                      padding: const EdgeInsets.only(top: 13, left: 15, right: 15),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          ResuableContainer(title: "Customer Contact Information"),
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
                                  child: const Icon(Icons.location_on, size: 30),
                                ),
                                readonly: false,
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
                                  'Critical',
                                  style: TextStyle(
                                      fontSize: 16,
                                      fontFamily: 'avenirMedium',
                                      color: ConstColors.white),
                                ),
                                Transform.scale(
                                  scale: 1.3,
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
                                const SizedBox(width: 15),
                                const Text(
                                  'Manual Location',
                                  style: TextStyle(
                                      fontSize: 16,
                                      fontFamily: 'avenirMedium',
                                      color: ConstColors.white),
                                ),
                                Transform.scale(
                                  scale: 1.3,
                                  child: Checkbox(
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
                                                backgroundColor: ConstColors.white,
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
                                          ? const Text('Front Side',
                                          style: TextStyle(
                                            fontFamily: 'avenirMedium',
                                          ))
                                          : index == 1
                                          ? const Text('Freezer Inside',
                                          style: TextStyle(
                                            fontFamily: 'avenirMedium',
                                          ))
                                          : index == 2
                                          ? const Text('Freezer OutSide',
                                          style: TextStyle(
                                            fontFamily: 'avenirMedium',
                                          ))
                                          : index == 3
                                          ? const Text('Price List',
                                          style: TextStyle(
                                            fontFamily:
                                            'avenirMedium',
                                          ))
                                          : index == 4
                                          ? const Text('Barcode',
                                          style: TextStyle(
                                            fontFamily:
                                            'avenirMedium',
                                          ))
                                          : index == 5
                                          ? const Text('Extra',
                                          style: TextStyle(
                                            fontFamily:
                                            'avenirMedium',
                                          ))
                                          : index == 6
                                          ? const Text(
                                        'Extra',
                                        style:
                                        TextStyle(
                                          fontFamily:
                                          'avenirMedium',
                                        ),
                                      )
                                          : const Text(
                                        'Extra',
                                        style:
                                        TextStyle(
                                          fontFamily:
                                          'avenirMedium',
                                        ),
                                      ),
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
                                    borderRadius: BorderRadius.circular(4),
                                    border: Border.all(
                                        width: 3, color: ConstColors.white),
                                    color: ConstColors.yellowColor,
                                  ),
                                  child: const Center(
                                    child: Text(
                                      "Pictures",
                                      style: TextStyle(
                                          fontFamily: 'avenirMedium',
                                          color: ConstColors.black,
                                          fontSize: 16,
                                          fontWeight: FontWeight.w500),
                                    ),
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
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          SizedBox(
                            height: 40,
                            width: 120,
                            child: ReusableButtons(
                              onPressed: () {
                                Navigator.pop(context);
                              },
                              icon: const Icon(Icons.cancel_rounded,
                                  color: ConstColors.white),
                              name: "Cancel",
                              colors: ConstColors.orange.shade600,
                            ),
                          ),
                          SizedBox(
                            height: 40,
                            width: 120,
                            child: Consumer<RetailAuditController>(
                                builder: (context, rac, c) {
                                  return rac.isLoading
                                      ? const SizedBox(
                                      width: 40, child: CircularProgressIndicator())
                                      : ReusableButtons(
                                    onPressed: () async {
                                      // String? userId = AppPreferences.getString(
                                      //     AppPreferences.userID);
                                      final surveyData = {
                                        "propery_stacked": properlyStackedValue,
                                        "price_list_updated":
                                        priceListUpdatedValue,
                                        "expired_stock": stockConditionValue,
                                        // "damaged":"655",
                                        "products_availibility":
                                        productsAvailibiltyValue,
                                        "sr_no_if_any": sra1NoController.text,
                                        "customer_run_away": customerStatusValue,
                                        "mr_no_if_any": cash2NoController.text,
                                        "sale_ofcr_visits_rglr":
                                        salesOfficerVisitsValue,
                                        //"balance_match":"fgd",
                                        "customer_satisfactin":
                                        customerSatisfactionValue,
                                        "freezer_location": freezerLocationValue,
                                        //"other_brands_in_freezer":"55",
                                        // "other_brands":"54",
                                        "email": emailController.text,
                                        "whatsapp_no": whatsappController.text,
                                        "promoters_at_shop": promotersAtShopValue,
                                        "amount": cash1AmountController.text,
                                        "check_no": cheque1NoController.text,
                                        "mr_no": cash1NoController.text,
                                        // "customer_balance":"265",
                                        // "stock_return":"5",
                                        // "invoice_return":"56",
                                        "difference": differenceController.text,
                                        "remarks": customerRemarksController.text,
                                        "freezer_qty":
                                        freezerInERPController.text,
                                        "freezers_present": freezerQtyValue,
                                        "lat": auditLatitude ??
                                            widget.surveyData?.lat ??
                                            '',
                                        "lon": auditLongitude ??
                                            widget.surveyData?.lon ??
                                            '',
                                        "old_so": oldSoNameController.text,
                                        "old_so_amount":
                                        oldSoAmountController.text,
                                        "confirmed_balance":
                                        confirmedBalanceController.text,
                                        // "bill_payable":"4",
                                        "frezer_prsnt": freezerPresentValue,

                                        //Tax list Challan Amount
                                        "tax_challan_amount_1":
                                        tax1challanamountController.text,
                                        "tax_challan_amount_2":
                                        tax2challanamountController.text,
                                        "tax_challan_amount_3":
                                        tax3challanamountController.text,
                                        "tax_challan_amount_4":
                                        tax4challanamountController.text,
                                        "tax_challan_amount_5":
                                        tax5challanamountController.text,
                                        "tax_challan_amount_6":
                                        tax6challanamountController.text,
                                        "tax_challan_amount_7":
                                        tax7challanamountController.text,
                                        "tax_challan_amount_8":
                                        tax8challanamountController.text,
                                        "tax_challan_amount_9":
                                        tax9challanamountController.text,
                                        "tax_challan_amount_10":
                                        tax10challanamountController.text,

//Tax list Challan month
                                        "tax_challan_month_1":
                                        taxchallanmonth1Controller.text,
                                        "tax_challan_month_2":
                                        taxchallanmonth2Controller.text,
                                        "tax_challan_month_3":
                                        taxchallanmonth3Controller.text,
                                        "tax_challan_month_4":
                                        taxchallanmonth4Controller.text,
                                        "tax_challan_month_5":
                                        taxchallanmonth5Controller.text,
                                        "tax_challan_month_6":
                                        taxchallanmonth6Controller.text,
                                        "tax_challan_month_7":
                                        taxchallanmonth7Controller.text,
                                        "tax_challan_month_8":
                                        taxchallanmonth8Controller.text,
                                        "tax_challan_month_9":
                                        taxchallanmonth9Controller.text,
                                        "tax_challan_month_10":
                                        taxchallanmonth10Controller.text,

                                        //Tax list from date
                                        "tax_from_date_1":
                                        tax1fromDateController.text,
                                        "tax_from_date_2":
                                        tax2fromDateController.text,
                                        "tax_from_date_3":
                                        tax3fromDateController.text,
                                        "tax_from_date_4":
                                        tax4fromDateController.text,
                                        "tax_from_date_5":
                                        tax5fromDateController.text,
                                        "tax_from_date_6":
                                        tax6fromDateController.text,
                                        "tax_from_date_7":
                                        tax7fromDateController.text,
                                        "tax_from_date_8":
                                        tax8fromDateController.text,
                                        "tax_from_date_9":
                                        tax9fromDateController.text,
                                        "tax_from_date_10":
                                        tax10fromDateController.text,

                                        //Tax list to date
                                        "tax_to_date_1":
                                        tax1toDateController.text,
                                        "tax_to_date_2":
                                        tax2toDateController.text,
                                        "tax_to_date_3":
                                        tax3toDateController.text,
                                        "tax_to_date_4":
                                        tax4toDateController.text,
                                        "tax_to_date_5":
                                        tax5toDateController.text,
                                        "tax_to_date_6":
                                        tax6toDateController.text,
                                        "tax_to_date_7":
                                        tax7toDateController.text,
                                        "tax_to_date_8":
                                        tax8toDateController.text,
                                        "tax_to_date_9":
                                        tax9toDateController.text,
                                        "tax_to_date_10":
                                        tax10toDateController.text,

                                        "damaged_stock":
                                        sra1AmountController.text,
                                        //"sr_no":"2",
                                        "chk_amt": cheque1AmountController.text,
                                        "customer_status": statusValue,
                                        "customer_behavior":
                                        customerBehaviourValue,
                                        //"curent_so":"55",
                                        //"complaint_price":"258",
                                        "auditor_remarks":
                                        auditorRemarksController.text,
                                        "mr_no_if_any1": cash2NoController.text,
                                        "mr_no_if_any2": cash3NoController.text,
                                        "mr_no_if_any3": cash4NoController.text,
                                        "mr_no_if_any4": cash5NoController.text,
                                        "mr_no_if_any5": cash6NoController.text,
                                        "mr_no_if_any6": cash7NoController.text,
                                        "mr_no_if_any7": cash8NoController.text,
                                        "mr_no_if_any8": cash9NoController.text,
                                        "mr_no_if_any9": cash10NoController.text,
                                        "mr_no_if_any10": cash11NoController.text,
                                        "mr_no_if_any11": cash12NoController.text,
                                        "mr_amt2": cash2AmountController.text,
                                        "mr_amt3": cash3AmountController.text,
                                        "mr_amt4": cash4AmountController.text,
                                        "mr_amt5": cash5AmountController.text,
                                        "mr_amt6": cash6AmountController.text,
                                        "mr_amt7": cash7AmountController.text,
                                        "mr_amt8": cash8AmountController.text,
                                        "mr_amt9": cash9AmountController.text,
                                        "mr_amt10": cash10AmountController.text,
                                        "mr_amt11": cash11AmountController.text,
                                        "mr_amt12": cash12AmountController.text,
                                        "check_no2": cheque2NoController.text,
                                        "check_no3": cheque3NoController.text,
                                        "check_no4": cheque4NoController.text,
                                        "check_no5": cheque5NoController.text,
                                        "check_no6": cheque6NoController.text,
                                        "check_no7": cheque7NoController.text,
                                        "chk_amt2": cheque2AmountController.text,
                                        "chk_amt3": cheque3AmountController.text,
                                        "chk_amt4": cheque4AmountController.text,
                                        "chk_amt5": cheque5AmountController.text,
                                        "chk_amt6": cheque6AmountController.text,
                                        "chk_amt7": cheque7AmountController.text,
                                        "chk_amt8": cheque8AmountController.text,
                                        "chk_amt9": cheque9AmountController.text,
                                        "chk_amt10":
                                        cheque10AmountController.text,
                                        "chk_amt11":
                                        cheque11AmountController.text,
                                        "chk_amt12":
                                        cheque12AmountController.text,
                                        "crt_ncrt": isCritical
                                            ? 'Critical'
                                            : 'Non-Critical',
                                        "stock_no_of_pkts":
                                        noOfPacketsController.text.toString(),
                                        "check_no8": cheque8NoController.text,
                                        "check_no9": cheque9NoController.text,
                                        "check_no10": cheque10NoController.text,
                                        "check_no11": cheque11NoController.text,
                                        "check_no12": cheque12NoController.text,
                                        "audior_visit": auditorVisitValue,

                                        //promoter name list
                                        "promoter_name_1":
                                        promoterNameController.text,
                                        "promoter_name_2":
                                        promoterName2Controller.text,
                                        "promoter_name_3":
                                        promoterName3Controller.text,

                                        //"prmt_shft_start":"2",
                                        //"prmt_shft_end":"2",

                                        //promoter day off list
                                        "prmt_day_off_1": dayOfValue,
                                        "prmt_day_off_2": dayOfValue2,
                                        "prmt_day_off_3": dayOfValue3,

                                        "auditor_visit": auditorVisitValue,
                                        "payment_terms": "cash",
                                        "updated_by": "Lahore",
                                        "credit_limit": "25",
                                        "sr_no_if_any_2": sra2NoController.text,
                                        "sr_no_if_any_3": sra3NoController.text,
                                        "sr_no_if_any_4": sra4NoController.text,

                                        // Sra list Sr no
                                        "sr_no_if_any_5": sra5NoController.text,
                                        "sr_no_if_any_6": sra6NoController.text,
                                        "sr_no_if_any_7": sra7NoController.text,
                                        "sr_no_if_any_8": sra8NoController.text,
                                        "sr_no_if_any_9": sra9NoController.text,
                                        "sr_no_if_any_10": sra10NoController.text,

                                        "sr_date_4": sra4DateController.text,
                                        "sr_date_3": sra3DateController.text,
                                        "sr_date_2": sra2DateController.text,

                                        //sra list date
                                        "sra_date_5": sra5DateController.text,
                                        "sra_date_6": sra6DateController.text,
                                        "sra_date_7": sra7DateController.text,
                                        "sra_date_8": sra8DateController.text,
                                        "sra_date_9": sra9DateController.text,
                                        "sra_date_10": sra10DateController.text,

                                        //sra list Sra product name
                                        "sra_product_name_1":
                                        sraproductname1Controller.text,
                                        "sra_product_name_2":
                                        sraproductname2Controller.text,
                                        "sra_product_name_3":
                                        sraproductname3Controller.text,
                                        "sra_product_name_4":
                                        sraproductname4Controller.text,
                                        "sra_product_name_5":
                                        sraproductname5Controller.text,
                                        "sra_product_name_6":
                                        sraproductname6Controller.text,
                                        "sra_product_name_7":
                                        sraproductname7Controller.text,
                                        "sra_product_name_8":
                                        sraproductname8Controller.text,
                                        "sra_product_name_9":
                                        sraproductname9Controller.text,
                                        "sra_product_name_10":
                                        sraproductname10Controller.text,

                                        //sra list no of packets
                                        "sra_no_of_packets_1":
                                        srapacketnumber1Controller.text,
                                        "sra_no_of_packets_2":
                                        srapacketnumber2Controller.text,
                                        "sra_no_of_packets_3":
                                        srapacketnumber3Controller.text,
                                        "sra_no_of_packets_4":
                                        srapacketnumber4Controller.text,
                                        "sra_no_of_packets_5":
                                        srapacketnumber5Controller.text,
                                        "sra_no_of_packets_6":
                                        srapacketnumber6Controller.text,
                                        "sra_no_of_packets_7":
                                        srapacketnumber7Controller.text,
                                        "sra_no_of_packets_8":
                                        srapacketnumber8Controller.text,
                                        "sra_no_of_packets_9":
                                        srapacketnumber9Controller.text,
                                        "sra_no_of_packets_10":
                                        srapacketnumber10Controller.text,

                                        //sra list packet rate
                                        "sra_packet_rate_1":
                                        srapacketrate1Controller.text,
                                        "sra_packet_rate_2":
                                        srapacketrate2Controller.text,
                                        "sra_packet_rate_3":
                                        srapacketrate3Controller.text,
                                        "sra_packet_rate_4":
                                        srapacketrate4Controller.text,
                                        "sra_packet_rate_5":
                                        srapacketrate5Controller.text,
                                        "sra_packet_rate_6":
                                        srapacketrate6Controller.text,
                                        "sra_packet_rate_7":
                                        srapacketrate7Controller.text,
                                        "sra_packet_rate_8":
                                        srapacketrate8Controller.text,
                                        "sra_packet_rate_9":
                                        srapacketrate9Controller.text,
                                        "sra_packet_rate_10":
                                        srapacketrate10Controller.text,

                                        //Sra list amount
                                        "damaged_stock_2":
                                        sra2AmountController.text,
                                        "damaged_stock_3":
                                        sra3AmountController.text,
                                        "damaged_stock_4":
                                        sra4AmountController.text,
                                        "damaged_stock_5":
                                        sra5AmountController.text,
                                        "damaged_stock_6":
                                        sra6AmountController.text,
                                        "damaged_stock_7":
                                        sra7AmountController.text,
                                        "damaged_stock_8":
                                        sra8AmountController.text,
                                        "damaged_stock_9":
                                        sra9AmountController.text,
                                        "damaged_stock_10":
                                        sra10AmountController.text,

                                        "post_date": cash1DateController.text,
                                        "post_date2": cash2DateController.text,
                                        "post_date3": cash2DateController.text,
                                        "post_date4": cash4DateController.text,
                                        "sr_date": sra1DateController.text,
                                        "post_date5": cash5DateController.text,
                                        "post_date6": cash6DateController.text,
                                        "post_date7": cash7DateController.text,
                                        "post_date8": cash8DateController.text,
                                        "post_date9": cash9DateController.text,
                                        "post_date10": cash10DateController.text,
                                        "post_date11": cash11DateController.text,
                                        "post_date12": cash12DateController.text,
                                        "check_date": cheque1DateController.text,
                                        "check_date2": cheque2DateController.text,
                                        "check_date3": cheque3DateController.text,
                                        "check_date4": cheque4DateController.text,
                                        "check_date5": cheque5DateController.text,
                                        "check_date6": cheque6DateController.text,
                                        "check_date7": cheque7DateController.text,
                                        "check_date8": cheque8DateController.text,
                                        "check_date9": cheque9DateController.text,
                                        "check_date10":
                                        cheque10DateController.text,
                                        "check_date11":
                                        cheque11DateController.text,
                                        "check_date12":
                                        cheque12DateController.text,
                                        "chk_mr_date_1":
                                        cheque1MrDateController.text,
                                        "chk_mr_date_2":
                                        cheque2MrDateController.text,
                                        "chk_mr_date_3":
                                        cheque3MrDateController.text,
                                        "chk_mr_date_4":
                                        cheque4MrDateController.text,
                                        "chk_mr_date_5":
                                        cheque5MrDateController.text,
                                        "chk_mr_date_6":
                                        cheque6MrDateController.text,
                                        "chk_mr_date_7":
                                        cheque7MrDateController.text,
                                        "chk_mr_date_8":
                                        cheque8MrDateController.text,
                                        "chk_mr_date_9":
                                        cheque9MrDateController.text,
                                        "chk_mr_date_10":
                                        cheque10MrDateController.text,
                                        "chk_mr_date_11":
                                        cheque11MrDateController.text,
                                        "chk_mr_date_12":
                                        cheque12MrDateController.text,

                                        //"excell":"",
                                        "sales_team_remark":
                                        salesTeamRemarksController.text,
                                        "chk_mr_no": cheque1MrNoController.text,
                                        "chk_mr_no2": cheque2MrNoController.text,
                                        "chk_mr_no3": cheque3MrNoController.text,
                                        "chk_mr_no4": cheque4MrNoController.text,
                                        "chk_mr_no5": cheque5MrNoController.text,
                                        "chk_mr_no6": cheque6MrNoController.text,
                                        "chk_mr_no7": cheque7MrNoController.text,
                                        "chk_mr_no8": cheque8MrNoController.text,
                                        "chk_mr_no9": cheque9MrNoController.text,
                                        "chk_mr_no10":
                                        cheque10MrNoController.text,
                                        "chk_mr_no11":
                                        cheque11MrNoController.text,
                                        "chk_mr_no12":
                                        cheque12MrNoController.text,
                                        "cust_own_freezer":
                                        customerOwnedFreezerValue,
                                        "nuggets_270g_std": nuggets ? "Y" : "N",
                                        "crispy_poppers_250g_std":
                                        crispyPoppers ? "Y" : "N",
                                        "seekh_kabab_540g_ep":
                                        seekhKabab ? "Y" : "N",
                                        "zesty_fillet_550g_ep":
                                        zestyFillet ? "Y" : "N",
                                        "chicorn_fries_760g_ep":
                                        chiconFries ? "Y" : "N",
                                        "crispy_burger_patty_500g_std":
                                        crispyBurgerP ? "Y" : "N",
                                        "crispy_chicken_strips_600g_ep":
                                        crispyChickenS ? "Y" : "N",
                                        "chapli_kabab_296g_std":
                                        chapliKabab ? "Y" : "N",
                                        "wingers_600g_ep": wingers ? "Y" : "N",
                                        "kofta_800g_ep": kofta ? "Y" : "N",
                                        "f_bad_condition": fBadConditionValue,
                                        "f_good_condition": fGoodConditionValue
                                      };
                                      await rac.editSurveyForm(
                                          surveyData,
                                          context,
                                          widget.surveyData!.retailId!
                                              .toString());

                                    },
                                    icon: const Icon(Icons.update,
                                        color: ConstColors.white),
                                    name: "Update",
                                    colors: ConstColors.orange.shade600,
                                  );
                                }),
                          ),
                          SizedBox(
                            height: 30,
                          ),

                        ],
                      ),
                    ),
                    SizedBox(
                      height: 20,
                    ),
                    // Center(
                    //   child: ElevatedButton(
                    //     onPressed: () {
                    //       Navigator.push(
                    //         context,
                    //         MaterialPageRoute(builder: (context) => SurveyForm()),
                    //       );
                    //     },
                    //     style: ElevatedButton.styleFrom(
                    //       backgroundColor: Colors.blue, // Button color
                    //       foregroundColor: Colors.white, // Text color
                    //       padding: EdgeInsets.symmetric(
                    //           horizontal: 20, vertical: 12), // Padding
                    //       shape: RoundedRectangleBorder(
                    //         borderRadius:
                    //         BorderRadius.circular(10), // Rounded corners
                    //       ),
                    //       elevation: 5, // Shadow effect
                    //     ),
                    //     child: Text(
                    //       'Go to Survey Form',
                    //       style:
                    //       TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    //     ),
                    //   ),
                    // )
                  ],
                ),
              ),
            );
          }),
    );
  }

  Widget buildCash() {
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
                  controllerField: cash1NoController,
                  readonly: false,
                  label: "No",
                  radiusValue: 4,
                  keybord: TextInputType.number,
                ),
              ),
              SizedBox(
                height: 55,
                width: MediaQuery.of(context).size.width * 0.29,
                child: ReusableTextField(
                  controllerField: cash1AmountController,
                  readonly: false,
                  label: "Amount",
                  radiusValue: 4,
                  keybord: TextInputType.number,
                  onChanged: (p0) {
                    onChangedCallback();
                    onChangedDifference();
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
                  controllerField: cash1DateController,
                  sufixicon: IconButton(
                    onPressed: () async {
                      cash1DateController.text =
                      await selectDate(cash1AmountController.text);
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
                  controllerField: cash2NoController,
                  readonly: false,
                  label: "No",
                  radiusValue: 4,
                  keybord: TextInputType.number,
                ),
              ),
              SizedBox(
                height: 55,
                width: MediaQuery.of(context).size.width * 0.29,
                child: ReusableTextField(
                  controllerField: cash2AmountController,
                  readonly: false,
                  label: "Amount",
                  radiusValue: 4,
                  keybord: TextInputType.number,
                  onChanged: (p0) {
                    onChangedCallback();
                    onChangedDifference();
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
                  controllerField: cash2DateController,
                  sufixicon: IconButton(
                    onPressed: () async {
                      cash2DateController.text =
                      await selectDate(cash2AmountController.text);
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
                  controllerField: cash3NoController,
                  readonly: false,
                  label: "No",
                  radiusValue: 4,
                  keybord: TextInputType.number,
                ),
              ),
              SizedBox(
                height: 55,
                width: MediaQuery.of(context).size.width * 0.29,
                child: ReusableTextField(
                  controllerField: cash3AmountController,
                  readonly: false,
                  label: "Amount",
                  radiusValue: 4,
                  keybord: TextInputType.number,
                  onChanged: (p0) {
                    onChangedCallback();
                    onChangedDifference();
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
                  controllerField: cash3DateController,
                  sufixicon: IconButton(
                    onPressed: () async {
                      cash3DateController.text =
                      await selectDate(cash3AmountController.text);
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
                  controllerField: cash4NoController,
                  readonly: false,
                  label: "No",
                  radiusValue: 4,
                  keybord: TextInputType.number,
                ),
              ),
              SizedBox(
                height: 55,
                width: MediaQuery.of(context).size.width * 0.29,
                child: ReusableTextField(
                  controllerField: cash4AmountController,
                  readonly: false,
                  label: "Amount",
                  radiusValue: 4,
                  keybord: TextInputType.number,
                  onChanged: (p0) {
                    onChangedCallback();
                    onChangedDifference();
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
                  controllerField: cash4DateController,
                  sufixicon: IconButton(
                    onPressed: () async {
                      cash4DateController.text =
                      await selectDate(cash4AmountController.text);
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
                  controllerField: cash5NoController,
                  readonly: false,
                  label: "No",
                  radiusValue: 5,
                  keybord: TextInputType.number,
                ),
              ),
              SizedBox(
                height: 55,
                width: MediaQuery.of(context).size.width * 0.29,
                child: ReusableTextField(
                  controllerField: cash5AmountController,
                  readonly: false,
                  label: "Amount",
                  radiusValue: 5,
                  keybord: TextInputType.number,
                  onChanged: (p0) {
                    onChangedCallback();
                    onChangedDifference();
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
                  radiusValue: 5,
                  controllerField: cash5DateController,
                  sufixicon: IconButton(
                    onPressed: () async {
                      cash5DateController.text =
                      await selectDate(cash5AmountController.text);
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
                  controllerField: cash6NoController,
                  readonly: false,
                  label: "No",
                  radiusValue: 6,
                  keybord: TextInputType.number,
                ),
              ),
              SizedBox(
                height: 55,
                width: MediaQuery.of(context).size.width * 0.29,
                child: ReusableTextField(
                  controllerField: cash6AmountController,
                  readonly: false,
                  label: "Amount",
                  radiusValue: 6,
                  keybord: TextInputType.number,
                  onChanged: (p0) {
                    onChangedCallback();
                    onChangedDifference();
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
                  radiusValue: 6,
                  controllerField: cash6DateController,
                  sufixicon: IconButton(
                    onPressed: () async {
                      cash6DateController.text =
                      await selectDate(cash6AmountController.text);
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
                  controllerField: cash7NoController,
                  readonly: false,
                  label: "No",
                  radiusValue: 7,
                  keybord: TextInputType.number,
                ),
              ),
              SizedBox(
                height: 55,
                width: MediaQuery.of(context).size.width * 0.29,
                child: ReusableTextField(
                  controllerField: cash7AmountController,
                  readonly: false,
                  label: "Amount",
                  radiusValue: 7,
                  keybord: TextInputType.number,
                  onChanged: (p0) {
                    onChangedCallback();
                    onChangedDifference();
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
                  radiusValue: 7,
                  controllerField: cash7DateController,
                  sufixicon: IconButton(
                    onPressed: () async {
                      cash7DateController.text =
                      await selectDate(cash7AmountController.text);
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
                  controllerField: cash8NoController,
                  readonly: false,
                  label: "No",
                  radiusValue: 8,
                  keybord: TextInputType.number,
                ),
              ),
              SizedBox(
                height: 55,
                width: MediaQuery.of(context).size.width * 0.29,
                child: ReusableTextField(
                  controllerField: cash8AmountController,
                  readonly: false,
                  label: "Amount",
                  radiusValue: 8,
                  keybord: TextInputType.number,
                  onChanged: (p0) {
                    onChangedCallback();
                    onChangedDifference();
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
                  radiusValue: 8,
                  controllerField: cash8DateController,
                  sufixicon: IconButton(
                    onPressed: () async {
                      cash8DateController.text =
                      await selectDate(cash8AmountController.text);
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
                  controllerField: cash9NoController,
                  readonly: false,
                  label: "No",
                  radiusValue: 9,
                  keybord: TextInputType.number,
                ),
              ),
              SizedBox(
                height: 55,
                width: MediaQuery.of(context).size.width * 0.29,
                child: ReusableTextField(
                  controllerField: cash9AmountController,
                  readonly: false,
                  label: "Amount",
                  radiusValue: 9,
                  keybord: TextInputType.number,
                  onChanged: (p0) {
                    onChangedCallback();
                    onChangedDifference();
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
                  radiusValue: 9,
                  controllerField: cash9DateController,
                  sufixicon: IconButton(
                    onPressed: () async {
                      cash9DateController.text =
                      await selectDate(cash9AmountController.text);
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
                  controllerField: cash10NoController,
                  readonly: false,
                  label: "No",
                  radiusValue: 10,
                  keybord: TextInputType.number,
                ),
              ),
              SizedBox(
                height: 55,
                width: MediaQuery.of(context).size.width * 0.29,
                child: ReusableTextField(
                  controllerField: cash10AmountController,
                  readonly: false,
                  label: "Amount",
                  radiusValue: 10,
                  keybord: TextInputType.number,
                  onChanged: (p0) {
                    onChangedCallback();
                    onChangedDifference();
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
                  radiusValue: 10,
                  controllerField: cash10DateController,
                  sufixicon: IconButton(
                    onPressed: () async {
                      cash10DateController.text =
                      await selectDate(cash10AmountController.text);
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
                  controllerField: cash11NoController,
                  readonly: false,
                  label: "No",
                  radiusValue: 11,
                  keybord: TextInputType.number,
                ),
              ),
              SizedBox(
                height: 55,
                width: MediaQuery.of(context).size.width * 0.29,
                child: ReusableTextField(
                  controllerField: cash11AmountController,
                  readonly: false,
                  label: "Amount",
                  radiusValue: 11,
                  keybord: TextInputType.number,
                  onChanged: (p0) {
                    onChangedCallback();
                    onChangedDifference();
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
                  radiusValue: 11,
                  controllerField: cash11DateController,
                  sufixicon: IconButton(
                    onPressed: () async {
                      cash10DateController.text =
                      await selectDate(cash11AmountController.text);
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
                  controllerField: cash12NoController,
                  readonly: false,
                  label: "No",
                  radiusValue: 12,
                  keybord: TextInputType.number,
                ),
              ),
              SizedBox(
                height: 55,
                width: MediaQuery.of(context).size.width * 0.29,
                child: ReusableTextField(
                  controllerField: cash12AmountController,
                  readonly: false,
                  label: "Amount",
                  radiusValue: 12,
                  keybord: TextInputType.number,
                  onChanged: (p0) {
                    onChangedCallback();
                    onChangedDifference();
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
                  radiusValue: 12,
                  controllerField: cash12DateController,
                  sufixicon: IconButton(
                    onPressed: () async {
                      cash12DateController.text =
                      await selectDate(cash12AmountController.text);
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

  Widget buildTax() {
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
                  controllerField: tax1challanamountController,
                  readonly: false,
                  label: "Challan Amount",
                  radiusValue: 4,
                  onChanged: (p0) {
                    onChangedDifference();
                    setState(() {});
                  },
                  keybord: TextInputType.number,
                ),
              ),
              SizedBox(
                height: 55,
                width: MediaQuery.of(context).size.width * 0.44,
                child: ReusableTextField(
                  controllerField: taxchallanmonth1Controller,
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
                  controllerField: tax1fromDateController,
                  sufixicon: IconButton(
                    onPressed: () async {
                      tax1fromDateController.text =
                      await selectDate(tax1fromDateController.text);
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
                  controllerField: tax1toDateController,
                  sufixicon: IconButton(
                    onPressed: () async {
                      tax1toDateController.text =
                      await selectDate(tax1toDateController.text);
                    },
                    icon: const Icon(Icons.date_range),
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 10),
        const Divider(
          indent: 8,
          endIndent: 8,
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
                  controllerField: tax2challanamountController,
                  readonly: false,
                  label: "Challan Amount",
                  onChanged: (p0) {
                    onChangedDifference();
                    setState(() {});
                  },
                  radiusValue: 4,
                  keybord: TextInputType.number,
                ),
              ),
              SizedBox(
                height: 55,
                width: MediaQuery.of(context).size.width * 0.44,
                child: ReusableTextField(
                  controllerField: taxchallanmonth2Controller,
                  readonly: false,
                  label: "Tax Challan Month",
                  radiusValue: 4,
                  onChanged: (p0) {
                    //onChangedSra();
                    onChangedDifference();
                    setState(() {});
                  },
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
                  controllerField: tax2fromDateController,
                  sufixicon: IconButton(
                    onPressed: () async {
                      tax2fromDateController.text =
                      await selectDate(tax2fromDateController.text);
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
                  controllerField: tax2toDateController,
                  sufixicon: IconButton(
                    onPressed: () async {
                      tax2toDateController.text =
                      await selectDate(tax2toDateController.text);
                    },
                    icon: const Icon(Icons.date_range),
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 10),
        const Divider(
          indent: 8,
          endIndent: 8,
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
                  controllerField: tax3challanamountController,
                  readonly: false,
                  label: "Challan Amount",
                  onChanged: (p0) {
                    onChangedDifference();
                    setState(() {});
                  },
                  radiusValue: 4,
                  keybord: TextInputType.number,
                ),
              ),
              SizedBox(
                height: 55,
                width: MediaQuery.of(context).size.width * 0.44,
                child: ReusableTextField(
                  controllerField: taxchallanmonth3Controller,
                  readonly: false,
                  label: "Tax Challan Month",
                  radiusValue: 4,
                  onChanged: (p0) {
                    //onChangedSra();
                    onChangedDifference();
                    setState(() {});
                  },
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
                  controllerField: tax3fromDateController,
                  sufixicon: IconButton(
                    onPressed: () async {
                      tax3fromDateController.text =
                      await selectDate(tax3fromDateController.text);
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
                  controllerField: tax3toDateController,
                  sufixicon: IconButton(
                    onPressed: () async {
                      tax3toDateController.text =
                      await selectDate(tax3toDateController.text);
                    },
                    icon: const Icon(Icons.date_range),
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 10),
        const Divider(
          indent: 8,
          endIndent: 8,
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
                  controllerField: tax4challanamountController,
                  readonly: false,
                  label: "Challan Amount",
                  onChanged: (p0) {
                    onChangedDifference();
                    setState(() {});
                  },
                  radiusValue: 4,
                  keybord: TextInputType.number,
                ),
              ),
              SizedBox(
                height: 55,
                width: MediaQuery.of(context).size.width * 0.44,
                child: ReusableTextField(
                  controllerField: taxchallanmonth4Controller,
                  readonly: false,
                  label: "Tax Challan Month",
                  radiusValue: 4,
                  onChanged: (p0) {
                    //onChangedSra();
                    onChangedDifference();
                    setState(() {});
                  },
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
                  controllerField: tax4fromDateController,
                  sufixicon: IconButton(
                    onPressed: () async {
                      tax4fromDateController.text =
                      await selectDate(tax4fromDateController.text);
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
                  controllerField: tax4toDateController,
                  sufixicon: IconButton(
                    onPressed: () async {
                      tax4toDateController.text =
                      await selectDate(tax4toDateController.text);
                    },
                    icon: const Icon(Icons.date_range),
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 10),
        const Divider(
          indent: 8,
          endIndent: 8,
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
                  controllerField: tax5challanamountController,
                  readonly: false,
                  label: "Challan Amount",
                  onChanged: (p0) {
                    onChangedDifference();
                    setState(() {});
                  },
                  radiusValue: 4,
                  keybord: TextInputType.number,
                ),
              ),
              SizedBox(
                height: 55,
                width: MediaQuery.of(context).size.width * 0.44,
                child: ReusableTextField(
                  controllerField: taxchallanmonth5Controller,
                  readonly: false,
                  label: "Tax Challan Month",
                  radiusValue: 4,
                  onChanged: (p0) {
                    // onChangedSra();
                    onChangedDifference();
                    setState(() {});
                  },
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
                  controllerField: tax5fromDateController,
                  sufixicon: IconButton(
                    onPressed: () async {
                      tax5fromDateController.text =
                      await selectDate(tax5fromDateController.text);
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
                  controllerField: tax5toDateController,
                  sufixicon: IconButton(
                    onPressed: () async {
                      tax5toDateController.text =
                      await selectDate(tax5toDateController.text);
                    },
                    icon: const Icon(Icons.date_range),
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 10),
        const Divider(
          indent: 8,
          endIndent: 8,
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
                  controllerField: tax6challanamountController,
                  readonly: false,
                  label: "Challan Amount",
                  onChanged: (p0) {
                    onChangedDifference();
                    setState(() {});
                  },
                  radiusValue: 4,
                  keybord: TextInputType.number,
                ),
              ),
              SizedBox(
                height: 55,
                width: MediaQuery.of(context).size.width * 0.44,
                child: ReusableTextField(
                  controllerField: taxchallanmonth6Controller,
                  readonly: false,
                  label: "Tax Challan Month",
                  radiusValue: 4,
                  onChanged: (p0) {
                    // onChangedSra();
                    onChangedDifference();
                    setState(() {});
                  },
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
                  controllerField: tax6fromDateController,
                  sufixicon: IconButton(
                    onPressed: () async {
                      tax6fromDateController.text =
                      await selectDate(tax6fromDateController.text);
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
                  controllerField: tax6toDateController,
                  sufixicon: IconButton(
                    onPressed: () async {
                      tax6toDateController.text =
                      await selectDate(tax6toDateController.text);
                    },
                    icon: const Icon(Icons.date_range),
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 10),
        const Divider(
          indent: 8,
          endIndent: 8,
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
                  controllerField: tax7challanamountController,
                  readonly: false,
                  label: "Challan Amount",
                  onChanged: (p0) {
                    onChangedDifference();
                    setState(() {});
                  },
                  radiusValue: 4,
                  keybord: TextInputType.number,
                ),
              ),
              SizedBox(
                height: 55,
                width: MediaQuery.of(context).size.width * 0.44,
                child: ReusableTextField(
                  controllerField: taxchallanmonth7Controller,
                  readonly: false,
                  label: "Tax Challan Month",
                  radiusValue: 4,
                  onChanged: (p0) {
                    // onChangedSra();
                    onChangedDifference();
                    setState(() {});
                  },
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
                  controllerField: tax7fromDateController,
                  sufixicon: IconButton(
                    onPressed: () async {
                      tax7fromDateController.text =
                      await selectDate(tax7fromDateController.text);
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
                  controllerField: tax7toDateController,
                  sufixicon: IconButton(
                    onPressed: () async {
                      tax7toDateController.text =
                      await selectDate(tax7toDateController.text);
                    },
                    icon: const Icon(Icons.date_range),
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 10),
        const Divider(
          indent: 8,
          endIndent: 8,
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
                  controllerField: tax8challanamountController,
                  readonly: false,
                  label: "Challan Amount",
                  onChanged: (p0) {
                    onChangedDifference();
                    setState(() {});
                  },
                  radiusValue: 4,
                  keybord: TextInputType.number,
                ),
              ),
              SizedBox(
                height: 55,
                width: MediaQuery.of(context).size.width * 0.44,
                child: ReusableTextField(
                  controllerField: taxchallanmonth8Controller,
                  readonly: false,
                  label: "Tax Challan Month",
                  radiusValue: 4,
                  onChanged: (p0) {
                    // onChangedSra();
                    onChangedDifference();
                    setState(() {});
                  },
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
                  controllerField: tax8fromDateController,
                  sufixicon: IconButton(
                    onPressed: () async {
                      tax8fromDateController.text =
                      await selectDate(tax8fromDateController.text);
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
                  controllerField: tax8toDateController,
                  sufixicon: IconButton(
                    onPressed: () async {
                      tax8toDateController.text =
                      await selectDate(tax8toDateController.text);
                    },
                    icon: const Icon(Icons.date_range),
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 10),
        const Divider(
          indent: 8,
          endIndent: 8,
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
                  controllerField: tax9challanamountController,
                  readonly: false,
                  label: "Challan Amount",
                  onChanged: (p0) {
                    onChangedDifference();
                    setState(() {});
                  },
                  radiusValue: 4,
                  keybord: TextInputType.number,
                ),
              ),
              SizedBox(
                height: 55,
                width: MediaQuery.of(context).size.width * 0.44,
                child: ReusableTextField(
                  controllerField: taxchallanmonth9Controller,
                  readonly: false,
                  label: "Tax Challan Month",
                  radiusValue: 4,
                  onChanged: (p0) {
                    // onChangedSra();
                    onChangedDifference();
                    setState(() {});
                  },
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
                  controllerField: tax9fromDateController,
                  sufixicon: IconButton(
                    onPressed: () async {
                      tax9fromDateController.text =
                      await selectDate(tax9fromDateController.text);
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
                  controllerField: tax9toDateController,
                  sufixicon: IconButton(
                    onPressed: () async {
                      tax9toDateController.text =
                      await selectDate(tax9toDateController.text);
                    },
                    icon: const Icon(Icons.date_range),
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 10),
        const Divider(
          indent: 8,
          endIndent: 8,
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
                  controllerField: tax10challanamountController,
                  readonly: false,
                  label: "Challan Amount",
                  onChanged: (p0) {
                    onChangedDifference();
                    setState(() {});
                  },
                  radiusValue: 4,
                  keybord: TextInputType.number,
                ),
              ),
              SizedBox(
                height: 55,
                width: MediaQuery.of(context).size.width * 0.44,
                child: ReusableTextField(
                  controllerField: taxchallanmonth10Controller,
                  readonly: false,
                  label: "Tax Challan Month",
                  radiusValue: 4,
                  onChanged: (p0) {
                    // onChangedSra();
                    onChangedDifference();
                    setState(() {});
                  },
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
                  controllerField: tax10fromDateController,
                  sufixicon: IconButton(
                    onPressed: () async {
                      tax10fromDateController.text =
                      await selectDate(tax10fromDateController.text);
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
                  controllerField: tax10toDateController,
                  sufixicon: IconButton(
                    onPressed: () async {
                      tax10toDateController.text =
                      await selectDate(tax10toDateController.text);
                    },
                    icon: const Icon(Icons.date_range),
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
      ],
    );
  }

  Widget buildSra() {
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
                  controllerField: sra1NoController,
                  readonly: false,
                  label: "SRA No#",
                  radiusValue: 4,
                  keybord: TextInputType.number,
                ),
              ),
              SizedBox(
                height: 55,
                width: MediaQuery.of(context).size.width * 0.44,
                child: ReusableTextField(
                  readonly: true,
                  label: "Date",
                  radiusValue: 4,
                  controllerField: sra1DateController,
                  sufixicon: IconButton(
                    onPressed: () async {
                      sra1DateController.text =
                      await selectDate(sra1DateController.text);
                    },
                    icon: const Icon(Icons.date_range),
                  ),
                ),
              ),
              const SizedBox(height: 10),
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
                  controllerField: sraproductname1Controller,
                  readonly: false,
                  label: "SRA Product Name",
                  radiusValue: 4,
                  onChanged: (p0) {
                    // onChangedSra();
                    onChangedDifference();
                    setState(() {});
                  },
                  keybord: TextInputType.name,
                ),
              ),
              SizedBox(
                height: 55,
                width: MediaQuery.of(context).size.width * 0.44,
                child: ReusableTextField(
                  controllerField: srapacketnumber1Controller,
                  readonly: false,
                  label: "No. of Packets",
                  radiusValue: 4,
                  keybord: TextInputType.number,
                  onChanged: (p) {
                    calculateAllPacketRates();
                    onChangedCallback();
                    onChangedDifference();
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
                  controllerField: srapacketrate1Controller,
                  readonly: false,
                  label: "Packet Rate",
                  radiusValue: 4,
                  keybord: TextInputType.number,
                  onChanged: (p) {
                    calculateAllPacketRates();
                    onChangedCallback();
                    onChangedDifference();
                    setState(() {});
                    setState(() {});
                    //print("no of packet rate ${differenceController.text}");
                  },
                ),
              ),
              SizedBox(
                height: 55,
                width: MediaQuery.of(context).size.width * 0.44,
                child: ReusableTextField(
                  controllerField: sra1AmountController,
                  readonly: true,
                  label: "Amount",
                  radiusValue: 4,
                  onChanged: (p0) {
                    onChangedCallback();
                    onChangedDifference();
                    setState(() {});
                  },
                  keybord: TextInputType.number,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 10),
        const Divider(
          indent: 8,
          endIndent: 8,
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
                  controllerField: sra2NoController,
                  readonly: false,
                  label: "SRA No#",
                  radiusValue: 4,
                  keybord: TextInputType.number,
                ),
              ),
              SizedBox(
                height: 55,
                width: MediaQuery.of(context).size.width * 0.44,
                child: ReusableTextField(
                  readonly: true,
                  label: "Date",
                  radiusValue: 4,
                  controllerField: sra2DateController,
                  sufixicon: IconButton(
                    onPressed: () async {
                      sra2DateController.text =
                      await selectDate(sra2DateController.text);
                    },
                    icon: const Icon(Icons.date_range),
                  ),
                ),
              ),
              const SizedBox(height: 10),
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
                  controllerField: sraproductname2Controller,
                  readonly: false,
                  label: "SRA Product Name",
                  radiusValue: 4,
                  onChanged: (p0) {
                    // onChangedSra();
                    onChangedDifference();
                    setState(() {});
                  },
                  keybord: TextInputType.name,
                ),
              ),
              SizedBox(
                height: 55,
                width: MediaQuery.of(context).size.width * 0.44,
                child: ReusableTextField(
                  controllerField: srapacketnumber2Controller,
                  readonly: false,
                  label: "No. of Packets",
                  radiusValue: 4,
                  keybord: TextInputType.number,
                  onChanged: (p) {
                    calculateAllPacketRates();
                    onChangedCallback();
                    onChangedDifference();
                    setState(() {});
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
                  controllerField: srapacketrate2Controller,
                  readonly: false,
                  label: "Packet Rate",
                  radiusValue: 4,
                  keybord: TextInputType.number,
                  onChanged: (p) {
                    calculateAllPacketRates();
                    onChangedCallback();
                    onChangedDifference();
                    setState(() {});
                    setState(() {});
                  },
                ),
              ),
              SizedBox(
                height: 55,
                width: MediaQuery.of(context).size.width * 0.44,
                child: ReusableTextField(
                  controllerField: sra2AmountController,
                  readonly: true,
                  label: "Amount",
                  radiusValue: 4,
                  onChanged: (p0) {
                    onChangedCallback();
                    onChangedDifference();
                    setState(() {});
                  },
                  keybord: TextInputType.number,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 10),
        const Divider(
          indent: 8,
          endIndent: 8,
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
                  controllerField: sra3NoController,
                  readonly: false,
                  label: "SRA No#",
                  radiusValue: 4,
                  keybord: TextInputType.number,
                ),
              ),
              SizedBox(
                height: 55,
                width: MediaQuery.of(context).size.width * 0.44,
                child: ReusableTextField(
                  readonly: true,
                  label: "Date",
                  radiusValue: 4,
                  controllerField: sra3DateController,
                  sufixicon: IconButton(
                    onPressed: () async {
                      sra3DateController.text =
                      await selectDate(sra3DateController.text);
                    },
                    icon: const Icon(Icons.date_range),
                  ),
                ),
              ),
              const SizedBox(height: 10),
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
                  controllerField: sraproductname3Controller,
                  readonly: false,
                  label: "SRA Product Name",
                  radiusValue: 4,
                  onChanged: (p0) {
                    // onChangedSra();
                    onChangedDifference();
                    setState(() {});
                  },
                  keybord: TextInputType.name,
                ),
              ),
              SizedBox(
                height: 55,
                width: MediaQuery.of(context).size.width * 0.44,
                child: ReusableTextField(
                  controllerField: srapacketnumber3Controller,
                  readonly: false,
                  label: "No. of Packets",
                  radiusValue: 4,
                  keybord: TextInputType.number,
                  onChanged: (p) {
                    calculateAllPacketRates();
                    onChangedCallback();
                    onChangedDifference();
                    setState(() {});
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
                  controllerField: srapacketrate3Controller,
                  readonly: false,
                  label: "Packet Rate",
                  radiusValue: 4,
                  keybord: TextInputType.number,
                  onChanged: (p) {
                    calculateAllPacketRates();
                    onChangedCallback();
                    onChangedDifference();
                    setState(() {});
                    setState(() {});
                  },
                ),
              ),
              SizedBox(
                height: 55,
                width: MediaQuery.of(context).size.width * 0.44,
                child: ReusableTextField(
                  controllerField: sra3AmountController,
                  readonly: true,
                  label: "Amount",
                  radiusValue: 4,
                  onChanged: (p0) {
                    onChangedCallback();
                    onChangedDifference();
                    setState(() {});
                  },
                  keybord: TextInputType.number,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 10),
        const Divider(
          indent: 8,
          endIndent: 8,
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
                  controllerField: sra4NoController,
                  readonly: false,
                  label: "SRA No#",
                  radiusValue: 4,
                  keybord: TextInputType.number,
                ),
              ),
              SizedBox(
                height: 55,
                width: MediaQuery.of(context).size.width * 0.44,
                child: ReusableTextField(
                  readonly: true,
                  label: "Date",
                  radiusValue: 4,
                  controllerField: sra4DateController,
                  sufixicon: IconButton(
                    onPressed: () async {
                      sra4DateController.text =
                      await selectDate(sra4DateController.text);
                    },
                    icon: const Icon(Icons.date_range),
                  ),
                ),
              ),
              const SizedBox(height: 10),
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
                  controllerField: sraproductname4Controller,
                  readonly: false,
                  label: "SRA Product Name",
                  radiusValue: 4,
                  onChanged: (p0) {
                    // onChangedSra();
                    onChangedDifference();
                    setState(() {});
                  },
                  keybord: TextInputType.name,
                ),
              ),
              SizedBox(
                height: 55,
                width: MediaQuery.of(context).size.width * 0.44,
                child: ReusableTextField(
                  controllerField: srapacketnumber4Controller,
                  readonly: false,
                  label: "No. of Packets",
                  radiusValue: 4,
                  keybord: TextInputType.number,
                  onChanged: (p) {
                    calculateAllPacketRates();
                    onChangedCallback();
                    onChangedDifference();
                    setState(() {});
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
                  controllerField: srapacketrate4Controller,
                  readonly: false,
                  label: "Packet Rate",
                  radiusValue: 4,
                  keybord: TextInputType.number,
                  onChanged: (p) {
                    calculateAllPacketRates();
                    onChangedCallback();
                    onChangedDifference();
                    setState(() {});
                    setState(() {});
                  },
                ),
              ),
              SizedBox(
                height: 55,
                width: MediaQuery.of(context).size.width * 0.44,
                child: ReusableTextField(
                  controllerField: sra4AmountController,
                  readonly: true,
                  label: "Amount",
                  radiusValue: 4,
                  onChanged: (p0) {
                    onChangedCallback();
                    onChangedDifference();
                    setState(() {});
                  },
                  keybord: TextInputType.number,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 10),
        const Divider(
          indent: 8,
          endIndent: 8,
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
                  controllerField: sra5NoController,
                  readonly: false,
                  label: "SRA No#",
                  radiusValue: 4,
                  keybord: TextInputType.number,
                ),
              ),
              SizedBox(
                height: 55,
                width: MediaQuery.of(context).size.width * 0.44,
                child: ReusableTextField(
                  readonly: true,
                  label: "Date",
                  radiusValue: 4,
                  controllerField: sra5DateController,
                  sufixicon: IconButton(
                    onPressed: () async {
                      sra5DateController.text =
                      await selectDate(sra5DateController.text);
                    },
                    icon: const Icon(Icons.date_range),
                  ),
                ),
              ),
              const SizedBox(height: 10),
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
                  controllerField: sraproductname5Controller,
                  readonly: false,
                  label: "SRA Product Name",
                  radiusValue: 4,
                  onChanged: (p0) {
                    // onChangedSra();
                    onChangedDifference();
                    setState(() {});
                  },
                  keybord: TextInputType.name,
                ),
              ),
              SizedBox(
                height: 55,
                width: MediaQuery.of(context).size.width * 0.44,
                child: ReusableTextField(
                  controllerField: srapacketnumber5Controller,
                  readonly: false,
                  label: "No. of Packets",
                  radiusValue: 4,
                  keybord: TextInputType.number,
                  onChanged: (p) {
                    calculateAllPacketRates();
                    onChangedCallback();
                    onChangedDifference();
                    setState(() {});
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
                  controllerField: srapacketrate5Controller,
                  readonly: false,
                  label: "Packet Rate",
                  radiusValue: 4,
                  keybord: TextInputType.number,
                  onChanged: (p) {
                    calculateAllPacketRates();
                    onChangedCallback();
                    onChangedDifference();
                    setState(() {});
                    setState(() {});
                  },
                ),
              ),
              SizedBox(
                height: 55,
                width: MediaQuery.of(context).size.width * 0.44,
                child: ReusableTextField(
                  controllerField: sra5AmountController,
                  readonly: true,
                  label: "Amount",
                  radiusValue: 4,
                  onChanged: (p0) {
                    onChangedCallback();
                    onChangedDifference();
                    setState(() {});
                  },
                  keybord: TextInputType.number,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 10),
        const Divider(
          indent: 8,
          endIndent: 8,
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
                  controllerField: sra6NoController,
                  readonly: false,
                  label: "SRA No#",
                  radiusValue: 4,
                  keybord: TextInputType.number,
                ),
              ),
              SizedBox(
                height: 55,
                width: MediaQuery.of(context).size.width * 0.44,
                child: ReusableTextField(
                  readonly: true,
                  label: "Date",
                  radiusValue: 4,
                  controllerField: sra6DateController,
                  sufixicon: IconButton(
                    onPressed: () async {
                      sra6DateController.text =
                      await selectDate(sra6DateController.text);
                    },
                    icon: const Icon(Icons.date_range),
                  ),
                ),
              ),
              const SizedBox(height: 10),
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
                  controllerField: sraproductname6Controller,
                  readonly: false,
                  label: "SRA Product Name",
                  radiusValue: 4,
                  onChanged: (p0) {
                    // onChangedSra();
                    onChangedDifference();
                    setState(() {});
                  },
                  keybord: TextInputType.name,
                ),
              ),
              SizedBox(
                height: 55,
                width: MediaQuery.of(context).size.width * 0.44,
                child: ReusableTextField(
                  controllerField: srapacketnumber6Controller,
                  readonly: false,
                  label: "No. of Packets",
                  radiusValue: 4,
                  keybord: TextInputType.number,
                  onChanged: (p) {
                    calculateAllPacketRates();
                    onChangedCallback();
                    onChangedDifference();
                    setState(() {});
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
                  controllerField: srapacketrate6Controller,
                  readonly: false,
                  label: "Packet Rate",
                  radiusValue: 4,
                  keybord: TextInputType.number,
                  onChanged: (p) {
                    calculateAllPacketRates();
                    onChangedCallback();
                    onChangedDifference();
                    setState(() {});
                    setState(() {});
                  },
                ),
              ),
              SizedBox(
                height: 55,
                width: MediaQuery.of(context).size.width * 0.44,
                child: ReusableTextField(
                  controllerField: sra6AmountController,
                  readonly: true,
                  label: "Amount",
                  radiusValue: 4,
                  onChanged: (p0) {
                    onChangedCallback();
                    onChangedDifference();
                    setState(() {});
                  },
                  keybord: TextInputType.number,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 10),
        const Divider(
          indent: 8,
          endIndent: 8,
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
                  controllerField: sra7NoController,
                  readonly: false,
                  label: "SRA No#",
                  radiusValue: 4,
                  keybord: TextInputType.number,
                ),
              ),
              SizedBox(
                height: 55,
                width: MediaQuery.of(context).size.width * 0.44,
                child: ReusableTextField(
                  readonly: true,
                  label: "Date",
                  radiusValue: 4,
                  controllerField: sra7DateController,
                  sufixicon: IconButton(
                    onPressed: () async {
                      sra7DateController.text =
                      await selectDate(sra7DateController.text);
                    },
                    icon: const Icon(Icons.date_range),
                  ),
                ),
              ),
              const SizedBox(height: 10),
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
                  controllerField: sraproductname7Controller,
                  readonly: false,
                  label: "SRA Product Name",
                  radiusValue: 4,
                  onChanged: (p0) {
                    // onChangedSra();
                    onChangedDifference();
                    setState(() {});
                  },
                  keybord: TextInputType.name,
                ),
              ),
              SizedBox(
                height: 55,
                width: MediaQuery.of(context).size.width * 0.44,
                child: ReusableTextField(
                  controllerField: srapacketnumber7Controller,
                  readonly: false,
                  label: "No. of Packets",
                  radiusValue: 4,
                  keybord: TextInputType.number,
                  onChanged: (p) {
                    calculateAllPacketRates();
                    onChangedCallback();
                    onChangedDifference();
                    setState(() {});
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
                  controllerField: srapacketrate7Controller,
                  readonly: false,
                  label: "Packet Rate",
                  radiusValue: 4,
                  keybord: TextInputType.number,
                  onChanged: (p) {
                    calculateAllPacketRates();
                    onChangedCallback();
                    onChangedDifference();
                    setState(() {});
                    setState(() {});
                  },
                ),
              ),
              SizedBox(
                height: 55,
                width: MediaQuery.of(context).size.width * 0.44,
                child: ReusableTextField(
                  controllerField: sra7AmountController,
                  readonly: true,
                  label: "Amount",
                  radiusValue: 4,
                  onChanged: (p0) {
                    onChangedCallback();
                    onChangedDifference();
                    setState(() {});
                  },
                  keybord: TextInputType.number,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 10),
        const Divider(
          indent: 8,
          endIndent: 8,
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
                  controllerField: sra8NoController,
                  readonly: false,
                  label: "SRA No#",
                  radiusValue: 4,
                  keybord: TextInputType.number,
                ),
              ),
              SizedBox(
                height: 55,
                width: MediaQuery.of(context).size.width * 0.44,
                child: ReusableTextField(
                  readonly: true,
                  label: "Date",
                  radiusValue: 4,
                  controllerField: sra8DateController,
                  sufixicon: IconButton(
                    onPressed: () async {
                      sra8DateController.text =
                      await selectDate(sra8DateController.text);
                    },
                    icon: const Icon(Icons.date_range),
                  ),
                ),
              ),
              const SizedBox(height: 10),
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
                  controllerField: sraproductname8Controller,
                  readonly: false,
                  label: "SRA Product Name",
                  radiusValue: 4,
                  onChanged: (p0) {
                    // onChangedSra();
                    onChangedDifference();
                    setState(() {});
                  },
                  keybord: TextInputType.name,
                ),
              ),
              SizedBox(
                height: 55,
                width: MediaQuery.of(context).size.width * 0.44,
                child: ReusableTextField(
                  controllerField: srapacketnumber8Controller,
                  readonly: false,
                  label: "No. of Packets",
                  radiusValue: 4,
                  keybord: TextInputType.number,
                  onChanged: (p) {
                    calculateAllPacketRates();
                    onChangedCallback();
                    onChangedDifference();
                    setState(() {});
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
                  controllerField: srapacketrate8Controller,
                  readonly: false,
                  label: "Packet Rate",
                  radiusValue: 4,
                  keybord: TextInputType.number,
                  onChanged: (p) {
                    calculateAllPacketRates();
                  },
                ),
              ),
              SizedBox(
                height: 55,
                width: MediaQuery.of(context).size.width * 0.44,
                child: ReusableTextField(
                  controllerField: sra8AmountController,
                  readonly: true,
                  label: "Amount",
                  radiusValue: 4,
                  onChanged: (p0) {
                    onChangedCallback();
                    onChangedDifference();
                    setState(() {});
                  },
                  keybord: TextInputType.number,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 10),
        const Divider(
          indent: 8,
          endIndent: 8,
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
                  controllerField: sra9NoController,
                  readonly: false,
                  label: "SRA No#",
                  radiusValue: 4,
                  keybord: TextInputType.number,
                ),
              ),
              SizedBox(
                height: 55,
                width: MediaQuery.of(context).size.width * 0.44,
                child: ReusableTextField(
                  readonly: true,
                  label: "Date",
                  radiusValue: 4,
                  controllerField: sra9DateController,
                  sufixicon: IconButton(
                    onPressed: () async {
                      sra9DateController.text =
                      await selectDate(sra9DateController.text);
                    },
                    icon: const Icon(Icons.date_range),
                  ),
                ),
              ),
              const SizedBox(height: 10),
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
                  controllerField: sraproductname9Controller,
                  readonly: false,
                  label: "SRA Product Name",
                  radiusValue: 4,
                  onChanged: (p0) {
                    // onChangedSra();
                    onChangedDifference();
                    setState(() {});
                  },
                  keybord: TextInputType.name,
                ),
              ),
              SizedBox(
                height: 55,
                width: MediaQuery.of(context).size.width * 0.44,
                child: ReusableTextField(
                  controllerField: srapacketnumber9Controller,
                  readonly: false,
                  label: "No. of Packets",
                  radiusValue: 4,
                  keybord: TextInputType.number,
                  onChanged: (p) {
                    calculateAllPacketRates();
                    onChangedCallback();
                    onChangedDifference();
                    setState(() {});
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
                  controllerField: srapacketrate9Controller,
                  readonly: false,
                  label: "Packet Rate",
                  radiusValue: 4,
                  keybord: TextInputType.number,
                  onChanged: (p) {
                    calculateAllPacketRates();
                    onChangedCallback();
                    onChangedDifference();
                    setState(() {});
                    setState(() {});
                  },
                ),
              ),
              SizedBox(
                height: 55,
                width: MediaQuery.of(context).size.width * 0.44,
                child: ReusableTextField(
                  controllerField: sra9AmountController,
                  readonly: true,
                  label: "Amount",
                  radiusValue: 4,
                  onChanged: (p0) {
                    onChangedCallback();
                    onChangedDifference();
                    setState(() {});
                  },
                  keybord: TextInputType.number,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 10),
        const Divider(
          indent: 8,
          endIndent: 8,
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
                  controllerField: sra10NoController,
                  readonly: false,
                  label: "SRA No#",
                  radiusValue: 4,
                  keybord: TextInputType.number,
                ),
              ),
              SizedBox(
                height: 55,
                width: MediaQuery.of(context).size.width * 0.44,
                child: ReusableTextField(
                  readonly: true,
                  label: "Date",
                  radiusValue: 4,
                  controllerField: sra10DateController,
                  sufixicon: IconButton(
                    onPressed: () async {
                      sra10DateController.text =
                      await selectDate(sra10DateController.text);
                    },
                    icon: const Icon(Icons.date_range),
                  ),
                ),
              ),
              const SizedBox(height: 10),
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
                  controllerField: sraproductname10Controller,
                  readonly: false,
                  label: "SRA Product Name",
                  radiusValue: 4,
                  onChanged: (p0) {
                    // onChangedSra();
                    onChangedDifference();
                    setState(() {});
                  },
                  keybord: TextInputType.name,
                ),
              ),
              SizedBox(
                height: 55,
                width: MediaQuery.of(context).size.width * 0.44,
                child: ReusableTextField(
                  controllerField: srapacketnumber10Controller,
                  readonly: false,
                  label: "No. of Packets",
                  radiusValue: 4,
                  keybord: TextInputType.number,
                  onChanged: (p) {
                    calculateAllPacketRates();
                    onChangedCallback();
                    onChangedDifference();
                    setState(() {});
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
                  controllerField: srapacketrate10Controller,
                  readonly: false,
                  label: "Packet Rate",
                  radiusValue: 4,
                  keybord: TextInputType.number,
                  onChanged: (p) {
                    calculateAllPacketRates();
                    onChangedCallback();
                    onChangedDifference();
                    setState(() {});
                    setState(() {});
                  },
                ),
              ),
              SizedBox(
                height: 55,
                width: MediaQuery.of(context).size.width * 0.44,
                child: ReusableTextField(
                  controllerField: sra10AmountController,
                  readonly: true,
                  label: "Amount",
                  radiusValue: 4,
                  onChanged: (p) {
                    calculateAllPacketRates();
                    onChangedCallback();
                    onChangedDifference();
                    setState(() {});
                  },
                  keybord: TextInputType.number,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        SizedBox(
          height: 60,
          width: 355,
          child: ReusableTextField(
            controllerField: alltotalamountController,
            readonly: true,
            radiusValue: 4.0,
            label: "Total Amount",
          ),
        ),
      ],
    );
  }

  Widget buildCheque() {
    return Padding(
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
                    controllerField: cheque1MrNoController,
                    readonly: false,
                    label: "MR No",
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
                    controllerField: cheque1MrDateController,
                    sufixicon: IconButton(
                      onPressed: () async {
                        cheque1MrDateController.text =
                        await selectDate(cheque1AmountController.text);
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
                    controllerField: cheque1NoController,
                    readonly: false,
                    label: "No",
                    radiusValue: 4,
                    keybord: TextInputType.number,
                  ),
                ),
                SizedBox(
                  height: 55,
                  width: MediaQuery.of(context).size.width * 0.29,
                  child: ReusableTextField(
                    controllerField: cheque1AmountController,
                    readonly: false,
                    label: "Amount",
                    radiusValue: 4,
                    onChanged: (p0) {
                      onChangedCallback();
                      onChangedDifference();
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
                    controllerField: cheque1DateController,
                    sufixicon: IconButton(
                      onPressed: () async {
                        cheque1DateController.text =
                        await selectDate(cheque1AmountController.text);
                      },
                      icon: const Icon(Icons.date_range),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          const Divider(),
          const SizedBox(height: 10),
          SizedBox(
            width: MediaQuery.of(context).size.width * 0.9,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                SizedBox(
                  width: MediaQuery.of(context).size.width * 0.44,
                  height: 55,
                  child: ReusableTextField(
                    controllerField: cheque2MrNoController,
                    readonly: false,
                    label: "MR No",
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
                    controllerField: cheque2MrDateController,
                    sufixicon: IconButton(
                      onPressed: () async {
                        cheque2MrDateController.text =
                        await selectDate(cheque2AmountController.text);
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
                    controllerField: cheque2NoController,
                    readonly: false,
                    label: "No",
                    radiusValue: 4,
                    keybord: TextInputType.number,
                  ),
                ),
                SizedBox(
                  height: 55,
                  width: MediaQuery.of(context).size.width * 0.29,
                  child: ReusableTextField(
                    controllerField: cheque2AmountController,
                    readonly: false,
                    label: "Amount",
                    radiusValue: 4,
                    onChanged: (p0) {
                      onChangedCallback();
                      onChangedDifference();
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
                    controllerField: cheque2DateController,
                    sufixicon: IconButton(
                      onPressed: () async {
                        cheque2DateController.text =
                        await selectDate(cheque2AmountController.text);
                      },
                      icon: const Icon(Icons.date_range),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          const Divider(),
          const SizedBox(height: 10),
          SizedBox(
            width: MediaQuery.of(context).size.width * 0.9,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                SizedBox(
                  width: MediaQuery.of(context).size.width * 0.44,
                  height: 55,
                  child: ReusableTextField(
                    controllerField: cheque3MrNoController,
                    readonly: false,
                    label: "MR No",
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
                    controllerField: cheque3MrDateController,
                    sufixicon: IconButton(
                      onPressed: () async {
                        cheque3MrDateController.text =
                        await selectDate(cheque3AmountController.text);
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
                    controllerField: cheque3NoController,
                    readonly: false,
                    label: "No",
                    radiusValue: 4,
                    keybord: TextInputType.number,
                  ),
                ),
                SizedBox(
                  height: 55,
                  width: MediaQuery.of(context).size.width * 0.29,
                  child: ReusableTextField(
                    controllerField: cheque3AmountController,
                    readonly: false,
                    label: "Amount",
                    radiusValue: 4,
                    onChanged: (p0) {
                      onChangedCallback();
                      onChangedDifference();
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
                    controllerField: cheque3DateController,
                    sufixicon: IconButton(
                      onPressed: () async {
                        cheque3DateController.text =
                        await selectDate(cheque3AmountController.text);
                      },
                      icon: const Icon(Icons.date_range),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          const Divider(),
          const SizedBox(height: 10),
          SizedBox(
            width: MediaQuery.of(context).size.width * 0.9,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                SizedBox(
                  width: MediaQuery.of(context).size.width * 0.44,
                  height: 55,
                  child: ReusableTextField(
                    controllerField: cheque4MrNoController,
                    readonly: false,
                    label: "MR No",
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
                    controllerField: cheque4MrDateController,
                    sufixicon: IconButton(
                      onPressed: () async {
                        cheque4MrDateController.text =
                        await selectDate(cheque4AmountController.text);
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
                    controllerField: cheque4NoController,
                    readonly: false,
                    label: "No",
                    radiusValue: 4,
                    keybord: TextInputType.number,
                  ),
                ),
                SizedBox(
                  height: 55,
                  width: MediaQuery.of(context).size.width * 0.29,
                  child: ReusableTextField(
                    controllerField: cheque4AmountController,
                    readonly: false,
                    label: "Amount",
                    radiusValue: 4,
                    onChanged: (p0) {
                      onChangedCallback();
                      onChangedDifference();
                      setState(() {});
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
                    controllerField: cheque4DateController,
                    sufixicon: IconButton(
                      onPressed: () async {
                        cheque4DateController.text =
                        await selectDate(cheque4AmountController.text);
                      },
                      icon: const Icon(Icons.date_range),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          const Divider(),
          const SizedBox(height: 10),
          SizedBox(
            width: MediaQuery.of(context).size.width * 0.9,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                SizedBox(
                  width: MediaQuery.of(context).size.width * 0.44,
                  height: 55,
                  child: ReusableTextField(
                    controllerField: cheque5MrNoController,
                    readonly: false,
                    label: "MR No",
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
                    radiusValue: 5,
                    controllerField: cheque5MrDateController,
                    sufixicon: IconButton(
                      onPressed: () async {
                        cheque5MrDateController.text =
                        await selectDate(cheque5AmountController.text);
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
                    controllerField: cheque5NoController,
                    readonly: false,
                    label: "No",
                    radiusValue: 5,
                    keybord: TextInputType.number,
                  ),
                ),
                SizedBox(
                  height: 55,
                  width: MediaQuery.of(context).size.width * 0.29,
                  child: ReusableTextField(
                    controllerField: cheque5AmountController,
                    readonly: false,
                    label: "Amount",
                    radiusValue: 5,
                    onChanged: (p0) {
                      onChangedCallback();
                      onChangedDifference();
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
                    radiusValue: 5,
                    controllerField: cheque5DateController,
                    sufixicon: IconButton(
                      onPressed: () async {
                        cheque5DateController.text =
                        await selectDate(cheque5AmountController.text);
                      },
                      icon: const Icon(Icons.date_range),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          const Divider(),
          const SizedBox(height: 10),
          SizedBox(
            width: MediaQuery.of(context).size.width * 0.9,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                SizedBox(
                  width: MediaQuery.of(context).size.width * 0.44,
                  height: 55,
                  child: ReusableTextField(
                    controllerField: cheque6MrNoController,
                    readonly: false,
                    label: "MR No",
                    radiusValue: 6,
                    keybord: TextInputType.number,
                  ),
                ),
                SizedBox(
                  height: 55,
                  width: MediaQuery.of(context).size.width * 0.44,
                  child: ReusableTextField(
                    readonly: true,
                    label: "MR Date",
                    radiusValue: 6,
                    controllerField: cheque6MrDateController,
                    sufixicon: IconButton(
                      onPressed: () async {
                        cheque6MrDateController.text =
                        await selectDate(cheque6AmountController.text);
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
                    controllerField: cheque6NoController,
                    readonly: false,
                    label: "No",
                    radiusValue: 6,
                    keybord: TextInputType.number,
                  ),
                ),
                SizedBox(
                  height: 55,
                  width: MediaQuery.of(context).size.width * 0.29,
                  child: ReusableTextField(
                    controllerField: cheque6AmountController,
                    readonly: false,
                    label: "Amount",
                    radiusValue: 6,
                    onChanged: (p0) {
                      onChangedCallback();
                      onChangedDifference();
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
                    radiusValue: 6,
                    controllerField: cheque6DateController,
                    sufixicon: IconButton(
                      onPressed: () async {
                        cheque6DateController.text =
                        await selectDate(cheque6AmountController.text);
                      },
                      icon: const Icon(Icons.date_range),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          const Divider(),
          const SizedBox(height: 10),
          SizedBox(
            width: MediaQuery.of(context).size.width * 0.9,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                SizedBox(
                  width: MediaQuery.of(context).size.width * 0.44,
                  height: 55,
                  child: ReusableTextField(
                    controllerField: cheque7MrNoController,
                    readonly: false,
                    label: "MR No",
                    radiusValue: 7,
                    keybord: TextInputType.number,
                  ),
                ),
                SizedBox(
                  height: 55,
                  width: MediaQuery.of(context).size.width * 0.44,
                  child: ReusableTextField(
                    readonly: true,
                    label: "MR Date",
                    radiusValue: 7,
                    controllerField: cheque7MrDateController,
                    sufixicon: IconButton(
                      onPressed: () async {
                        cheque7MrDateController.text =
                        await selectDate(cheque7AmountController.text);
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
                    controllerField: cheque7NoController,
                    readonly: false,
                    label: "No",
                    radiusValue: 7,
                    keybord: TextInputType.number,
                  ),
                ),
                SizedBox(
                  height: 55,
                  width: MediaQuery.of(context).size.width * 0.29,
                  child: ReusableTextField(
                    controllerField: cheque7AmountController,
                    readonly: false,
                    label: "Amount",
                    radiusValue: 7,
                    onChanged: (p0) {
                      onChangedCallback();
                      onChangedDifference();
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
                    radiusValue: 7,
                    controllerField: cheque7DateController,
                    sufixicon: IconButton(
                      onPressed: () async {
                        cheque7DateController.text =
                        await selectDate(cheque7AmountController.text);
                      },
                      icon: const Icon(Icons.date_range),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          const Divider(),
          const SizedBox(height: 10),
          SizedBox(
            width: MediaQuery.of(context).size.width * 0.9,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                SizedBox(
                  width: MediaQuery.of(context).size.width * 0.44,
                  height: 55,
                  child: ReusableTextField(
                    controllerField: cheque8MrNoController,
                    readonly: false,
                    label: "MR No",
                    radiusValue: 8,
                    keybord: TextInputType.number,
                  ),
                ),
                SizedBox(
                  height: 55,
                  width: MediaQuery.of(context).size.width * 0.44,
                  child: ReusableTextField(
                    readonly: true,
                    label: "MR Date",
                    radiusValue: 8,
                    controllerField: cheque8MrDateController,
                    sufixicon: IconButton(
                      onPressed: () async {
                        cheque8MrDateController.text =
                        await selectDate(cheque8AmountController.text);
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
                    controllerField: cheque8NoController,
                    readonly: false,
                    label: "No",
                    radiusValue: 8,
                    keybord: TextInputType.number,
                  ),
                ),
                SizedBox(
                  height: 55,
                  width: MediaQuery.of(context).size.width * 0.29,
                  child: ReusableTextField(
                    controllerField: cheque8AmountController,
                    readonly: false,
                    label: "Amount",
                    radiusValue: 8,
                    onChanged: (p0) {
                      onChangedCallback();
                      onChangedDifference();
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
                    radiusValue: 8,
                    controllerField: cheque8DateController,
                    sufixicon: IconButton(
                      onPressed: () async {
                        cheque8DateController.text =
                        await selectDate(cheque8AmountController.text);
                      },
                      icon: const Icon(Icons.date_range),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          const Divider(),
          const SizedBox(height: 10),
          SizedBox(
            width: MediaQuery.of(context).size.width * 0.9,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                SizedBox(
                  width: MediaQuery.of(context).size.width * 0.44,
                  height: 55,
                  child: ReusableTextField(
                    controllerField: cheque9MrNoController,
                    readonly: false,
                    label: "MR No",
                    radiusValue: 9,
                    keybord: TextInputType.number,
                  ),
                ),
                SizedBox(
                  height: 55,
                  width: MediaQuery.of(context).size.width * 0.44,
                  child: ReusableTextField(
                    readonly: true,
                    label: "MR Date",
                    radiusValue: 9,
                    controllerField: cheque9MrDateController,
                    sufixicon: IconButton(
                      onPressed: () async {
                        cheque9MrDateController.text =
                        await selectDate(cheque9AmountController.text);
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
                    controllerField: cheque9NoController,
                    readonly: false,
                    label: "No",
                    radiusValue: 9,
                    keybord: TextInputType.number,
                  ),
                ),
                SizedBox(
                  height: 55,
                  width: MediaQuery.of(context).size.width * 0.29,
                  child: ReusableTextField(
                    controllerField: cheque9AmountController,
                    readonly: false,
                    label: "Amount",
                    radiusValue: 9,
                    onChanged: (p0) {
                      onChangedCallback();
                      onChangedDifference();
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
                    radiusValue: 9,
                    controllerField: cheque9DateController,
                    sufixicon: IconButton(
                      onPressed: () async {
                        cheque9DateController.text =
                        await selectDate(cheque9AmountController.text);
                      },
                      icon: const Icon(Icons.date_range),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          const Divider(),
          const SizedBox(height: 10),
          SizedBox(
            width: MediaQuery.of(context).size.width * 0.9,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                SizedBox(
                  width: MediaQuery.of(context).size.width * 0.44,
                  height: 55,
                  child: ReusableTextField(
                    controllerField: cheque10MrNoController,
                    readonly: false,
                    label: "MR No",
                    radiusValue: 10,
                    keybord: TextInputType.number,
                  ),
                ),
                SizedBox(
                  height: 55,
                  width: MediaQuery.of(context).size.width * 0.44,
                  child: ReusableTextField(
                    readonly: true,
                    label: "MR Date",
                    radiusValue: 10,
                    controllerField: cheque10MrDateController,
                    sufixicon: IconButton(
                      onPressed: () async {
                        cheque10MrDateController.text =
                        await selectDate(cheque10AmountController.text);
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
                    controllerField: cheque10NoController,
                    readonly: false,
                    label: "No",
                    radiusValue: 10,
                    keybord: TextInputType.number,
                  ),
                ),
                SizedBox(
                  height: 55,
                  width: MediaQuery.of(context).size.width * 0.29,
                  child: ReusableTextField(
                    controllerField: cheque10AmountController,
                    readonly: false,
                    label: "Amount",
                    radiusValue: 10,
                    onChanged: (p0) {
                      onChangedCallback();
                      onChangedDifference();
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
                    radiusValue: 10,
                    controllerField: cheque10DateController,
                    sufixicon: IconButton(
                      onPressed: () async {
                        cheque10DateController.text =
                        await selectDate(cheque10AmountController.text);
                      },
                      icon: const Icon(Icons.date_range),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          const Divider(),
          const SizedBox(height: 10),
          SizedBox(
            width: MediaQuery.of(context).size.width * 0.9,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                SizedBox(
                  width: MediaQuery.of(context).size.width * 0.44,
                  height: 55,
                  child: ReusableTextField(
                    controllerField: cheque11MrNoController,
                    readonly: false,
                    label: "MR No",
                    radiusValue: 11,
                    keybord: TextInputType.number,
                  ),
                ),
                SizedBox(
                  height: 55,
                  width: MediaQuery.of(context).size.width * 0.44,
                  child: ReusableTextField(
                    readonly: true,
                    label: "MR Date",
                    radiusValue: 11,
                    controllerField: cheque11MrDateController,
                    sufixicon: IconButton(
                      onPressed: () async {
                        cheque11MrDateController.text =
                        await selectDate(cheque11AmountController.text);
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
                    controllerField: cheque11NoController,
                    readonly: false,
                    label: "No",
                    radiusValue: 11,
                    keybord: TextInputType.number,
                  ),
                ),
                SizedBox(
                  height: 55,
                  width: MediaQuery.of(context).size.width * 0.29,
                  child: ReusableTextField(
                    controllerField: cheque11AmountController,
                    readonly: false,
                    label: "Amount",
                    radiusValue: 11,
                    onChanged: (p0) {
                      onChangedCallback();
                      onChangedDifference();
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
                    radiusValue: 11,
                    controllerField: cheque11DateController,
                    sufixicon: IconButton(
                      onPressed: () async {
                        cheque11DateController.text =
                        await selectDate(cheque11AmountController.text);
                      },
                      icon: const Icon(Icons.date_range),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          const Divider(),
          const SizedBox(height: 10),
          SizedBox(
            width: MediaQuery.of(context).size.width * 0.9,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                SizedBox(
                  width: MediaQuery.of(context).size.width * 0.44,
                  height: 55,
                  child: ReusableTextField(
                    controllerField: cheque12MrNoController,
                    readonly: false,
                    label: "MR No",
                    radiusValue: 12,
                    keybord: TextInputType.number,
                  ),
                ),
                SizedBox(
                  height: 55,
                  width: MediaQuery.of(context).size.width * 0.44,
                  child: ReusableTextField(
                    readonly: true,
                    label: "MR Date",
                    radiusValue: 12,
                    controllerField: cheque12MrDateController,
                    sufixicon: IconButton(
                      onPressed: () async {
                        cheque12MrDateController.text =
                        await selectDate(cheque12AmountController.text);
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
                    controllerField: cheque12NoController,
                    readonly: false,
                    label: "No",
                    radiusValue: 12,
                    keybord: TextInputType.number,
                  ),
                ),
                SizedBox(
                  height: 55,
                  width: MediaQuery.of(context).size.width * 0.29,
                  child: ReusableTextField(
                    controllerField: cheque12AmountController,
                    readonly: false,
                    label: "Amount",
                    radiusValue: 12,
                    onChanged: (p0) {
                      onChangedCallback();
                      onChangedDifference();
                      setState(() {});
                      //  setState(() {});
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
                    radiusValue: 12,
                    controllerField: cheque12DateController,
                    sufixicon: IconButton(
                      onPressed: () async {
                        cheque12DateController.text =
                        await selectDate(cheque12AmountController.text);
                      },
                      icon: const Icon(Icons.date_range),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget availableStock() {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 15, right: 15),
          child: SizedBox(
            //width:,
            child: Row(
              // mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const SizedBox(
                  width: 60,
                  child: Text(
                    "1",
                    style: TextStyle(
                        fontSize: 16,
                        fontFamily: 'avenirMedium',
                        color: ConstColors.white),
                  ),
                ),
                const SizedBox(
                  width: 210,
                  child: Text(
                    "NUGGETS",
                    style: TextStyle(
                        fontSize: 16,
                        fontFamily: 'avenirMedium',
                        color: ConstColors.white),
                  ),
                ),
                SizedBox(
                  width: 50,
                  child: Checkbox(
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(5.0)),
                    side:
                    const BorderSide(color: ConstColors.white, width: 9.0),
                    activeColor: ConstColors.white,
                    checkColor: ConstColors.orange,
                    value: nuggets,
                    onChanged: (value) {
                      setState(() {
                        nuggets = value!;
                      });
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(left: 15, right: 15),
          child: SizedBox(
            //width:,
            child: Row(
              // mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const SizedBox(
                  width: 60,
                  child: Text(
                    "2",
                    style: TextStyle(
                        fontSize: 16,
                        fontFamily: 'avenirMedium',
                        color: ConstColors.white),
                  ),
                ),
                const SizedBox(
                  width: 210,
                  child: Text(
                    "CRISPY POPPERS",
                    style: TextStyle(
                        fontSize: 16,
                        fontFamily: 'avenirMedium',
                        color: ConstColors.white),
                  ),
                ),
                SizedBox(
                  width: 50,
                  child: Checkbox(
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(5.0)),
                    side:
                    const BorderSide(color: ConstColors.white, width: 9.0),
                    activeColor: ConstColors.white,
                    checkColor: ConstColors.orange,
                    value: crispyPoppers,
                    onChanged: (value) {
                      setState(() {
                        crispyPoppers = value!;
                      });
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(left: 15, right: 15),
          child: SizedBox(
            //width:,
            child: Row(
              // mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const SizedBox(
                  width: 60,
                  child: Text(
                    "3",
                    style: TextStyle(
                        fontSize: 16,
                        fontFamily: 'avenirMedium',
                        color: ConstColors.white),
                  ),
                ),
                const SizedBox(
                  width: 210,
                  child: Text(
                    "SEEKH KABAB",
                    style: TextStyle(
                        fontSize: 16,
                        fontFamily: 'avenirMedium',
                        color: ConstColors.white),
                  ),
                ),
                SizedBox(
                  width: 50,
                  child: Checkbox(
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(5.0)),
                    side:
                    const BorderSide(color: ConstColors.white, width: 9.0),
                    activeColor: ConstColors.white,
                    checkColor: ConstColors.orange,
                    value: seekhKabab,
                    onChanged: (value) {
                      setState(() {
                        seekhKabab = value!;
                      });
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(left: 15, right: 15),
          child: SizedBox(
            //width:,
            child: Row(
              // mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const SizedBox(
                  width: 60,
                  child: Text(
                    "4",
                    style: TextStyle(
                        fontSize: 16,
                        fontFamily: 'avenirMedium',
                        color: ConstColors.white),
                  ),
                ),
                const SizedBox(
                  width: 210,
                  child: Text(
                    "ZESTY FILLET",
                    style: TextStyle(
                        fontSize: 16,
                        fontFamily: 'avenirMedium',
                        color: ConstColors.white),
                  ),
                ),
                SizedBox(
                  width: 50,
                  child: Checkbox(
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(5.0)),
                    side:
                    const BorderSide(color: ConstColors.white, width: 9.0),
                    activeColor: ConstColors.white,
                    checkColor: ConstColors.orange,
                    value: zestyFillet,
                    onChanged: (value) {
                      setState(() {
                        zestyFillet = value!;
                      });
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(left: 15, right: 15),
          child: SizedBox(
            //width:,
            child: Row(
              // mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const SizedBox(
                  width: 60,
                  child: Text(
                    "5",
                    style: TextStyle(
                        fontSize: 16,
                        fontFamily: 'avenirMedium',
                        color: ConstColors.white),
                  ),
                ),
                const SizedBox(
                  width: 210,
                  child: Text(
                    "CHICON FRIES",
                    style: TextStyle(
                        fontSize: 16,
                        fontFamily: 'avenirMedium',
                        color: ConstColors.white),
                  ),
                ),
                SizedBox(
                  width: 50,
                  child: Checkbox(
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(5.0)),
                    side:
                    const BorderSide(color: ConstColors.white, width: 9.0),
                    activeColor: ConstColors.white,
                    checkColor: ConstColors.orange,
                    value: chiconFries,
                    onChanged: (value) {
                      setState(() {
                        chiconFries = value!;
                      });
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(left: 15, right: 15),
          child: SizedBox(
            //width:,
            child: Row(
              // mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const SizedBox(
                  width: 60,
                  child: Text(
                    "6",
                    style: TextStyle(
                        fontSize: 16,
                        fontFamily: 'avenirMedium',
                        color: ConstColors.white),
                  ),
                ),
                const SizedBox(
                  width: 210,
                  child: Text(
                    "CRISPY BURGER PATTY",
                    style: TextStyle(
                        fontSize: 16,
                        fontFamily: 'avenirMedium',
                        color: ConstColors.white),
                  ),
                ),
                SizedBox(
                  width: 50,
                  child: Checkbox(
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(5.0)),
                    side:
                    const BorderSide(color: ConstColors.white, width: 9.0),
                    activeColor: ConstColors.white,
                    checkColor: ConstColors.orange,
                    value: crispyBurgerP,
                    onChanged: (value) {
                      setState(() {
                        crispyBurgerP = value!;
                      });
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(left: 15, right: 15),
          child: SizedBox(
            //width:,
            child: Row(
              // mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const SizedBox(
                  width: 60,
                  child: Text(
                    "7",
                    style: TextStyle(
                        fontSize: 16,
                        fontFamily: 'avenirMedium',
                        color: ConstColors.white),
                  ),
                ),
                const SizedBox(
                  width: 210,
                  child: Text(
                    "CRISPY CHICKEN STRIPS",
                    style: TextStyle(
                        fontSize: 16,
                        fontFamily: 'avenirMedium',
                        color: ConstColors.white),
                  ),
                ),
                SizedBox(
                  width: 50,
                  child: Checkbox(
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(5.0)),
                    side:
                    const BorderSide(color: ConstColors.white, width: 9.0),
                    activeColor: ConstColors.white,
                    checkColor: ConstColors.orange,
                    value: crispyChickenS,
                    onChanged: (value) {
                      setState(() {
                        crispyChickenS = value!;
                      });
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(left: 15, right: 15),
          child: SizedBox(
            //width:,
            child: Row(
              // mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const SizedBox(
                  width: 60,
                  child: Text(
                    "8",
                    style: TextStyle(
                        fontSize: 16,
                        fontFamily: 'avenirMedium',
                        color: ConstColors.white),
                  ),
                ),
                const SizedBox(
                  width: 210,
                  child: Text(
                    "CHAPLI KABAB",
                    style: TextStyle(
                        fontSize: 16,
                        fontFamily: 'avenirMedium',
                        color: ConstColors.white),
                  ),
                ),
                SizedBox(
                  width: 50,
                  child: Checkbox(
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(5.0)),
                    side:
                    const BorderSide(color: ConstColors.white, width: 9.0),
                    activeColor: ConstColors.white,
                    checkColor: ConstColors.orange,
                    value: chapliKabab,
                    onChanged: (value) {
                      setState(() {
                        chapliKabab = value!;
                      });
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(left: 15, right: 15),
          child: SizedBox(
            //width:,
            child: Row(
              // mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const SizedBox(
                  width: 60,
                  child: Text(
                    "9",
                    style: TextStyle(
                        fontSize: 16,
                        fontFamily: 'avenirMedium',
                        color: ConstColors.white),
                  ),
                ),
                const SizedBox(
                  width: 210,
                  child: Text(
                    "WINGERS",
                    style: TextStyle(
                        fontSize: 16,
                        fontFamily: 'avenirMedium',
                        color: ConstColors.white),
                  ),
                ),
                SizedBox(
                  width: 50,
                  child: Checkbox(
                    side:
                    const BorderSide(color: ConstColors.white, width: 9.0),
                    activeColor: ConstColors.white,
                    checkColor: ConstColors.orange,
                    value: wingers,
                    materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(5.0)),
                    onChanged: (value) {
                      setState(() {
                        wingers = value!;
                      });
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(left: 15, right: 15),
          child: SizedBox(
            //width:,
            child: Row(
              // mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const SizedBox(
                  width: 60,
                  child: Text(
                    "10",
                    style: TextStyle(
                        fontSize: 16,
                        fontFamily: 'avenirMedium',
                        color: ConstColors.white),
                  ),
                ),
                const SizedBox(
                  width: 210,
                  child: Text(
                    "KOFTA",
                    style: TextStyle(
                        fontSize: 16,
                        fontFamily: 'avenirMedium',
                        color: ConstColors.white),
                  ),
                ),
                SizedBox(
                  width: 50,
                  child: Checkbox(
                    side:
                    const BorderSide(color: ConstColors.white, width: 9.0),
                    activeColor: ConstColors.white,
                    checkColor: ConstColors.orange,
                    value: kofta,
                    materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(5.0)),
                    onChanged: (value) {
                      setState(() {
                        kofta = value!;
                      });
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget imagesRow({required String title, String? data}) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 1),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        //  mainAxisAlignment: MainAxisAlignment.,
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(
              title,
              style: const TextStyle(
                fontSize: 14,
                fontFamily: 'avenirMedium.ttf',
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
          ),
          data != null
              ? Image.memory(
            base64.decode(data),
            width: double.maxFinite,
            fit: BoxFit.fitHeight,
          )
              : const Text(
            'Image not exists',
            style: TextStyle(
                color: Colors.white,
                fontFamily: 'avenirMedium.ttf',
                fontSize: 14),
          ),
        ],
      ),
    );
  }
  Widget buildPromoterRow(
      TextEditingController nameController, String? dayOffValue, int index) {
    final Size size = MediaQuery.of(context).size;
    return SizedBox(
      width: size.width * 0.9,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          SizedBox(
            height: 55,
            width: size.width * 0.44,
            child: ReusableTextField(
              label: "Promoter Name $index",
              controllerField: nameController,
              readonly: false,
              radiusValue: 4.0,
            ),
          ),
          SizedBox(
            height: 55,
            width: size.width * 0.44,
            child: ReusableDropDownField(
              dropDownValue: dayOffValue,
              dropDownList: constValue.dayOfList,
              label: "Day Off",
              onChange: (newvalue) {
                setState(() {
                  if (index == 1) dayOfValue = newvalue!;
                  if (index == 2) dayOfValue2 = newvalue!;
                  if (index == 3) dayOfValue3 = newvalue!;
                });
              },
            ),
          ),
        ],
      ),
    );
  }

}
