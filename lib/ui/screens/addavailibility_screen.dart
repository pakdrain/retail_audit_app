import 'dart:convert';
import 'dart:io';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:google_maps_place_picker_mb/google_maps_place_picker.dart';
import 'package:keep_screen_on/keep_screen_on.dart';
import 'package:provider/provider.dart';
import 'package:retail_audit_app/ui/screens/mvm.dart';
import 'package:retail_audit_app/ui/widgets/navigation_bar.dart';
import '../../constants/constants.dart';
import '../../constants/gmap_key.dart';
import '../../controller/Ar_customer_controller.dart';
import '../../controller/availabilty_controller.dart';
import '../../controller/customerdetails_controller.dart';
import '../../models/ar_customers_models.dart';
import '../../models/customerdetails_model.dart';
import '../../models/sales_persons_models.dart';
import '../../services/shared_pref_service.dart';
import '../widgets/compressimage.dart';

import '../widgets/regions.dart';
import '../widgets/reuseable_buttons.dart';
import '../widgets/reuseable_text_field.dart';
import '../widgets/reuseble_conatiner.dart';
class AvailibilityAudit extends StatefulWidget {
  const AvailibilityAudit({super.key});

  @override
  State<AvailibilityAudit> createState() => _AvailibilityAuditState();
}

class _AvailibilityAuditState extends State<AvailibilityAudit> {
  String brandResult(List<BrandsNames> selectedBrands) {
    String result = "";
    for (var brandsNames in selectedBrands) {
      result += brandsNames.brandSelected ? "Y" : "N";
    }

    return result;
  }

