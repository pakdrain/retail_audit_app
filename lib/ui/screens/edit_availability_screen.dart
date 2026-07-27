import 'dart:convert';
import 'dart:io';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:google_maps_place_picker_mb/google_maps_place_picker.dart';
import 'package:provider/provider.dart';
import 'package:retail_audit_app/ui/screens/mvm.dart';
import '../../constants/constants.dart';
import '../../constants/gmap_key.dart';
import '../../controller/Ar_customer_controller.dart';
import '../../controller/availabilty_controller.dart';
import '../../controller/customerdetails_controller.dart';
import '../../models/ar_customers_models.dart';
import '../../models/availability_model.dart';
import '../../models/customerdetails_model.dart';
import '../../models/sales_persons_models.dart';
import '../../services/shared_pref_service.dart';
import '../widgets/compressimage.dart';
import '../widgets/navigation_bar.dart';

import '../widgets/regions.dart';
import '../widgets/reuseable_buttons.dart';
import '../widgets/reuseable_text_field.dart';
import '../widgets/reuseble_conatiner.dart';

class EditAvailability extends StatefulWidget {
  EditAvailability({required this.availabilityData, super.key});
  CloseCustomer? availabilityData;

  @override
  State<EditAvailability> createState() => _EditAvailabilityState();
}