  String freezerResult(List<BrandsNames> selectedBrands) {
    String result = "";
    for (var brandsNames in selectedBrands) {
      result += brandsNames.freezerSelected ? "Y" : "N";
    }

    return result;
  }
  int? closeId;
  List<String> brandResults = List.filled(brandsNames.length, "");
  List<String> freezerResults = List.filled(brandsNames.length, "");
  List<BrandsNames> selectedBrands = [];
  List<BrandsNames> selectedFreezer = [];
  List<String?> base64Strings = [];
  Regions? region;
  CustomerTypes? customerTypes;
  SalesPersons? selectSalesPerson;
  bool aacPermClose = false;
  bool aacChagneBussiness = false;
  bool aacSaleLow  =false;
  bool aacDelayPayment =false;
  bool aacMisusingFreezer =false;
  bool aacUseLimitedStock =false;
  bool aacForLowSale =false;
  bool aacWantedMargin =false;
  bool aacReturnAndDamaged =false;
  bool aacWantFreezerRent =false;
  bool abKNs = false;
  bool abfkNs = false;
  bool absufi  =false;
  bool abfsufi =false;
  bool abmenu =false;
  bool abfmenu =false;
  bool abbigbird =false;
  bool abfbigbird =false;
  bool abdawn =false;
  bool abfdawn =false;
  bool abpkmeat =false;
  bool abfpkmeat =false;
  bool abmonsawala =false;
  bool abfmonsawala =false;
  CompressImage compressImage = CompressImage();
  CustomerDetails? customerDetails;
  ArCustomers? selectedCustomer;
  CityOfCustomers? selectedCity;
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      closeId = null;
      Provider.of<ArCustomersController>(context, listen: false)
          .getCustomerData();
      Provider.of<ArCustomersController>(context, listen: false)
          .getCityOfCustomers();
    });
    KeepScreenOn.turnOn(withAllowLockWhileScreenOn: true);

  }
  double? locationLatitude;
  double? locationLongitude;
  final customerNameController = TextEditingController();
  final salesNameController = TextEditingController();
  final accOtherController = TextEditingController();
  final whatsappController = TextEditingController();
  final locationController = TextEditingController();

  final auditorRemarksController = TextEditingController();
  final customerRemarksController = TextEditingController();
  @override
  void dispose(){
    customerNameController.dispose();
    salesNameController.dispose();
    accOtherController.dispose();
    whatsappController.dispose();
    locationController.dispose();
    auditorRemarksController.dispose();
    customerRemarksController.dispose();
    super.dispose();
  }
  String? image1;
  String? image2;
  String? image3;
  String? image4;
  String? image5;
  String? image6;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 40,
        leading: IconButton(onPressed: (){
          Navigator.pop(context);
        }, icon: Icon(Icons.arrow_back_ios_new_outlined,size: 15,)),
        automaticallyImplyLeading: false,
        backgroundColor: ConstColors.greenColor,
        elevation: 0.0,
        iconTheme: const IconThemeData(color: Colors.white),

        title:Text("Availability Audit",
    style: TextStyle( color: ConstColors.white, fontSize: 16, fontWeight: FontWeight.w700,fontFamily: 'avenirMedium.ttf')),
      ),
      body: LayoutBuilder(
        builder: (BuildContext context, BoxConstraints constraints) {
          return
          Container(
            height: constraints.maxHeight,
            width: constraints.maxWidth,
            decoration: BoxDecoration(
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
                child: Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      ResuableContainer(title: "Customer Information"),
                      const SizedBox(height: 15),
                      SizedBox(
                        width: size.width * 0.9,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            Container(
                              height: 55,
                              width: size.width * 0.43,
                              // decoration: BoxDecoration(
                              //   color: Colors.red,
                              //   boxShadow: [
                              //     BoxShadow(
                              //       color: Colors.grey.shade300,
                              //       blurRadius: 16,
                              //       offset:
                              //       const Offset(0, 2), // Shadow position
                              //     ),
                              //   ],
                              //   borderRadius: BorderRadius.circular(12),
                              // ),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(12),
                                child: DropdownButtonHideUnderline(
                                  child: DropdownButtonFormField<Regions>(
                                    focusColor: Colors.white,
                                    iconSize: 30,
                                    elevation: 0,
                                    style: const TextStyle(
                                        fontSize: 16,
                                        color: ConstColors.black,
                                        fontWeight: FontWeight.w600),
                                    value: region,
                                    decoration: const InputDecoration(
                                      contentPadding: EdgeInsets.symmetric(
                                          vertical: 8, horizontal: 16),
                                      label: Text("Region",style: TextStyle(fontFamily: 'avenirMedium.ttf'),),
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
                                      selectedCity = null;
                                      selectedCustomer = null;
                                    },
                                    onChanged: (newvalue) {
                                      setState(() {
                                        region = newvalue!;
                                        Provider.of<ArCustomersController>(
                                            context,
                                            listen: false)
                                            .getCloseCustomerData(
                                          regions: region!.regionValue,
                                        );
                                      });
                                      setState(() {
                                        Provider.of<ArCustomersController>(
                                            context,
                                            listen: false)
                                            .getCityOfCustomers(
                                          regions: region!.regionValue,
                                        );
                                      });
                                    },
                                    items: regionList.map((valueItem) {
                                      return DropdownMenuItem(
                                        value: valueItem,
                                        child: Text(valueItem.regionName!),
                                      );
                                    }).toList(),
                                  ),
                                ),
                              ),
                            ),
                            Consumer<ArCustomersController>(
                              builder: (context, city, child) {
                                if (city.isLoading) {
                                  return const SizedBox(
                                      height: 20,
                                      width: 20,
                                      child: const CircularProgressIndicator());
                                } else {
                                  return Container(
                                    height: 55,
                                    width: size.width * 0.46,
                                    // decoration: BoxDecoration(
                                    //   color: Colors.white,
                                    //   boxShadow: [
                                    //     BoxShadow(
                                    //       color: Colors.grey.shade300,
                                    //       blurRadius: 16,
                                    //       offset: const Offset(
                                    //           0, 2), // Shadow position
                                    //     ),
                                    //   ],
                                    //   borderRadius: BorderRadius.circular(12),
                                    // ),
                                    child: ClipRRect(
                                      borderRadius: BorderRadius.circular(12),
                                      child: DropdownButtonFormField<
                                          CityOfCustomers>(
                                        focusColor: Colors.white,
                                        elevation: 0,
                                        iconSize: 30,
                                        style: const TextStyle(
                                          fontSize: 14,
                                          color: ConstColors.black,
                                          fontWeight: FontWeight.w600,
                                        ),
                                        value: selectedCity,
                                        decoration: const InputDecoration(
                                          contentPadding: EdgeInsets.symmetric(
                                            vertical: 8,
                                            horizontal: 16,
                                          ),
                                          label: Text("City",style: TextStyle(fontFamily: 'avenirMedium.ttf'),),
                                          filled: true,
                                          fillColor: Colors.white,
                                          border: InputBorder.none,
                                          focusedBorder: InputBorder.none,
                                          enabledBorder: InputBorder.none,
                                          errorBorder: InputBorder.none,
                                          disabledBorder: InputBorder.none,
                                          floatingLabelStyle: TextStyle(
                                            color: ConstColors.black,
                                            fontSize: 18,
                                          ),
                                        ),
                                        onTap: () {
                                          selectedCustomer = null;
                                        },
                                        onChanged: (value) {
                                          setState(() {
                                            selectedCity = value!;
                                            Provider.of<ArCustomersController>(
                                                context,
                                                listen: false
                                            ).getCloseCustomerData(
                                              city: selectedCity!.cityName,
                                              regions: region?.regionValue,
                                            );
                                          });
                                        },
                                        items: city.cityLists.map((valueItem) {
                                          return DropdownMenuItem(
                                            value: valueItem,
                                            child: Text(
                                                valueItem!.cityName ?? ''),
                                          );
                                        }).toList(),
                                      ),
                                    ),
                                  );
                                }
                              },
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 10),
                      Container(
                        height: 55,
                        width: size.width * 0.9,
                        // decoration: BoxDecoration(
                        //   color: Colors.white,
                        //   boxShadow: [
                        //     BoxShadow(
                        //       color: Colors.grey.shade300,
                        //       blurRadius: 16,
                        //       offset:
                        //       const Offset(0, 2), // Shadow position
                        //     ),
                        //   ],
                        //   borderRadius: BorderRadius.circular(12),
                        // ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: DropdownButtonHideUnderline(
                            child: DropdownButtonFormField<CustomerTypes>(
                              focusColor: Colors.white,
                              elevation: 0,
                              iconSize: 30,
                              style: const TextStyle(
                                  fontSize: 14,
                                  color: ConstColors.black,
                                  fontWeight: FontWeight.w600),
                              value: customerTypes,
                              decoration: const InputDecoration(
                                contentPadding: EdgeInsets.symmetric(
                                    vertical: 8, horizontal: 16),
                                label: Text("Customer Type",style: TextStyle(fontFamily: 'avenirMedium.ttf'),),
                                filled: true,
                                fillColor: Colors.white,
                                border: InputBorder.none,
                                focusedBorder: InputBorder.none,
                                enabledBorder: InputBorder.none,
                                errorBorder: InputBorder.none,
                                disabledBorder: InputBorder.none,
                                floatingLabelStyle: TextStyle(
                                    color: ConstColors.black, fontSize: 18),
                              ),
                              onTap: () {
                                selectedCustomer = null;
                              },
                              onChanged: (value) {
                                customerTypes = value!;
                                Provider.of<ArCustomersController>(
                                    context,
                                    listen: false
                                ).getCloseCustomerData(
                                  city: selectedCity?.cityId,
                                  regions: region!.regionValue,
                                  customerType: customerTypes!.custTypeValue,
                                );
                                setState(() {});
                              },
                              items: customerTypesList.map((valueItem) {
                                return DropdownMenuItem(
                                  value: valueItem,
                                  child: Text(valueItem.custType!),
                                );
                              }).toList(),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),
                      Container(
                        height: 55,
                        width: size.width * 0.9,
                        decoration: BoxDecoration(
                          // boxShadow: [
                          //   BoxShadow(
                          //     color: Colors.grey.shade300,
                          //     blurRadius: 16,
                          //     offset: const Offset(0, 2), // Shadow position
                          //   ),
                          // ],
                          color: Colors.white,
                          // border: Border.all(color: Colors.black54),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Consumer<ArCustomersController>(
                            builder: (context, arCustomersController, child) {
                              if (arCustomersController.isLoading) {
                                return const Center(
                                  child: SizedBox(
                                      height: 20,
                                      width: 20,
                                      child: CircularProgressIndicator()),
                                );
                              } else {
                                return DropdownButtonHideUnderline(
                                  child: DropdownButton2<ArCustomers>(
                                    iconStyleData: const IconStyleData(
                                        iconSize: 30),
                                    isExpanded: true,
                                    value: selectedCustomer,
                                    hint: const Text("Select customer",style: TextStyle(fontFamily: 'avenirMedium.ttf'),),
                                    onChanged: (selectedValue) {
                                      // Future.delayed(const Duration(milliseconds: 200), (){
                                      selectedCustomer = selectedValue!;
                                      salesNameController.text =
                                      '${selectedCustomer!.salesPersonId ??
                                          ''} - ${selectedCustomer!
                                          .salesPersonName ?? ''} ';
                                      setState(() {});
                                    },
                                    items: arCustomersController.arCustomersList
                                        .map((customer) {
                                      return DropdownMenuItem<ArCustomers>(
                                        value: customer,
                                        child: Text(
                                          '${customer.customerId ??
                                              ""} - ${customer.customerName ??
                                              ""}',
                                        ),
                                      );
                                    }).toList(),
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
                                            prefixIcon: const Icon(
                                                Icons.search),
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
                                            '${item.value!.customerId} - ${item
                                            .value!
                                            .customerName}';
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
                      const SizedBox(height: 10),
                      SizedBox(height: 55,
                        width: size.width * 0.9,
                        child: ReusableTextField(
                          controllerField: salesNameController,
                          readonly: true,
                          label: "Sales Person",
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
                                side: BorderSide(color: ConstColors.white, width: 9.0),
                                activeColor: ConstColors.white,
                                checkColor:ConstColors.orange,
                                value: aacPermClose,
                                materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(5.0),

                                ),
                                onChanged: (value) {
                                  setState(() {
                                    aacPermClose = value!;
                                  });
                                },
                              ),
                            ),
                            SizedBox(
                              width: size.width * 0.8,
                              child: Align(
                                child: const Text(
                                  'The customer has permanently closed business with sabroso.', textAlign: TextAlign.justify,
                                  style: TextStyle(fontSize: 14, color:Colors.white,fontFamily: 'avenirMedium.ttf'),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 10),
                      SizedBox(
                        width: size.width * 1,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Transform.scale(
                              scale: 1.3,
                              child: Checkbox(
                                side: BorderSide(color: ConstColors.white, width: 9.0),
                                activeColor: ConstColors.white,
                                checkColor:ConstColors.orange ,
                               // checkColor:ConstColors.black ,
                                value: aacChagneBussiness,
                                materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(5.0),
                                ),
                                onChanged: (value) {
                                  setState(() {
                                    aacChagneBussiness = value!;
                                  });
                                },
                               // side: BorderSide(color: ConstColors.white, width: 2.0),
                              ),
                            ),
                            SizedBox(
                              width: size.width * 0.8,
                              child: const Text(
                                'The customer has changed the business location.',
                                style: TextStyle(fontSize: 14, color:Colors.white,fontFamily: 'avenirMedium.ttf'),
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
                                side: BorderSide(color: ConstColors.white, width: 9.0),
                                activeColor: ConstColors.white,
                                checkColor:ConstColors.orange ,
                                value: aacSaleLow,
                                materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(5.0),

                                ),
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
                                style: TextStyle(fontSize: 14, color:Colors.white,fontFamily: 'avenirMedium.ttf'),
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
                                side: BorderSide(color: ConstColors.white, width: 9.0),
                                activeColor: ConstColors.white,
                                checkColor:ConstColors.orange ,
                                value: aacDelayPayment,
                                materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(5.0),

                                ),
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
                                style: TextStyle(fontSize: 14, color:Colors.white,fontFamily: 'avenirMedium.ttf'),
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
                                side: BorderSide(color: ConstColors.white, width: 9.0),
                                activeColor: ConstColors.white,
                                checkColor:ConstColors.orange ,
                                value: aacMisusingFreezer,
                                materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(5.0),

                                ),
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

                                style: TextStyle(fontSize: 14, color:Colors.white,fontFamily: 'avenirMedium.ttf'),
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
                                side: BorderSide(color: ConstColors.white, width: 9.0),
                                activeColor: ConstColors.white,
                                checkColor:ConstColors.orange ,
                                value: aacUseLimitedStock,
                                materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(5.0),

                                ),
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
                                style: TextStyle(fontSize: 14, color:Colors.white,fontFamily: 'avenirMedium.ttf'),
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
                                side: BorderSide(color: ConstColors.white, width: 9.0),
                                activeColor: ConstColors.white,
                                checkColor:ConstColors.orange ,
                                materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(5.0),

                                ),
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
                                style: TextStyle(fontSize: 14, color:Colors.white,fontFamily: 'avenirMedium.ttf'),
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
                                side: BorderSide(color: ConstColors.white, width: 9.0),
                                activeColor: ConstColors.white,
                                checkColor:ConstColors.orange ,
                                value: aacWantedMargin,
                                materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(5.0),

                                ),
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
                                style: TextStyle(fontSize: 14, color:Colors.white,fontFamily: 'avenirMedium.ttf'),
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
                                side: BorderSide(color: ConstColors.white, width: 9.0),
                                activeColor: ConstColors.white,
                                checkColor:ConstColors.orange ,
                                value: aacReturnAndDamaged,
                                materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(5.0),

                                ),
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
                                style: TextStyle(fontSize: 14, color:Colors.white,fontFamily: 'avenirMedium.ttf'),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Builder(
                          builder: (context) {
                            return const SizedBox(height: 10);
                          }
                      ),
                      SizedBox(
                        width: size.width * 1,
                        child: Row(
                          children: [
                            Transform.scale(
                              scale: 1.3,
                              child: Checkbox(
                                side: BorderSide(color: ConstColors.white, width: 9.0),
                                activeColor: ConstColors.white,
                                checkColor:ConstColors.orange ,
                                value: aacWantFreezerRent,
                                materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(5.0),
                                ),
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
                                style: TextStyle(fontSize: 14, color:Colors.white,fontFamily: 'avenirMedium.ttf'),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(
                          height: 10),
                      SizedBox(
                        height: 55,
                        width: size.width * 1,
                        child: ReusableTextField(
                            label: "Others (Comments)",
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
                                child: const Text("Brand Name",
                                  style: TextStyle(fontSize: 14,color: Colors.white,
                                      fontWeight: FontWeight.w700,fontFamily: 'avenirMedium.ttf'),)),

                            SizedBox(
                                width: size.width * 0.25,
                                child: const Text("Available", style: TextStyle(
                                    fontSize: 14,color: Colors.white,fontFamily: 'avenirMedium.ttf',
                                    fontWeight: FontWeight.w700))),
                            SizedBox(
                              width: size.width * 0.25,
                              child: const Text("Freezer", style: TextStyle(
                                  fontSize: 14,color: Colors.white,
                                  fontWeight: FontWeight.w700,fontFamily: 'avenirMedium.ttf'),),),
                          ],
                        ),
                      ),
                      const Divider(color: ConstColors.white, height: 2,thickness: 2,),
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
                                  style: TextStyle(fontSize: 14,color: Colors.white,fontFamily: 'avenirMedium.ttf'),
                                ),
                              ),
                              SizedBox(
                                width: size.width * 0.2,
                                child: Transform.scale(
                                  scale: 1.3,
                                  child: Checkbox(
                                    side: BorderSide(color: ConstColors.white, width: 9.0),
                                    activeColor: ConstColors.white,
                                    checkColor:ConstColors.orange ,
                                    materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(5.0),

                                    ),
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
                                    side: BorderSide(color: ConstColors.white, width: 9.0),
                                    activeColor: ConstColors.white,
                                    checkColor:ConstColors.orange ,
                                    value: abfkNs,
                                    materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(5.0),

                                    ),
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
                                  style: TextStyle(fontSize: 14,color: Colors.white,fontFamily: 'avenirMedium.ttf'),
                                ),
                              ),
                              SizedBox(
                                width: size.width * 0.2,
                                child: Transform.scale(
                                  scale: 1.3,
                                  child: Checkbox(
                                    side: BorderSide(color: ConstColors.white, width: 9.0),
                                    activeColor: ConstColors.white,
                                    checkColor:ConstColors.orange ,
                                    value: abmenu,
                                    materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(5.0),

                                    ),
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
                                    side: BorderSide(color: ConstColors.white, width: 9.0),
                                    activeColor: ConstColors.white,
                                    checkColor:ConstColors.orange ,
                                    value: abfmenu,
                                    materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(5.0),

                                    ),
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
                                  style: TextStyle(fontSize: 14,color: Colors.white,fontFamily: 'avenirMedium.ttf'),
                                ),
                              ),
                              SizedBox(
                                width: size.width * 0.2,
                                child: Transform.scale(
                                  scale: 1.3,
                                  child: Checkbox(
                                    side: BorderSide(color: ConstColors.white, width: 9.0),
                                    activeColor: ConstColors.white,
                                    checkColor:ConstColors.orange ,
                                    value: absufi,
                                    materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(5.0),

                                    ),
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
                                    side: BorderSide(color: ConstColors.white, width: 9.0),
                                    activeColor: ConstColors.white,
                                    checkColor:ConstColors.orange ,
                                    value: abfsufi,
                                    materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(5.0),

                                    ),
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
                                  style: TextStyle(fontSize: 14,color: Colors.white,fontFamily: 'avenirMedium.ttf'),
                                ),
                              ),
                              SizedBox(
                                width: size.width * 0.2,
                                child: Transform.scale(
                                  scale: 1.3,
                                  child: Checkbox(
                                    side: BorderSide(color: ConstColors.white, width: 9.0),
                                    activeColor: ConstColors.white,
                                    checkColor:ConstColors.orange ,
                                    value: abbigbird,
                                    materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(5.0),

                                    ),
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
                                    side: BorderSide(color: ConstColors.white, width: 9.0),
                                    activeColor: ConstColors.white,
                                    checkColor:ConstColors.orange ,
                                    value: abfbigbird,
                                    materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(5.0),

                                    ),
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
                                  style: TextStyle(fontSize: 14,color: Colors.white,fontFamily: 'avenirMedium.ttf'),
                                ),
                              ),
                              SizedBox(
                                width: size.width * 0.2,
                                child:Transform.scale(
                                  scale: 1.3,
                                  child: Checkbox(
                                    side: BorderSide(color: ConstColors.white, width: 9.0),
                                    activeColor: ConstColors.white,
                                    checkColor:ConstColors.orange ,
                                    value: abdawn,
                                    materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(5.0),

                                    ),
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
                                    side: BorderSide(color: ConstColors.white, width: 9.0),
                                    activeColor: ConstColors.white,
                                    checkColor:ConstColors.orange ,
                                    value: abfdawn,
                                    materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(5.0),

                                    ),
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
                                  style: TextStyle(fontSize: 14,color: Colors.white,fontFamily: 'avenirMedium.ttf'),
                                ),
                              ),
                              SizedBox(
                                width: size.width * 0.2,
                                child: Transform.scale(
                                  scale: 1.3,
                                  child: Checkbox(
                                    side: BorderSide(color: ConstColors.white, width: 9.0),
                                    activeColor: ConstColors.white,
                                    checkColor:ConstColors.orange ,
                                    value: abpkmeat,
                                    materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(5.0),

                                    ),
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
                                    side: BorderSide(color: ConstColors.white, width: 9.0),
                                    activeColor: ConstColors.white,
                                    checkColor:ConstColors.orange ,
                                    value: abfpkmeat,
                                    materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(5.0),

                                    ),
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
                                  style: TextStyle(fontSize: 14,color: Colors.white,fontFamily: 'avenirMedium.ttf'),
                                ),
                              ),
                              SizedBox(
                                width: size.width * 0.2,
                                child: Transform.scale(
                                  scale: 1.3,
                                  child: Checkbox(
                                    side: BorderSide(color: ConstColors.white, width: 9.0),
                                    activeColor: ConstColors.white,
                                    checkColor:ConstColors.orange ,
                                    value: abmonsawala,
                                    materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(5.0),

                                    ),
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
                                    side: BorderSide(color: ConstColors.white, width: 9.0),
                                    activeColor: ConstColors.white,
                                    checkColor:ConstColors.orange ,
                                    value: abfmonsawala,
                                    materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(5.0),

                                    ),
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
                      // ListView.builder(
                      //   itemCount: brandsNames.length,
                      //   shrinkWrap: true,
                      //   physics: NeverScrollableScrollPhysics(),
                      //   itemBuilder:
                      //       (context, index) {
                      //     return ListTile(
                      //       contentPadding:
                      //       const EdgeInsets.only(left: 10),
                      //       title:
                      //       Text(
                      //           brandsNames[index]
                      //               .title),
                      //       trailing: SizedBox(
                      //         width:size.width*0.6,
                      //         child:Row(
                      //           mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      //           children: [
                      //             Checkbox(
                      //               checkColor:
                      //               Colors.white,
                      //               activeColor:
                      //               Colors.blue,
                      //               value:brandsNames[index]
                      //                   .brandSelected,
                      //               onChanged: (value) {
                      //                 setState(() {
                      //                   brandsNames[index]
                      //                       .brandSelected =
                      //                       value ?? false;
                      //
                      //                   if (brandsNames[index]
                      //                       .brandSelected) {
                      //                     selectedBrands
                      //                         .add(brandsNames[
                      //                     index]);
                      //                   } else {
                      //                     selectedBrands
                      //                         .remove(
                      //                         brandsNames[
                      //                         index]);
                      //                   }
                      //                 });
                      //
                      //                 //builderState(() {});
                      //               },
                      //             ),
                      //             Checkbox(
                      //               checkColor:
                      //               Colors.white,
                      //               activeColor:
                      //               Colors.blue,
                      //               value:brandsNames[index]
                      //                   .freezerSelected,
                      //               onChanged: (value) {
                      //                 setState(() {
                      //                   brandsNames[index]
                      //                       .freezerSelected =
                      //                       value ?? false;
                      //
                      //                   if (brandsNames[index]
                      //                       .freezerSelected) {
                      //                     selectedFreezer
                      //                         .add(brandsNames[
                      //                     index]);
                      //                   } else {
                      //                     selectedFreezer
                      //                         .remove(
                      //                         brandsNames[
                      //                         index]);
                      //                   }
                      //                 });
                      //                 //builderState(() {});
                      //               },
                      //             ),
                      //           ],
                      //         ),
                      //       ),
                      //     );
                      //   },
                      // ),
                      const SizedBox(height: 15),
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
                                          height: 120,
                                          width: size.width * 0.26,
                                          child: Stack(
                                            children: [
                                              Container(
                                                height: 120,
                                                width: size.width * 0.25,
                                                decoration: BoxDecoration(
                                                    border:
                                                    Border.all(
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
                                                  backgroundColor: ConstColors
                                                      .white,
                                                  radius: 18,
                                                  child: IconButton(
                                                    onPressed: () {
                                                      base64Strings.removeAt(
                                                          index);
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
                                            ? const Text('image1')
                                            : index == 1
                                            ? const Text('image2')
                                            : index == 2
                                            ? const Text('image3')
                                            : index == 3
                                            ? const Text('image4')
                                            : index == 4
                                            ? const Text('image5')
                                            : const Text(
                                            'image6'),
                                      ],
                                    );
                                  }),
                            ),
                            Positioned(
                              left: 10,
                              right: 10,
                              top: 0,
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment
                                    .spaceBetween,
                                children: [
                                  Container(
                                    height:35,
                                    padding: const EdgeInsets.only(
                                        bottom: 4, left: 10, right: 10),
                                    decoration: BoxDecoration(
                                      border: Border.all(width: 3,color: ConstColors.white),
                                      borderRadius: BorderRadius.circular(4),
                                      color: ConstColors.yellowColor,
                                    ),
                                    child: const  Center(
                                      child:  Text(
                                        "Pictures",
                                        style: TextStyle(
                                            color: ConstColors.black,
                                            fontSize: 16,fontFamily: 'avenirMedium.ttf',
                                            fontWeight: FontWeight.w600),
                                      ),
                                    ),
                                  ),
                                  GestureDetector(
                                    onTap: () async {
                                      if (base64Strings.length <= 5) {
                                        File? selectedImage = await compressImage
                                            .pickImage();
                                        if (selectedImage != null) {
                                          File? compressedFile =
                                          await compressImage.compressImage(
                                              selectedImage.path);
                                          List<int> imgIntList =
                                          await compressedFile!.readAsBytes();

                                          setState(() {
                                            base64Strings.add(
                                                base64Encode(imgIntList));
                                          });

                                          for (var i = 0;
                                          i < base64Strings.length;
                                          i++) {
                                            // ... your existing conditions ...

                                            if (i == 0) {
                                              image1 = base64Strings[i];
                                            } else if (i == 1) {
                                              image2 = base64Strings[i];
                                            } else if (i == 2) {
                                              image3 = base64Strings[i];
                                            } else if (i == 3) {
                                              image4 = base64Strings[i];
                                            } else if (i == 4) {
                                              image5 = base64Strings[i];
                                            } else if (i == 5) {
                                              image6 = base64Strings[i];
                                            } else {
                                              debugPrint(
                                                  "Unexpected index: $i");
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
                                        return BootomNavigation();
                                      }));
                                  for (var brand in brandsNames) {
                                    brand.brandSelected = false;
                                    brand.freezerSelected = false;
                                  }
                                },

                                icon: const Icon(
                                  Icons.cancel_rounded,
                                  color: ConstColors.black,
                                ),
                                name: "Cancel",
                                colors: ConstColors.orange.shade400,
                              ),
                            ),
                            SizedBox(
                              height: 40,
                              width: 120,
                              child: Consumer<AvailabilityController>(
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
                                        String? userId = AppPreferences
                                            .getString(AppPreferences.userID);
                                        //   LatLng? currentLatLng =
                                        //       await rac.getCurrentLocation();
                                        //   debugPrint(
                                        //
                                        //       "lat: ${currentLatLng?.latitude} , lan: ${currentLatLng?.longitude}");

                                        if (
                                        locationLatitude != null) {
                                          final availabilitydata = {
                                            "region": region!.regionValue
                                                .toString(),
                                            "city": selectedCity!.cityId
                                                .toString(),
                                            "customer_id": selectedCustomer!
                                                .customerId.toString(),
                                            "sales_person_id": selectedCustomer!
                                                .salesPersonId.toString(),
                                            //"last_invoice_date": "2023-12-05",
                                            //"last_invoice_amount": 5555,
                                            "remarks": customerRemarksController
                                                .text,
                                            "whatsapp_no": whatsappController
                                                .text,
                                            "lat": //locationLatitude != null?
                                            locationLatitude.toString(),
                                            //: currentLatLng?.latitude.toString(),
                                            "lon": //locationLongitude != null?
                                            locationLongitude.toString(),
                                            "customer_type": customerTypes!
                                                .custTypeValue,
                                            "created_by": userId,
                                            // "updated_date": "",
                                            "acc_perm_close": aacPermClose
                                                ? 'Y'
                                                : 'N',
                                            "acc_chagne_bussines": aacChagneBussiness
                                                ? 'Y'
                                                : 'N',
                                            "acc_sale_low": aacSaleLow
                                                ? 'Y'
                                                : 'N',
                                            "acc_delay_payment": aacDelayPayment
                                                ? 'Y'
                                                : 'N',
                                            "acc_misusing_freezer": aacMisusingFreezer
                                                ? 'Y'
                                                : 'N',
                                            "acc_use_limited_stock": aacUseLimitedStock
                                                ? 'Y'
                                                : 'N',
                                            "acc_for_low_sale": aacForLowSale
                                                ? 'Y'
                                                : 'N',
                                            "acc_wanted_margin": aacWantedMargin
                                                ? 'Y'
                                                : 'N',
                                            "acc_return_abd_damaged": aacReturnAndDamaged
                                                ? 'Y'
                                                : 'N',
                                            "acc_want_freezer_rent": aacWantFreezerRent
                                                ? 'Y'
                                                : 'N',
                                            "acc_other": accOtherController
                                                .text,
                                            "ab_k_ns": abKNs ? "Y" : "N",
                                            "abf_k_ns": abfkNs ? "Y" : "N",
                                            "ab_sufi": absufi ? "Y" : "N",
                                            "abf_sufi": abfsufi ? "Y" : "N",
                                            "ab_menu": abmenu ? "Y" : "N",
                                            "abf_menu": abfmenu ? "Y" : "N",
                                            "ab_big_bird": abbigbird
                                                ? "Y"
                                                : "N",
                                            "abf_big_bird": abfbigbird
                                                ? "Y"
                                                : "N",
                                            "ab_dawn": abdawn ? "Y" : "N",
                                            "abf_dawn": abfdawn ? "Y" : "N",
                                            "ab_pk_meat": abpkmeat ? "Y" : "N",
                                            "abf_pk_meat": abfpkmeat
                                                ? "Y"
                                                : "N",
                                            "ab_monsawala": abmonsawala
                                                ? "Y"
                                                : "N",
                                            "abf_monsawala": abfmonsawala
                                                ? "Y"
                                                : "N",
                                            // "ab_k_ns": selectedBrands.isNotEmpty && selectedBrands[0]?.brandSelected == true ? "Y" : "N",
                                            // "abf_k_ns": selectedFreezer.isNotEmpty  && selectedFreezer[0]?.freezerSelected == true ? "Y" : "N",
                                            // "ab_sufi": selectedBrands.length > 1 && selectedBrands[1]?.brandSelected == true ? "Y" : "N",
                                            // "abf_sufi": selectedFreezer.length > 1 && selectedFreezer[1]?.freezerSelected== true ? "Y" : "N",
                                            // "ab_menu": selectedBrands.length > 2 && selectedBrands[2]?.brandSelected == true ? "Y" : "N",
                                            // "abf_menu": selectedFreezer.length > 2 && selectedFreezer[2]?.freezerSelected == true ? "Y" : "N",
                                            // "ab_big_bird": selectedBrands.length > 3 && selectedBrands[3]?.brandSelected == true ? "Y" : "N",
                                            // "abf_big_bird": selectedFreezer.length > 3 && selectedFreezer[3]?.freezerSelected == true ? "Y" : "N",
                                            // "ab_dawn": selectedBrands.length > 4 && selectedBrands[4]?.brandSelected == true ? "Y" : "N",
                                            // "abf_dawn": selectedFreezer.length > 4 && selectedFreezer[4]?.freezerSelected == true ? "Y" : "N",
                                            // "ab_pk_meat": selectedBrands.length > 5 && selectedBrands[5]?.brandSelected == true ? "Y" : "N",
                                            // "abf_pk_meat": selectedFreezer.length > 5 && selectedFreezer[5]?.freezerSelected == true ? "Y" : "N",
                                            // "ab_monsawala": selectedBrands.length > 6 && selectedBrands[6]?.brandSelected == true ? "Y" : "N",
                                            // "abf_monsawala": selectedFreezer.length > 6 && selectedFreezer[6]?.freezerSelected == true ? "Y" : "N",
                                            "auditor_remarks": auditorRemarksController
                                                .text,
                                            "audit_status": "PREPARED",
                                            "src": "f",
                                            "current_lat": locationLatitude
                                                .toString(),
                                            "current_lon": locationLongitude
                                                .toString(),
                                            //                                    "current_lat": '${currentLatLng?.latitude}',
                                            //                                   "current_lon": '${currentLatLng?.longitude}',
                                          };
                                          print(
                                              "Availability Data: $availabilitydata");
                                          if (closeId == null) {
                                            closeId =
                                            await rac.postAvailabilityData(
                                                availabilitydata, context);
                                          }
                                          print("closeID: $closeId");
                                          await Future.delayed(
                                              const Duration(seconds: 2)).then((
                                              value) {
                                            if (closeId != null) {
                                              final imagesAData = {
                                                "idd": closeId,
                                                "image_1": image1 ?? "",
                                                "image_2": image2 ?? "",
                                                "image_3": image3 ?? "",
                                                "image_4": image4 ?? "",
                                                "image_5": image5 ?? "",
                                                "image_6": image6 ?? ""
                                              };
                                              rac.postAvailabilityImagesData(
                                                  imagesAData, context);
                                            }
                                          });
                                        } else {
                                          Fluttertoast.showToast(
                                              msg: "Please access your location");
                                        }
                                        for (var brand in brandsNames) {
                                          brand.brandSelected = false;
                                          brand.freezerSelected = false;
                                        }
                                        setState(() {});
                                      },
                                      icon: const Icon(Icons.save,
                                          color: ConstColors.black),
                                      name: "Save",
                                      colors: ConstColors.orange.shade400,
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
            ),
          );

        }
      ),
    );
  }

}