class _EditAvailabilityState extends State<EditAvailability> {
  List<BrandsNames> selectedBrands = [];
  List<BrandsNames> selectedFreezer = [];
  List<String?> base64Strings = [];
  Regions? regions;
  CustomerTypes? customerTypes;
  SalesPersons? selectSalesPerson;
  bool aacPermClose = false;
  bool aacChagneBussiness = false;
  bool aacSaleLow = false;
  bool aacDelayPayment = false;
  bool aacMisusingFreezer = false;
  bool aacUseLimitedStock = false;
  bool aacForLowSale = false;
  bool aacWantedMargin = false;
  bool aacReturnAndDamaged = false;
  bool aacWantFreezerRent = false;
  bool abKNs = false;
  bool abfkNs = false;
  bool absufi = false;
  bool abfsufi = false;
  bool abmenu = false;
  bool abfmenu = false;
  bool abbigbird = false;
  bool abfbigbird = false;
  bool abdawn = false;
  bool abfdawn = false;
  bool abpkmeat = false;
  bool abfpkmeat = false;
  bool abmonsawala = false;
  bool abfmonsawala = false;
  CompressImage compressImage = CompressImage();
  CustomerDetails? customerDetails;
  ArCustomers? selectedCustomer;
  CityOfCustomers? selectedCity;
  ArCustomers? selectedSalesPerson;
  //SalesPersons? selectedPerson;
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      Provider.of<CustomersDetailsController>(context, listen: false)
          .getCustomerDetailData();
    });
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      Provider.of<AvailabilityController>(context, listen: false)
          .getAvailabilityData();
    });
    print("data v:${widget.availabilityData}");
    Provider.of<ArCustomersController>(context, listen: false)
        .getCustomerData();
    Provider.of<ArCustomersController>(context, listen: false)
        .getCityOfCustomers();
    regionController.text = widget.availabilityData?.region.toString() ?? '';
    customerTypeController.text = widget.availabilityData?.customerType ?? '';
    salespersonController.text =
        '${widget.availabilityData?.salesPersonId ?? ''} - ${widget.availabilityData?.salesPersonName ?? ''}';
    customerController.text =
        '${widget.availabilityData?.customerId ?? ''} - ${widget.availabilityData?.customerName ?? ''}';
    cityController.text = widget.availabilityData?.cityName.toString() ?? '';
    accOtherController.text = widget.availabilityData?.accOther ?? '';
    customerRemarksController.text = widget.availabilityData?.remarks ?? '';
    auditorRemarksController.text =
        widget.availabilityData?.auditerRemarks ?? '';
    whatsappController.text =
        widget.availabilityData?.whatsappNo.toString() ?? '';
    locationController.text =
        '${widget.availabilityData?.lat ?? ''} ${widget.availabilityData?.lon ?? ''}';
    aacPermClose = widget.availabilityData?.aacPermClose == "Y";
    aacChagneBussiness = widget.availabilityData?.aacChagneBussiness == "Y";
    aacSaleLow = widget.availabilityData?.aacSaleLow == "Y";
    aacDelayPayment = widget.availabilityData?.aacDelayPayment == "Y";
    aacMisusingFreezer = widget.availabilityData?.aacMisusingFreezer == "Y";
    aacUseLimitedStock = widget.availabilityData?.aacUseLimitedStock == "Y";
    aacWantedMargin = widget.availabilityData?.aacWantedMargin == "Y";
    aacReturnAndDamaged = widget.availabilityData?.aacReturnAndDamaged == "Y";
    aacWantFreezerRent = widget.availabilityData?.aacWantFreezerRent == "Y";
    aacForLowSale = widget.availabilityData?.aacForLowSale == "Y";
    abKNs = widget.availabilityData?.abKNs == "Y";
    abfkNs = widget.availabilityData?.abfKNs == "Y";
    absufi = widget.availabilityData?.abSufi == "Y";
    abfsufi = widget.availabilityData?.abfSufi == "Y";
    abmenu = widget.availabilityData?.abMenu == "Y";
    abfmenu = widget.availabilityData?.abfMenu == "Y";
    abbigbird = widget.availabilityData?.abBigBird == "Y";
    abfbigbird = widget.availabilityData?.abfBigBird == "Y";
    abdawn = widget.availabilityData?.abDawn == "Y";
    abfdawn = widget.availabilityData?.abfDawn == "Y";
    abpkmeat = widget.availabilityData?.abPkMeat == "Y";
    abfpkmeat = widget.availabilityData?.abfPkMeat == "Y";
    abmonsawala = widget.availabilityData?.abMonsawala == "Y";
    abfmonsawala = widget.availabilityData?.abfMonsawala == "Y";
  }

  //   bool shouldHideSizedBox() {
  //   return customerTypes?.customerTypeValue == "PLANT" &&
  //       freezerInERPController.text == "0";
  // }
  double? locationLatitude;
  double? locationLongitude;
  final customerController = TextEditingController();
  final accOtherController = TextEditingController();
  final whatsappController = TextEditingController();
  final locationController = TextEditingController();
  final regionController = TextEditingController();
  final cityController = TextEditingController();
  final customerTypeController = TextEditingController();
  final salespersonController = TextEditingController();
  final statusController = TextEditingController();
  final auditorRemarksController = TextEditingController();
  final customerRemarksController = TextEditingController();
  @override
  void dispose() {
    accOtherController.dispose();
    whatsappController.dispose();
    locationController.dispose();
    customerController.dispose();
    regionController.dispose();
    salespersonController.dispose();
    customerTypeController.dispose();
    auditorRemarksController.dispose();
    customerRemarksController.dispose();
    super.dispose();
  }

  String? frontSide;
  String? freezerInside;
  String? freezerOutside;
  String? priceList;
  String? barcode;
  String? extra1;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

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
        title: const Text("Edit Availability Audit",
            style: TextStyle(
                color: ConstColors.white,
                fontSize: 16,
                fontFamily: 'avenirMedium.ttf',
                fontWeight: FontWeight.w700)),
      ),
      body: LayoutBuilder(
          builder: (BuildContext context, BoxConstraints constraints) {
        return Container(
          height: double.maxFinite,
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
          child: Padding(
            padding: const EdgeInsets.all(15.0),
            child: SingleChildScrollView(
              child: Column(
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
                            controllerField: cityController,
                            readonly: true,
                            label: "city",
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
                      controllerField: customerTypeController,
                      readonly: true,
                      label: "Customer Type",
                      radiusValue: 4.0,
                    ),
                  ),
                  const SizedBox(height: 10),
                  SizedBox(
                    height: 55,
                    width: size.width * 0.9,
                    child: ReusableTextField(
                      controllerField: customerController,
                      readonly: true,
                      label: "Customer Name",
                      radiusValue: 4.0,
                    ),
                  ),
                  const SizedBox(height: 10),
                  SizedBox(
                    height: 55,
                    width: size.width * 0.9,
                    child: ReusableTextField(
                      controllerField: salespersonController,
                      readonly: true,
                      label: "Sales Person Name",
                      radiusValue: 4.0,
                    ),
                  ),
                  const SizedBox(height: 15),
                  ResuableContainer(title: "Availability Audit"),
                  const SizedBox(height: 15),
                  SizedBox(
                    width: size.width * 1,
                    child: Row(
                      children: [
                        Transform.scale(
                          scale: 1.3,
                          child: Checkbox(
                            side: const BorderSide(
                                color: ConstColors.white, width: 9.0),
                            activeColor: ConstColors.white,
                            checkColor: ConstColors.orange,
                            materialTapTargetSize:
                                MaterialTapTargetSize.shrinkWrap,
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(5.0)),
                            value: aacPermClose,
                            onChanged: (value) {
                              setState(() {
                                aacPermClose = value!;
                              });
                            },
                          ),
                        ),
                        SizedBox(
                          width: size.width * 0.8,
                          child: const Text(
                            'The customer has permanently closed business with sabroso.',
                            style: TextStyle(
                                fontSize: 14,
                                fontFamily: 'avenirMedium.ttf',
                                color: ConstColors.white),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 10),
                  SizedBox(
                    width: size.width * 1,
                    child: Row(
                      children: [
                        Transform.scale(
                          scale: 1.3,
                          child: Checkbox(
                            side: const BorderSide(
                                color: ConstColors.white, width: 9.0),
                            activeColor: ConstColors.white,
                            checkColor: ConstColors.orange,
                            materialTapTargetSize:
                                MaterialTapTargetSize.shrinkWrap,
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(5.0)),
                            value: aacChagneBussiness,
                            onChanged: (value) {
                              setState(() {
                                aacChagneBussiness = value!;
                              });
                            },
                          ),
                        ),
                        SizedBox(
                          width: size.width * 0.8,
                          child: const Text(
                            'The customer has changed the business location.',
                            style: TextStyle(
                                fontSize: 14,
                                fontFamily: 'avenirMedium.ttf',
                                color: ConstColors.white),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 10),
                  SizedBox(
                    width: size.width * 1,
                    child: Row(
                      children: [
                        Transform.scale(
                          scale: 1.3,
                          child: Checkbox(
                            side: const BorderSide(
                                color: ConstColors.white, width: 9.0),
                            activeColor: ConstColors.white,
                            checkColor: ConstColors.orange,
                            materialTapTargetSize:
                                MaterialTapTargetSize.shrinkWrap,
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(5.0)),
                            value: aacSaleLow,
                            onChanged: (value) {
                              setState(() {
                                aacSaleLow = value!;
                              });
                            },
                          ),
                        ),
                        SizedBox(
                          width: size.width * 0.8,
                          child: const Text(
                            'The customers sales were low and Sabroso has decided to close the business on its own.',
                            style: TextStyle(
                                fontSize: 14,
                                fontFamily: 'avenirMedium.ttf',
                                color: ConstColors.white),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 10),
                  SizedBox(
                    width: size.width * 1,
                    child: Row(
                      children: [
                        Transform.scale(
                          scale: 1.3,
                          child: Checkbox(
                            side: const BorderSide(
                                color: ConstColors.white, width: 9.0),
                            activeColor: ConstColors.white,
                            checkColor: ConstColors.orange,
                            materialTapTargetSize:
                                MaterialTapTargetSize.shrinkWrap,
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(5.0)),
                            value: aacDelayPayment,
                            onChanged: (value) {
                              setState(() {
                                aacDelayPayment = value!;
                              });
                            },
                          ),
                        ),
                        SizedBox(
                          width: size.width * 0.8,
                          child: const Text(
                            'There was a delay in payments from the customers side.',
                            style: TextStyle(
                                fontSize: 14,
                                fontFamily: 'avenirMedium.ttf',
                                color: ConstColors.white),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 10),
                  SizedBox(
                    width: size.width * 1,
                    child: Row(
                      children: [
                        Transform.scale(
                          scale: 1.3,
                          child: Checkbox(
                            side: const BorderSide(
                                color: ConstColors.white, width: 9.0),
                            activeColor: ConstColors.white,
                            checkColor: ConstColors.orange,
                            materialTapTargetSize:
                                MaterialTapTargetSize.shrinkWrap,
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(5.0)),
                            value: aacMisusingFreezer,
                            onChanged: (value) {
                              setState(() {
                                aacMisusingFreezer = value!;
                              });
                            },
                          ),
                        ),
                        SizedBox(
                          width: size.width * 0.8,
                          child: const Text(
                            'The customer was misusing the freezer.',
                            style: TextStyle(
                                fontSize: 14,
                                fontFamily: 'avenirMedium.ttf',
                                color: ConstColors.white),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 10),
                  SizedBox(
                    width: size.width * 1,
                    child: Row(
                      children: [
                        Transform.scale(
                          scale: 1.3,
                          child: Checkbox(
                            side: const BorderSide(
                                color: ConstColors.white, width: 9.0),
                            activeColor: ConstColors.white,
                            checkColor: ConstColors.orange,
                            materialTapTargetSize:
                                MaterialTapTargetSize.shrinkWrap,
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(5.0)),
                            value: aacUseLimitedStock,
                            onChanged: (value) {
                              setState(() {
                                aacUseLimitedStock = value!;
                              });
                            },
                          ),
                        ),
                        SizedBox(
                          width: size.width * 0.8,
                          child: const Text(
                            'The customer used to bring a limited stock.',
                            style: TextStyle(
                                fontSize: 14,
                                fontFamily: 'avenirMedium.ttf',
                                color: ConstColors.white),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 10),
                  SizedBox(
                    width: size.width * 1,
                    child: Row(
                      children: [
                        Transform.scale(
                          scale: 1.3,
                          child: Checkbox(
                            side: const BorderSide(
                                color: ConstColors.white, width: 9.0),
                            activeColor: ConstColors.white,
                            checkColor: ConstColors.orange,
                            materialTapTargetSize:
                                MaterialTapTargetSize.shrinkWrap,
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(5.0)),
                            value: aacForLowSale,
                            onChanged: (value) {
                              setState(() {
                                aacForLowSale = value!;
                              });
                            },
                          ),
                        ),
                        SizedBox(
                          width: size.width * 0.8,
                          child: const Text(
                            'The customer himself used to say that he has low sales and wants to close the business on his own.',
                            style: TextStyle(
                                fontSize: 14,
                                fontFamily: 'avenirMedium.ttf',
                                color: ConstColors.white),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 10),
                  SizedBox(
                    width: size.width * 1,
                    child: Row(
                      children: [
                        Transform.scale(
                          scale: 1.3,
                          child: Checkbox(
                            side: const BorderSide(
                                color: ConstColors.white, width: 9.0),
                            activeColor: ConstColors.white,
                            checkColor: ConstColors.orange,
                            materialTapTargetSize:
                                MaterialTapTargetSize.shrinkWrap,
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(5.0)),
                            value: aacWantedMargin,
                            onChanged: (value) {
                              setState(() {
                                aacWantedMargin = value!;
                              });
                            },
                          ),
                        ),
                        SizedBox(
                          width: size.width * 0.8,
                          child: const Text(
                            'The customer wanted a higher margin.',
                            style: TextStyle(
                                fontSize: 14,
                                fontFamily: 'avenirMedium.ttf',
                                color: ConstColors.white),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 10),
                  SizedBox(
                    width: size.width * 1,
                    child: Row(
                      //  mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        Transform.scale(
                          scale: 1.3,
                          child: Checkbox(
                            side: const BorderSide(
                                color: ConstColors.white, width: 9.0),
                            activeColor: ConstColors.white,
                            checkColor: ConstColors.orange,
                            materialTapTargetSize:
                                MaterialTapTargetSize.shrinkWrap,
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(5.0)),
                            value: aacReturnAndDamaged,
                            onChanged: (value) {
                              setState(() {
                                aacReturnAndDamaged = value!;
                              });
                            },
                          ),
                        ),
                        SizedBox(
                          width: size.width * 0.8,
                          child: const Text(
                            'There were a significant number of returns and damages from the customers end.',
                            style: TextStyle(
                                fontSize: 14,
                                fontFamily: 'avenirMedium.ttf',
                                color: ConstColors.white),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Builder(builder: (context) {
                    return const SizedBox(height: 10);
                  }),
                  SizedBox(
                    width: size.width * 1,
                    child: Row(
                      children: [
                        Transform.scale(
                          scale: 1.3,
                          child: Checkbox(
                            side: const BorderSide(
                                color: ConstColors.white, width: 9.0),
                            activeColor: ConstColors.white,
                            checkColor: ConstColors.orange,
                            materialTapTargetSize:
                                MaterialTapTargetSize.shrinkWrap,
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(5.0)),
                            value: aacWantFreezerRent,
                            onChanged: (value) {
                              setState(() {
                                aacWantFreezerRent = value!;
                              });
                            },
                          ),
                        ),
                        SizedBox(
                          width: size.width * 0.8,
                          child: const Text(
                            'The customer Demanded freezer rent.',
                            style: TextStyle(
                                fontSize: 14,
                                fontFamily: 'avenirMedium.ttf',
                                color: ConstColors.white),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 10),
                  SizedBox(
                    height: 55,
                    width: size.width * 1,
                    child: ReusableTextField(
                        label: "Others",
                        controllerField: accOtherController,
                        readonly: false,
                        maxvalue: 2,
                        radiusValue: 4.0),
                  ),
                  const SizedBox(height: 15),
                  ResuableContainer(title: "Available Brands & Freezer"),
                  const SizedBox(height: 15),
                  SizedBox(
                    width: size.width * 1,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        SizedBox(
                            width: size.width * 0.4,
                            child: const Text(
                              "Brand Name",
                              style: TextStyle(
                                  fontSize: 14,
                                  fontFamily: 'avenirMedium.ttf',
                                  fontWeight: FontWeight.w700,
                                  color: ConstColors.white),
                            )),
                        SizedBox(
                            width: size.width * 0.25,
                            child: const Text("Available",
                                style: TextStyle(
                                    fontSize: 14,
                                    fontFamily: 'avenirMedium.ttf',
                                    fontWeight: FontWeight.w700,
                                    color: ConstColors.white))),
                        SizedBox(
                          width: size.width * 0.25,
                          child: const Text(
                            "Freezer",
                            style: TextStyle(
                                fontSize: 14,
                                fontFamily: 'avenirMedium.ttf',
                                fontWeight: FontWeight.w700,
                                color: ConstColors.white),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Divider(
                    color: ConstColors.white,
                    height: 2,
                    thickness: 2,
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: SizedBox(
                      width: size.width * 1,
                      child: Row(
                        //mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          SizedBox(
                            width: size.width * 0.37,
                            child: const Text(
                              "K&N'S",
                              style: TextStyle(
                                  fontSize: 14,
                                  fontFamily: 'avenirMedium.ttf',
                                  color: ConstColors.white),
                            ),
                          ),
                          SizedBox(
                            width: size.width * 0.2,
                            child: Transform.scale(
                              scale: 1.3,
                              child: Checkbox(
                                side: const BorderSide(
                                    color: ConstColors.white, width: 9.0),
                                activeColor: ConstColors.white,
                                checkColor: ConstColors.orange,
                                materialTapTargetSize:
                                    MaterialTapTargetSize.shrinkWrap,
                                shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(5.0)),
                                value: abKNs,
                                onChanged: (value) {
                                  setState(() {
                                    abKNs = value!;
                                  });
                                },
                              ),
                            ),
                          ),
                          SizedBox(
                            width: size.width * 0.3,
                            child: Transform.scale(
                              scale: 1.3,
                              child: Checkbox(
                                side: const BorderSide(
                                    color: ConstColors.white, width: 9.0),
                                activeColor: ConstColors.white,
                                checkColor: ConstColors.orange,
                                materialTapTargetSize:
                                    MaterialTapTargetSize.shrinkWrap,
                                shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(5.0)),
                                value: abfkNs,
                                onChanged: (value) {
                                  setState(() {
                                    abfkNs = value!;
                                  });
                                },
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: SizedBox(
                      width: size.width * 1,
                      child: Row(
                        //mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          SizedBox(
                            width: size.width * 0.37,
                            child: const Text(
                              "MENU",
                              style: TextStyle(
                                  fontSize: 14,
                                  fontFamily: 'avenirMedium.ttf',
                                  color: ConstColors.white),
                            ),
                          ),
                          SizedBox(
                            width: size.width * 0.2,
                            child: Transform.scale(
                              scale: 1.3,
                              child: Checkbox(
                                side: const BorderSide(
                                    color: ConstColors.white, width: 9.0),
                                activeColor: ConstColors.white,
                                checkColor: ConstColors.orange,
                                materialTapTargetSize:
                                    MaterialTapTargetSize.shrinkWrap,
                                shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(5.0)),
                                value: abmenu,
                                onChanged: (value) {
                                  setState(() {
                                    abmenu = value!;
                                  });
                                },
                              ),
                            ),
                          ),
                          SizedBox(
                            width: size.width * 0.3,
                            child: Transform.scale(
                              scale: 1.3,
                              child: Checkbox(
                                side: const BorderSide(
                                    color: ConstColors.white, width: 9.0),
                                activeColor: ConstColors.white,
                                checkColor: ConstColors.orange,
                                materialTapTargetSize:
                                    MaterialTapTargetSize.shrinkWrap,
                                shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(5.0)),
                                value: abfmenu,
                                onChanged: (value) {
                                  setState(() {
                                    abfmenu = value!;
                                  });
                                },
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: SizedBox(
                      width: size.width * 1,
                      child: Row(
                        //mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          SizedBox(
                            width: size.width * 0.37,
                            child: const Text(
                              "SUFI",
                              style: TextStyle(
                                  fontSize: 14,
                                  fontFamily: 'avenirMedium.ttf',
                                  color: ConstColors.white),
                            ),
                          ),
                          SizedBox(
                            width: size.width * 0.2,
                            child: Transform.scale(
                              scale: 1.3,
                              child: Checkbox(
                                side: const BorderSide(
                                    color: ConstColors.white, width: 9.0),
                                activeColor: ConstColors.white,
                                checkColor: ConstColors.orange,
                                materialTapTargetSize:
                                    MaterialTapTargetSize.shrinkWrap,
                                shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(5.0)),
                                value: absufi,
                                onChanged: (value) {
                                  setState(() {
                                    absufi = value!;
                                  });
                                },
                              ),
                            ),
                          ),
                          SizedBox(
                            width: size.width * 0.3,
                            child: Transform.scale(
                              scale: 1.3,
                              child: Checkbox(
                                side: const BorderSide(
                                    color: ConstColors.white, width: 9.0),
                                activeColor: ConstColors.white,
                                checkColor: ConstColors.orange,
                                materialTapTargetSize:
                                    MaterialTapTargetSize.shrinkWrap,
                                shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(5.0)),
                                value: abfsufi,
                                onChanged: (value) {
                                  setState(() {
                                    abfsufi = value!;
                                  });
                                },
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: SizedBox(
                      width: size.width * 1,
                      child: Row(
                        //mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          SizedBox(
                            width: size.width * 0.37,
                            child: const Text(
                              "BIG BIRD",
                              style: TextStyle(
                                  fontSize: 14,
                                  fontFamily: 'avenirMedium.ttf',
                                  color: ConstColors.white),
                            ),
                          ),
                          SizedBox(
                            width: size.width * 0.2,
                            child: Transform.scale(
                              scale: 1.3,
                              child: Checkbox(
                                side: const BorderSide(
                                    color: ConstColors.white, width: 9.0),
                                activeColor: ConstColors.white,
                                checkColor: ConstColors.orange,
                                materialTapTargetSize:
                                    MaterialTapTargetSize.shrinkWrap,
                                shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(5.0)),
                                value: abbigbird,
                                onChanged: (value) {
                                  setState(() {
                                    abbigbird = value!;
                                  });
                                },
                              ),
                            ),
                          ),
                          SizedBox(
                            width: size.width * 0.3,
                            child: Transform.scale(
                              scale: 1.3,
                              child: Checkbox(
                                side: const BorderSide(
                                    color: ConstColors.white, width: 9.0),
                                activeColor: ConstColors.white,
                                checkColor: ConstColors.orange,
                                materialTapTargetSize:
                                    MaterialTapTargetSize.shrinkWrap,
                                shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(5.0)),
                                value: abfbigbird,
                                onChanged: (value) {
                                  setState(() {
                                    abfbigbird = value!;
                                  });
                                },
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: SizedBox(
                      width: size.width * 1,
                      child: Row(
                        //mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          SizedBox(
                            width: size.width * 0.37,
                            child: const Text(
                              "DAWN",
                              style: TextStyle(
                                  fontSize: 14,
                                  fontFamily: 'avenirMedium.ttf',
                                  color: ConstColors.white),
                            ),
                          ),
                          SizedBox(
                            width: size.width * 0.2,
                            child: Transform.scale(
                              scale: 1.3,
                              child: Checkbox(
                                side: const BorderSide(
                                    color: ConstColors.white, width: 9.0),
                                activeColor: ConstColors.white,
                                checkColor: ConstColors.orange,
                                materialTapTargetSize:
                                    MaterialTapTargetSize.shrinkWrap,
                                shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(5.0)),
                                value: abdawn,
                                onChanged: (value) {
                                  setState(() {
                                    abdawn = value!;
                                  });
                                },
                              ),
                            ),
                          ),
                          SizedBox(
                            width: size.width * 0.3,
                            child: Transform.scale(
                              scale: 1.3,
                              child: Checkbox(
                                side: const BorderSide(
                                    color: ConstColors.white, width: 9.0),
                                activeColor: ConstColors.white,
                                checkColor: ConstColors.orange,
                                materialTapTargetSize:
                                    MaterialTapTargetSize.shrinkWrap,
                                shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(5.0)),
                                value: abfdawn,
                                onChanged: (value) {
                                  setState(() {
                                    abfdawn = value!;
                                  });
                                },
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: SizedBox(
                      width: size.width * 1,
                      child: Row(
                        //mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          SizedBox(
                            width: size.width * 0.37,
                            child: const Text(
                              "PK MEAT",
                              style: TextStyle(
                                  fontSize: 14,
                                  fontFamily: 'avenirMedium.ttf',
                                  color: ConstColors.white),
                            ),
                          ),
                          SizedBox(
                            width: size.width * 0.2,
                            child: Transform.scale(
                              scale: 1.3,
                              child: Checkbox(
                                side: const BorderSide(
                                    color: ConstColors.white, width: 9.0),
                                activeColor: ConstColors.white,
                                checkColor: ConstColors.orange,
                                materialTapTargetSize:
                                    MaterialTapTargetSize.shrinkWrap,
                                shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(5.0)),
                                value: abpkmeat,
                                onChanged: (value) {
                                  setState(() {
                                    abpkmeat = value!;
                                  });
                                },
                              ),
                            ),
                          ),
                          SizedBox(
                            width: size.width * 0.3,
                            child: Transform.scale(
                              scale: 1.3,
                              child: Checkbox(
                                side: const BorderSide(
                                    color: ConstColors.white, width: 9.0),
                                activeColor: ConstColors.white,
                                checkColor: ConstColors.orange,
                                materialTapTargetSize:
                                    MaterialTapTargetSize.shrinkWrap,
                                shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(5.0)),
                                value: abfpkmeat,
                                onChanged: (value) {
                                  setState(() {
                                    abfpkmeat = value!;
                                  });
                                },
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: SizedBox(
                      width: size.width * 1,
                      child: Row(
                        //mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          SizedBox(
                            width: size.width * 0.37,
                            child: const Text(
                              "MONSALWA",
                              style: TextStyle(
                                  fontSize: 14,
                                  fontFamily: 'avenirMedium.ttf',
                                  color: ConstColors.white),
                            ),
                          ),
                          SizedBox(
                            width: size.width * 0.2,
                            child: Transform.scale(
                              scale: 1.3,
                              child: Checkbox(
                                side: const BorderSide(
                                    color: ConstColors.white, width: 9.0),
                                activeColor: ConstColors.white,
                                checkColor: ConstColors.orange,
                                materialTapTargetSize:
                                    MaterialTapTargetSize.shrinkWrap,
                                shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(5.0)),
                                value: abmonsawala,
                                onChanged: (value) {
                                  setState(() {
                                    abmonsawala = value!;
                                  });
                                },
                              ),
                            ),
                          ),
                          SizedBox(
                            width: size.width * 0.3,
                            child: Transform.scale(
                              scale: 1.3,
                              child: Checkbox(
                                side: const BorderSide(
                                    color: ConstColors.white, width: 9.0),
                                activeColor: ConstColors.white,
                                checkColor: ConstColors.orange,
                                materialTapTargetSize:
                                    MaterialTapTargetSize.shrinkWrap,
                                shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(5.0)),
                                value: abfmonsawala,
                                onChanged: (value) {
                                  setState(() {
                                    abfmonsawala = value!;
                                  });
                                },
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 55,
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
                    height: 55,
                    width: size.width * 0.9,
                    child: ReusableTextField(
                        label: "Auditor's Remarks",
                        controllerField: auditorRemarksController,
                        readonly: false,
                        maxvalue: 2,
                        radiusValue: 4.0),
                  ),
                  const SizedBox(height: 15),
                  ResuableContainer(title: "Customer Contact Information"),
                  const SizedBox(height: 15),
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
                  SizedBox(
                    height: 55,
                    width: size.width * 0.9,
                    child: ReusableTextField(
                      controllerField: locationController,
                      readonly: true,
                      label: "Location",
                      prefixicon: GestureDetector(
                        onTap: () {
                          Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (context) {
                                return PlacePicker(
                                  apiKey: gMapKey,
                                  initialPosition:
                                      const LatLng(37.7749, -122.4194),
                                  useCurrentLocation: true,
                                  selectInitialPosition: true,
                                  onPlacePicked: (result) {
                                    locationLatitude =
                                        result.geometry!.location.lat;
                                    locationLongitude =
                                        result.geometry!.location.lng;
                                    setState(() {
                                      locationController.text =
                                          "Lat: $locationLatitude, Long: $locationLongitude";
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
                      radiusValue: 4.0,
                    ),
                  ),
                  const SizedBox(height: 20),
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
                                      height: 110,
                                      width: size.width * 0.26,
                                      child: Stack(
                                        children: [
                                          Container(
                                            height: 120,
                                            width: size.width * 0.25,
                                            decoration: BoxDecoration(
                                                border: Border.all(
                                                    color: Colors.white)),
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
                                        ? const Text('image_1')
                                        : index == 1
                                            ? const Text('image_2')
                                            : index == 2
                                                ? const Text('image_3')
                                                : index == 3
                                                    ? const Text('image_4')
                                                    : index == 4
                                                        ? const Text('image_5')
                                                        : index == 5
                                                            ? const Text(
                                                                'image_6')
                                                            : const Text(
                                                                'Extra'),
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
                                      width: 3, color: ConstColors.white),
                                  borderRadius: BorderRadius.circular(4),
                                  color: ConstColors.yellowColor,
                                ),
                                child: const Center(
                                  child: Text(
                                    "Pictures",
                                    style: TextStyle(
                                        color: ConstColors.black,
                                        fontFamily: 'avenirMedium.ttf',
                                        fontSize: 16,
                                        fontWeight: FontWeight.w600),
                                  ),
                                ),
                              ),
                              GestureDetector(
                                onTap: () async {
                                  if (base64Strings.length <= 5) {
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
                                        } else {
                                          debugPrint("Unexpected index: $i");
                                        }
                                      }
                                      setState(() {});
                                    }
                                  } else {
                                    Fluttertoast.showToast(
                                        msg: "Maximum 6 image allowed!");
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
                                return const BootomNavigation();
                              }));
                            },
                            icon: const Icon(
                              Icons.cancel_rounded,
                              color: ConstColors.white,
                            ),
                            name: "Cancel",
                            colors: ConstColors.darkblue,
                          ),
                        ),
                        SizedBox(
                          height: 40,
                          width: 120,
                          child: Consumer<AvailabilityController>(
                              builder: (context, rac, c) {
                            return rac.isLoading
                                ? const SizedBox(
                                    width: 40,
                                    child: CircularProgressIndicator())
                                : ReusableButtons(
                                    onPressed: () async {
                                      String? userId = AppPreferences.getString(
                                          AppPreferences.userID);
                                      // for (int i = 0;
                                      // i < brandsNames.length;
                                      // i++) {
                                      // selectedBrands[i] =
                                      // brandResult(
                                      // [brandsNames[i]]);
                                      final editAvailability = {
                                        "remarks":
                                            customerRemarksController.text,
                                        "whatsapp_no": whatsappController.text,
                                        "lat": locationLatitude ??
                                            '${widget.availabilityData?.lat ?? ''}',
                                        "lon": locationLongitude ??
                                            '${widget.availabilityData?.lon ?? ''}',
                                        // "image_1":frontSide ?? "",
                                        // "image_2":freezerInside ?? "",
                                        // "image_3":freezerOutside ??"",
                                        // "image_4":priceList ?? "",
                                        // "image_5":barcode ?? "",
                                        // "image_6":extra1 ??"",
                                        "updated_by": userId,
                                        "aac_perm_close":
                                            aacPermClose ? "Y" : "N",
                                        "aac_change_bussiness":
                                            aacChagneBussiness ? "Y" : "N",
                                        "aac_sale_low": aacSaleLow ? "Y" : "N",
                                        "aac_delay_payment":
                                            aacDelayPayment ? "Y" : "N",
                                        "aac_misusing_freezer":
                                            aacMisusingFreezer ? "Y" : "N",
                                        "aac_use_limited_stock":
                                            aacUseLimitedStock ? "Y" : "N",
                                        "aac_for_low_sale":
                                            aacForLowSale ? "Y" : "N",
                                        "aac_wanted_margin":
                                            aacWantedMargin ? "Y" : "N",
                                        "aac_return_and_damaged":
                                            aacReturnAndDamaged ? "Y" : "N",
                                        "aac_want_freezer_rent":
                                            aacWantFreezerRent ? "Y" : "N",
                                        "acc_other": accOtherController.text,
                                        "ab_k_ns": abKNs ? "Y" : "N",
                                        "abf_k_ns": abfkNs ? "Y" : "N",
                                        "ab_sufi": absufi ? "Y" : "N",
                                        "abf_sufi": abfsufi ? "Y" : "N",
                                        "ab_menu": abmenu ? "Y" : "N",
                                        "abf_menu": abfmenu ? "Y" : "N",
                                        "ab_big_bird": abbigbird ? "Y" : "N",
                                        "abf_big_bird": abfbigbird ? "Y" : "N",
                                        "ab_dawn": abdawn ? "Y" : "N",
                                        "abf_dawn": abfdawn ? "Y" : "N",
                                        "ab_pk_meat": abpkmeat ? "Y" : "N",
                                        "abf_pk_meat": abfpkmeat ? "Y" : "N",
                                        "ab_monsawala": abmonsawala ? "Y" : "N",
                                        "abf_monsawala":
                                            abfmonsawala ? "Y" : "N",
                                        "auditer_remarks":
                                            auditorRemarksController.text
                                      };
                                      rac.editAvailabilityForm(
                                          editAvailability,
                                          context,
                                          widget.availabilityData!.closeId!);
                                      setState(() {});
                                    },
                                    // icon: const Icon(Icons.update,
                                    //     color: ConstColors.white),
                                    name: "Update",
                                    colors: ConstColors.darkblue,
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
}
