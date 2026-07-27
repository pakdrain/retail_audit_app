import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:intl/intl.dart';
import 'package:keep_screen_on/keep_screen_on.dart';
import 'package:provider/provider.dart';
import 'package:retail_audit_app/constants/constants.dart';
import 'package:retail_audit_app/controller/DbmsControllers.dart';
import 'package:retail_audit_app/models/survey_models.dart';
import 'package:retail_audit_app/ui/screens/editaddsyrey_screen.dart';
import 'package:retail_audit_app/ui/screens/surveyreports_detail_screen.dart';
import 'package:retail_audit_app/controller/Ar_customer_controller.dart';
import 'package:retail_audit_app/controller/survey_controller.dart';
import 'package:retail_audit_app/ui/widgets/paginated_listview_widget.dart';

import '../../models/dbmsdata.dart';
import '../widgets/regions.dart';
import '../widgets/reuseable_text_field.dart';
import 'Dbmsdetails.dart';
import 'EditDbmsreport.dart';
import 'FilterResultscreendbms.dart';
import 'filter_results_screen.dart';

class DbmsReport1 extends StatefulWidget {
  const DbmsReport1({super.key});

  @override
  State<DbmsReport1> createState() => _DbmsReport1State();
}

class _DbmsReport1State extends State<DbmsReport1>
    with SingleTickerProviderStateMixin {
  dbms_Data? selectSalesPerson;
  dbms_Data? selectedYear;
  dbms_Data? selectedDate;
  List<dbms_Data> filteredsurveryDataList = [];
  List<dbms_Data> surveryDataList = [];
  dbms_Data? selectSurveySalesPerson;
  dbms_Data? selectSurveyCustomer;
  dbms_Data? selectSurveyYear;
  Quater? quaters;
  final PagingController<int, dbms_Data> _pagingController =
  PagingController(firstPageKey: 0);

  @override
 void initState()  {
    super.initState();
    // surveryDataList = filteredsurveryDataList;
    Provider.of<ArCustomersController>(context, listen: false)
        .getCustomerData();
    WidgetsBinding.instance.addPostFrameCallback((_) async { // Mark the callback as async
      surveryDataList = await Provider.of<DbmsController>(context, listen: false).getDbmsFilteredData(); // Await the Future
    });


    KeepScreenOn.turnOn(withAllowLockWhileScreenOn: true);
    // Location.text=surveryDataList.first.lat.toString();
  }

  CustomerType? customerType;
  Regions? regions;
  final auditDateController = TextEditingController();
  final salesPersonController = TextEditingController();
  final selectSPersonController = TextEditingController();
  final selectSCustomerController = TextEditingController();
  @override
  void dispose() {
    auditDateController.dispose();
    salesPersonController.dispose();
    selectSPersonController.dispose();
    selectSCustomerController.dispose();
    super.dispose();
  }

  late DateTime date;
  Future<String> selectDate(String dateformat) async {
    DateTime? pickedDate = await showDatePicker(
        context: context,
        initialDate: DateTime.now(),
        firstDate: DateTime(2000),
        lastDate: DateTime(2030));
    if (pickedDate != null) {
      dateformat = DateFormat("yyyy-MM-dd").format(pickedDate);
      date = DateTime.parse(dateformat);
    }
    return dateformat;
  }
  String formatDateToDDMMYYYY(String inputDate) {
    try {
      DateTime parsedDate = DateTime.parse(inputDate); // Expects yyyy-MM-dd
      return DateFormat('dd-MM-yyyy').format(parsedDate);
    } catch (e) {
      print('Invalid date: $e');
      return '';
    }
  }

  int currentIndex = 0;
  @override
  Widget build(BuildContext context) {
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
        title: const Text(
          "DBMS Audit Report",
          style: TextStyle(
              color: Colors.white,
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
                //physics: const NeverScrollableScrollPhysics(),
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(left: 12, right: 12),
                      child: GestureDetector(
                        onTap: () {
                          setState(() {
                            filterSurveyData();
                          });
                        },
                        child:  Card(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(6.0),
                          ),
                          elevation: 6,
                          color: ConstColors.yellowColor,
                          child: Padding(
                            padding:
                            EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  "DBMS Audit Filter",
                                  style: TextStyle(
                                    color: ConstColors.black,
                                    fontFamily: 'avenirMedium.ttf',
                                  ),
                                ),
                                Icon(Icons.arrow_drop_down_circle_sharp,
                                    color: Colors.white)
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: SizedBox(
                          height: MediaQuery.of(context).size.height * 0.8,
                          child: PaginatedListView<dbms_Data>(
                            pagingController: _pagingController,
                            fetchData: (offset) => context.read<DbmsController>()
                                .getSurpriseDbmsData(offset: offset),
                            noMoreItemBuilder: (acv, as, i) {
                              return const SizedBox(height: 4);
                            },
                            itemBuilder: (context, surveyData, index) {
                              return GestureDetector(
                                onTap: () {
                                  print("checks asdnfd ${surveyData.retailId}");
                                  print("checks asdnfd ${surveyData.customerName}");
                                  Navigator.push(context,
                                      MaterialPageRoute(builder: (_) {
                                        return DBMSDetailScreen(
                                            surveyData: surveyData);
                                      }));
                                  print("checks asdnfd ${surveyData.customerType}");
                                },
                                child: Card(
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12.0),
                                  ),
                                  color: ConstColors.white,
                                  child: Padding(
                                    padding:
                                    const EdgeInsets.only(top: 5, bottom: 5),
                                    child: Column(
                                      children: [
                                        SizedBox(
                                          width: MediaQuery.of(context).size.width *
                                              0.9,
                                          child: Row(
                                            mainAxisAlignment:
                                            MainAxisAlignment.spaceAround,
                                            children: [
                                              SizedBox(
                                                width: MediaQuery.of(context)
                                                    .size
                                                    .width *
                                                    0.7,
                                                child: Text(
                                                  surveyData.customerName != null
                                                      ? surveyData.customerName
                                                      .toString()
                                                      : '0',
                                                  maxLines: 3,
                                                  textAlign: TextAlign.start,
                                                  style: const TextStyle(
                                                      fontSize: 14,
                                                      fontFamily:
                                                      'avenirMedium.ttf',
                                                      fontWeight: FontWeight.w600,
                                                      color: Colors.black),
                                                ),
                                              ),
                                              SizedBox(
                                                width: MediaQuery.of(context)
                                                    .size
                                                    .width *
                                                    0.1,
                                                child: IconButton(
                                                  // padding: const EdgeInsets.all(4),
                                                  onPressed: () {
                                                    Navigator.push(context,
                                                        MaterialPageRoute(
                                                            builder: (_) {
                                                              return EditDBMSReport(
                                                                surveyData: surveyData,
                                                              );
                                                            }));

                                                    // Your onPressed logic here
                                                  },
                                                  icon: Image.asset(
                                                    "assets/images/edit.png",
                                                    // color: Colors.white,
                                                    width: 20,
                                                    // Set the desired width
                                                    height:
                                                    20, // Set the desired height
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        myText(
                                          "SalePersons:",
                                          surveyData.salesPersonName != null
                                              ? surveyData.salesPersonName
                                              .toString()
                                              : '0',
                                        ),
                                        myText(
                                          "CustomerType:",
                                          surveyData.customerType != null
                                              ? surveyData.customerType.toString()
                                              : '0',
                                        ),
                                        myText(
                                          "Audit Date:",
                                          surveyData.createdDate != null
                                              ? DateFormat('dd-MMM-yyyy').format(
                                              DateTime.parse(
                                                  surveyData.createdDate!))
                                              : '0',
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              );
                            },
                          )),
                    ),
                  ],
                ),
              ),
            );
          }),
    );
  }

  Widget myText(String title, String description) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                fontFamily: 'avenirMedium.ttf',
                color: Colors.black),
          ),
          SizedBox(
            width: MediaQuery.of(context).size.width * 0.5,
            child: Text(
              description,
              maxLines: 3,
              textAlign: TextAlign.end,
              style: const TextStyle(
                  fontSize: 14,
                  fontFamily: 'avenirMedium.ttf',
                  fontWeight: FontWeight.w600,
                  color: Colors.grey),
            ),
          ),
        ],
      ),
    );
  }
  // Future filterSurveyData() {
  //   return showDialog(
  //     context: context,
  //     builder: (_) => AlertDialog(
  //       backgroundColor: ConstColors.greenColor,
  //       title: Align(
  //         alignment: Alignment.topLeft,
  //         child: IconButton(
  //           onPressed: () {
  //             Navigator.pop(context);
  //           },
  //           icon: const Icon(Icons.cancel),
  //         ),
  //       ),
  //       shape: const RoundedRectangleBorder(
  //           borderRadius: BorderRadius.all(Radius.circular(10.0))),
  //       content: Builder(
  //         builder: (context) {
  //           var height = MediaQuery.of(context).size.height;
  //           var width = MediaQuery.of(context).size.width;
  //           return SizedBox(
  //             height: height * 0.55,
  //             width: width * 0.5,
  //             child: Column(
  //               crossAxisAlignment: CrossAxisAlignment.start,
  //               children: [
  //                 Consumer<DbmsController>(
  //                   builder: (context, auditYear, child) {
  //                     if (auditYear.isLoading) {
  //                       return const Center(
  //                           child: SizedBox(
  //                               height: 20, // Set the desired height
  //                               width: 20,
  //                               child: CircularProgressIndicator()));
  //                     } else {
  //                       List<dbms_Data> uniqueValues = [];
  //                       return Container(
  //                         height: 50,
  //                         width: MediaQuery.of(context).size.width * 1,
  //                         decoration: BoxDecoration(
  //                           color: Colors.white,
  //                           borderRadius: BorderRadius.circular(12),
  //                         ),
  //                         child: ClipRRect(
  //                           borderRadius: BorderRadius.circular(12),
  //                           child: DropdownButtonFormField<dbms_Data>(
  //                             focusColor: Colors.white,
  //                             elevation: 0,
  //                             iconSize: 25,
  //                             style: const TextStyle(
  //                               fontSize: 14,
  //                               fontFamily: 'avenirMedium.ttf',
  //                               color: ConstColors.black,
  //                               fontWeight: FontWeight.w600,
  //                             ),
  //                             value: selectSurveyYear,
  //                             decoration: const InputDecoration(
  //                               contentPadding: EdgeInsets.symmetric(
  //                                 vertical: 8,
  //                                 horizontal: 16,
  //                               ),
  //                               label: Text(
  //                                 "Audit Year",
  //                                 style: TextStyle(
  //                                   fontFamily: 'avenirMedium.ttf',
  //                                 ),
  //                               ),
  //                               filled: true,
  //                               fillColor: Colors.white,
  //                               border: InputBorder.none,
  //                               focusedBorder: InputBorder.none,
  //                               enabledBorder: InputBorder.none,
  //                               errorBorder: InputBorder.none,
  //                               disabledBorder: InputBorder.none,
  //                               floatingLabelStyle: TextStyle(
  //                                 color: ConstColors.black,
  //                                 fontSize: 16,
  //                               ),
  //                             ),
  //                             onChanged: (selectauditYear) {
  //                               selectSurveyYear = selectauditYear!;
  //                             },
  //                             items: auditYear.surveryDataList
  //                                 .where((valueItem) => !uniqueValues.any(
  //                                     (uniqueItem) =>
  //                                 uniqueItem.auditYear ==
  //                                     valueItem.auditYear))
  //                                 .map((valueItem) {
  //                               uniqueValues.add(
  //                                   valueItem); // Add the item to the uniqueValues list
  //                               return DropdownMenuItem(
  //                                 value: valueItem,
  //                                 child: Text(
  //                                     valueItem.auditYear.toString() ?? ''),
  //                               );
  //                             }).toList(),
  //                           ),
  //                         ),
  //                       );
  //                     }
  //                   },
  //                 ),
  //                 const SizedBox(height: 10),
  //                 SizedBox(
  //                   height: 50,
  //                   width: MediaQuery.of(context).size.width * 1,
  //                   child: ClipRRect(
  //                     borderRadius: BorderRadius.circular(12),
  //                     child: DropdownButtonHideUnderline(
  //                       child: DropdownButtonFormField<Quater>(
  //                         focusColor: Colors.white,
  //                         iconSize: 30,
  //                         elevation: 0,
  //                         style: const TextStyle(
  //                             fontSize: 16,
  //                             color: ConstColors.black,
  //                             fontWeight: FontWeight.w600),
  //                         value: quaters,
  //                         decoration: const InputDecoration(
  //                           contentPadding: EdgeInsets.symmetric(
  //                               vertical: 8, horizontal: 16),
  //                           label: Text(
  //                             "Quater",
  //                             style: TextStyle(fontFamily: 'avenirMedium.ttf'),
  //                           ),
  //                           filled: true,
  //                           fillColor: Colors.white,
  //                           border: InputBorder.none,
  //                           enabledBorder: InputBorder.none,
  //                           errorBorder: InputBorder.none,
  //                           disabledBorder: InputBorder.none,
  //                           floatingLabelStyle: TextStyle(
  //                               color: ConstColors.black, fontSize: 18),
  //                         ),
  //                         onTap: () {
  //                           // selectedCity = null;
  //                           // selectedCustomer = null;
  //                         },
  //                         onChanged: (newvalue) {
  //                           setState(() {
  //                             quaters = newvalue!;
  //                           });
  //                         },
  //                         items: quaterList.map((valueItem) {
  //                           return DropdownMenuItem(
  //                             value: valueItem,
  //                             child: Text(valueItem.quaterType!),
  //                           );
  //                         }).toList(),
  //                       ),
  //                     ),
  //                   ),
  //                 ),
  //                 const SizedBox(height: 10),
  //                 Container(
  //                     height: 50,
  //                     width: MediaQuery.of(context).size.width * 1,
  //                     decoration: const BoxDecoration(),
  //                     child: ClipRRect(
  //                       borderRadius: BorderRadius.circular(12),
  //                       child: DropdownButtonHideUnderline(
  //                         child: DropdownButtonFormField<Regions>(
  //                           focusColor: Colors.white,
  //                           iconSize: 25,
  //                           elevation: 0,
  //                           style: const TextStyle(
  //                               fontSize: 16,
  //                               fontFamily: 'avenirMedium.ttf',
  //                               color: ConstColors.black,
  //                               fontWeight: FontWeight.w600),
  //                           value: regions,
  //                           decoration: const InputDecoration(
  //                             contentPadding: EdgeInsets.symmetric(
  //                                 vertical: 8, horizontal: 16),
  //                             label: Text(
  //                               "Select Region",
  //                               style: TextStyle(
  //                                 fontFamily: 'avenirMedium.ttf',
  //                               ),
  //                             ),
  //                             filled: true,
  //                             fillColor: Colors.white,
  //                             border: InputBorder.none,
  //                             enabledBorder: InputBorder.none,
  //                             errorBorder: InputBorder.none,
  //                             disabledBorder: InputBorder.none,
  //                             floatingLabelStyle: TextStyle(
  //                                 color: ConstColors.black,
  //                                 fontFamily: 'avenirMedium.ttf',
  //                                 fontSize: 16),
  //                           ),
  //                           onTap: () {
  //                             //selectSurveyYear= null;
  //                             selectSurveySalesPerson = null;
  //                           },
  //                           onChanged: (val) {
  //                             regions = val!;
  //                             final queryParams = {
  //                               if (regions?.regionValue != null)
  //                                 'regions': regions?.regionValue
  //                             };
  //                             // Provider.of<
  //                             //     RetailAuditController>(
  //                             //   context,
  //                             //   listen: false,
  //                             // ).getSurveyFilteredData(
  //                             //     queryParams: queryParams);
  //                             setState(() {});
  //                           },
  //                           items: regionList.map((value) {
  //                             return DropdownMenuItem(
  //                               value: value,
  //                               child: Padding(
  //                                 padding: const EdgeInsets.only(left: 8),
  //                                 child: Text(value.regionName!),
  //                               ),
  //                             );
  //                           }).toList(),
  //                         ),
  //                       ),
  //                     )),
  //                 const SizedBox(height: 10),
  //                 Container(
  //                     height: 50,
  //                     width: MediaQuery.of(context).size.width * 1,
  //                     decoration: const BoxDecoration(),
  //                     child: ClipRRect(
  //                       borderRadius: BorderRadius.circular(12),
  //                       child: DropdownButtonHideUnderline(
  //                         child: DropdownButtonFormField<CustomerType>(
  //                           focusColor: Colors.white,
  //                           iconSize: 25,
  //                           elevation: 0,
  //                           style: const TextStyle(
  //                               fontSize: 16,
  //                               fontFamily: 'avenirMedium.ttf',
  //                               color: ConstColors.black,
  //                               fontWeight: FontWeight.w600),
  //                           value: customerType,
  //                           decoration: const InputDecoration(
  //                             contentPadding: EdgeInsets.symmetric(
  //                                 vertical: 8, horizontal: 16),
  //                             label: Text(
  //                               "Customer Type",
  //                               style: TextStyle(
  //                                 fontFamily: 'avenirMedium.ttf',
  //                               ),
  //                             ),
  //                             filled: true,
  //                             fillColor: Colors.white,
  //                             border: InputBorder.none,
  //                             enabledBorder: InputBorder.none,
  //                             errorBorder: InputBorder.none,
  //                             disabledBorder: InputBorder.none,
  //                             floatingLabelStyle: TextStyle(
  //                                 color: ConstColors.black,
  //                                 fontFamily: 'avenirMedium.ttf',
  //                                 fontSize: 16),
  //                           ),
  //                           onTap: () {},
  //                           onChanged: (val) {
  //                             customerType = val!;
  //                             // final queryParams = {
  //                             //   if(customerType?.customerType != null)
  //                             //     'customer_type': customerType!.customerType,
  //                             // };
  //                             // Provider.of<
  //                             //     RetailAuditController>(
  //                             //   context,
  //                             //   listen: false,
  //                             // ).getSurveyFilteredData(
  //                             //     queryParams: queryParams);
  //                             // setState(() {});
  //                           },
  //                           items: customerTypeList.map((value) {
  //                             return DropdownMenuItem(
  //                               value: value,
  //                               child: Padding(
  //                                 padding: const EdgeInsets.only(left: 8),
  //                                 child: Text(
  //                                   value.customerType!,
  //                                   style: const TextStyle(
  //                                     fontFamily: 'avenirMedium.ttf',
  //                                   ),
  //                                 ),
  //                               ),
  //                             );
  //                           }).toList(),
  //                         ),
  //                       ),
  //                     )),
  //                 const SizedBox(height: 10),
  //                 Container(
  //                   height: 50,
  //                   width: MediaQuery.of(context).size.width * 1,
  //                   decoration: BoxDecoration(
  //                     color: Colors.white,
  //                     borderRadius: BorderRadius.circular(12),
  //                   ),
  //                   child: StatefulBuilder(builder: (context, builderState) {
  //                     return Consumer<DbmsController>(
  //                       builder: (context, selesPerson, child) {
  //                         if (selesPerson.isLoading) {
  //                           return const Center(
  //                             child: SizedBox(
  //                               height: 20, // Set the desired height
  //                               width: 20, // Set the desired width
  //                               child: CircularProgressIndicator(),
  //                             ),
  //                           );
  //                         } else {
  //                           Set<String> uniqueValues = <String>{};
  //                           return DropdownButtonHideUnderline(
  //                             child: DropdownButton2<dbms_Data>(
  //                               iconStyleData:
  //                               const IconStyleData(iconSize: 30),
  //                               isExpanded: true,
  //                               value: selectSurveySalesPerson,
  //                               hint: const Text(
  //                                 'Sales Person',
  //                                 style: TextStyle(
  //                                   fontFamily: 'avenirMedium.ttf',
  //                                 ),
  //                               ),
  //                               onChanged: (selectedPerson) {
  //                                 selectSurveySalesPerson = selectedPerson!;
  //                                 builderState(() {});
  //                                 setState(() {});
  //                               },
  //                               items: selesPerson.surveryDataList
  //                                   .where((salesPersons) {
  //                                 String combinedValue =
  //                                     '${salesPersons.salePersons ?? ''} - ${salesPersons.salesPersonName ?? ''}';
  //                                 return uniqueValues.add(combinedValue);
  //                               })
  //                                   .map((salesPersons) =>
  //                                   DropdownMenuItem<dbms_Data>(
  //                                     value: salesPersons,
  //                                     child: Text(
  //                                         '${salesPersons.salePersons ?? ''} - ${salesPersons.salesPersonName ?? ''} '),
  //                                   ))
  //                                   .toList(),
  //                               dropdownStyleData: const DropdownStyleData(
  //                                 maxHeight: 350,
  //                               ),
  //                               dropdownSearchData: DropdownSearchData(
  //                                 searchController: selectSPersonController,
  //                                 searchInnerWidgetHeight: 50,
  //                                 searchInnerWidget: Container(
  //                                   height: 60,
  //                                   padding: const EdgeInsets.only(
  //                                     top: 4,
  //                                     bottom: 4,
  //                                     right: 4,
  //                                     left: 4,
  //                                   ),
  //                                   child: TextFormField(
  //                                     expands: true,
  //                                     maxLines: null,
  //                                     controller: selectSPersonController,
  //                                     decoration: InputDecoration(
  //                                       prefixIcon: const Icon(Icons.search),
  //                                       isDense: true,
  //                                       hintStyle:
  //                                       const TextStyle(fontSize: 12),
  //                                       border: OutlineInputBorder(
  //                                         borderRadius:
  //                                         BorderRadius.circular(1),
  //                                       ),
  //                                     ),
  //                                   ),
  //                                 ),
  //                                 searchMatchFn: (item, searchValues) {
  //                                   final concatenatedValues =
  //                                       '${item.value!.salePersons} ${item.value!.salesPersonName}';
  //                                   return concatenatedValues
  //                                       .toLowerCase()
  //                                       .contains(searchValues.toLowerCase());
  //                                 },
  //                               ),
  //                               onMenuStateChange: (isOpen) {
  //                                 if (!isOpen) {
  //                                   uniqueValues.clear();
  //                                 }
  //                               },
  //                             ),
  //                           );
  //                         }
  //                       },
  //                     );
  //                   }),
  //                 ),
  //                 const SizedBox(height: 10),
  //                 SizedBox(
  //                   height: 50,
  //                   width: MediaQuery.of(context).size.width * 1,
  //                   child: ReusableTextField(
  //                     readonly: true,
  //                     label: "Audit Date",
  //                     radiusValue: 4,
  //                     controllerField: auditDateController,
  //                     sufixicon: IconButton(
  //                       onPressed: () async {
  //                         auditDateController.text =
  //                         await selectDate(auditDateController.text);
  //                       },
  //                       icon: const Icon(Icons.date_range),
  //                     ),
  //                   ),
  //                 ),
  //                 const SizedBox(height: 20),
  //                 Container(
  //                   height: 40,
  //                   width: MediaQuery.of(context).size.width * 1,
  //                   decoration: BoxDecoration(
  //                       borderRadius: BorderRadius.circular(5),
  //                       color: ConstColors.darkblue),
  //                   child: TextButton(
  //                     onPressed: () async {
  //                       final queryParams = {
  //                         if (regions?.regionValue != null)
  //                           'region': regions!.regionValue.toString(),
  //                         if (selectSurveySalesPerson?.salePersons != null)
  //                           'sales_persons':
  //                           selectSurveySalesPerson!.salePersons.toString(),
  //                         if (selectSurveyYear?.auditYear != null)
  //                           'audit_year':
  //                           selectSurveyYear!.auditYear.toString(),
  //                         if (customerType?.customerType != null)
  //                           'customer_type': customerType!.customerType,
  //                         's_date': auditDateController.text,
  //                         if (quaters?.quaterValue != null)
  //                           'audit_period': quaters!.quaterValue,
  //                       } as Map<String,
  //                           dynamic>; // Explicit cast to ensure correct type
  //
  //                       final surveryList = await Provider.of<
  //                           RetailAuditController>(context, listen: false)
  //                           .getSurveyFilteredData(queryParams: queryParams);
  //
  //                       print("queryParams : $queryParams");
  //                       try {
  //                         final surveryList = await Provider.of<
  //                             RetailAuditController>(context, listen: false)
  //                             .getSurveyFilteredData(queryParams: queryParams);
  //
  //                         print(
  //                             'Survey Data List: $surveryList'); // Ensure this is properly awaited
  //
  //                         // Reset the selected values
  //                         selectSurveySalesPerson = null;
  //                         selectSurveyYear = null;
  //                         regions = null;
  //                         customerType = null;
  //                         quaters = null;
  //
  //                         Navigator.push(context,
  //                             MaterialPageRoute(builder: (context) {
  //                               return FilteredResultScreen(
  //                                   surveryDataList: surveryList);
  //                             }));
  //                       } catch (e) {
  //                         print('Exception: $e');
  //                         showDialog(
  //                           context: context,
  //                           builder: (BuildContext context) {
  //                             return AlertDialog(
  //                               title: const Text("Error"),
  //                               content: Text("An error occurred: $e"),
  //                               actions: [
  //                                 TextButton(
  //                                   onPressed: () {
  //                                     Navigator.of(context).pop();
  //                                   },
  //                                   child: const Text("OK"),
  //                                 ),
  //                               ],
  //                             );
  //                           },
  //                         );
  //                       }
  //                     },
  //                     child: const Text(
  //                       "Apply",
  //                       style: TextStyle(
  //                           fontSize: 15,
  //                           fontFamily: 'avenirMedium.ttf',
  //                           color: ConstColors.white),
  //                     ),
  //                   ),
  //                 ),
  //               ],
  //             ),
  //           );
  //         },
  //       ),
  //     ),
  //   );
  // }
  // Future filterSurveyData() {
  //   return showDialog(
  //     context: context,
  //     builder: (_) => AlertDialog(
  //       backgroundColor: ConstColors.greenColor,
  //       title: Align(
  //         alignment: Alignment.topLeft,
  //         child: IconButton(
  //           onPressed: () {
  //             Navigator.pop(context);
  //           },
  //           icon: const Icon(Icons.cancel),
  //         ),
  //       ),
  //       shape: const RoundedRectangleBorder(
  //           borderRadius: BorderRadius.all(Radius.circular(10.0))),
  //       content: Builder(
  //         builder: (context) {
  //           var height = MediaQuery.of(context).size.height;
  //           var width = MediaQuery.of(context).size.width;
  //           return SizedBox(
  //             height: height * 0.55,
  //             width: width * 0.5,
  //             child: Column(
  //               crossAxisAlignment: CrossAxisAlignment.start,
  //               children: [
  //                 Consumer<DbmsController>(
  //                   builder: (context, auditYear, child) {
  //                     if (auditYear.isLoading) {
  //                       return const Center(
  //                           child: SizedBox(
  //                               height: 20, // Set the desired height
  //                               width: 20,
  //                               child: CircularProgressIndicator()));
  //                     } else {
  //                       List<dbms_Data> uniqueValues = [];
  //                       return Container(
  //                         height: 50,
  //                         width: MediaQuery.of(context).size.width * 1,
  //                         decoration: BoxDecoration(
  //                           color: Colors.white,
  //                           borderRadius: BorderRadius.circular(12),
  //                         ),
  //                         child: ClipRRect(
  //                           borderRadius: BorderRadius.circular(12),
  //                           child: DropdownButtonFormField<dbms_Data>(
  //                             focusColor: Colors.white,
  //                             elevation: 0,
  //                             iconSize: 25,
  //                             style: const TextStyle(
  //                               fontSize: 14,
  //                               fontFamily: 'avenirMedium.ttf',
  //                               color: ConstColors.black,
  //                               fontWeight: FontWeight.w600,
  //                             ),
  //                             value: selectSurveyYear,
  //                             decoration: const InputDecoration(
  //                               contentPadding: EdgeInsets.symmetric(
  //                                 vertical: 8,
  //                                 horizontal: 16,
  //                               ),
  //                               label: Text(
  //                                 "Audit Year",
  //                                 style: TextStyle(
  //                                   fontFamily: 'avenirMedium.ttf',
  //                                 ),
  //                               ),
  //                               filled: true,
  //                               fillColor: Colors.white,
  //                               border: InputBorder.none,
  //                               focusedBorder: InputBorder.none,
  //                               enabledBorder: InputBorder.none,
  //                               errorBorder: InputBorder.none,
  //                               disabledBorder: InputBorder.none,
  //                               floatingLabelStyle: TextStyle(
  //                                 color: ConstColors.black,
  //                                 fontSize: 16,
  //                               ),
  //                             ),
  //                             onChanged: (selectauditYear) {
  //                               selectSurveyYear = selectauditYear!;
  //                             },
  //                             items: auditYear.surveryDataList
  //                                 .where((valueItem) => !uniqueValues.any(
  //                                     (uniqueItem) =>
  //                                 uniqueItem.auditYear ==
  //                                     valueItem.auditYear))
  //                                 .map((valueItem) {
  //                               uniqueValues.add(
  //                                   valueItem); // Add the item to the uniqueValues list
  //                               return DropdownMenuItem(
  //                                 value: valueItem,
  //                                 child: Text(
  //                                     valueItem.auditYear.toString() ?? ''),
  //                               );
  //                             }).toList(),
  //                           ),
  //                         ),
  //                       );
  //                     }
  //                   },
  //                 ),
  //                 const SizedBox(height: 10),
  //                 SizedBox(
  //                   height: 50,
  //                   width: MediaQuery.of(context).size.width * 1,
  //                   child: ClipRRect(
  //                     borderRadius: BorderRadius.circular(12),
  //                     child: DropdownButtonHideUnderline(
  //                       child: DropdownButtonFormField<Quater>(
  //                         focusColor: Colors.white,
  //                         iconSize: 30,
  //                         elevation: 0,
  //                         style: const TextStyle(
  //                             fontSize: 16,
  //                             color: ConstColors.black,
  //                             fontWeight: FontWeight.w600),
  //                         value: quaters,
  //                         decoration: const InputDecoration(
  //                           contentPadding: EdgeInsets.symmetric(
  //                               vertical: 8, horizontal: 16),
  //                           label: Text(
  //                             "Quater",
  //                             style: TextStyle(fontFamily: 'avenirMedium.ttf'),
  //                           ),
  //                           filled: true,
  //                           fillColor: Colors.white,
  //                           border: InputBorder.none,
  //                           enabledBorder: InputBorder.none,
  //                           errorBorder: InputBorder.none,
  //                           disabledBorder: InputBorder.none,
  //                           floatingLabelStyle: TextStyle(
  //                               color: ConstColors.black, fontSize: 18),
  //                         ),
  //                         onTap: () {
  //                           // selectedCity = null;
  //                           // selectedCustomer = null;
  //                         },
  //                         onChanged: (newvalue) {
  //                           setState(() {
  //                             quaters = newvalue!;
  //                           });
  //                         },
  //                         items: quaterList.map((valueItem) {
  //                           return DropdownMenuItem(
  //                             value: valueItem,
  //                             child: Text(valueItem.quaterType!),
  //                           );
  //                         }).toList(),
  //                       ),
  //                     ),
  //                   ),
  //                 ),
  //                 const SizedBox(height: 10),
  //                 Container(
  //                     height: 50,
  //                     width: MediaQuery.of(context).size.width * 1,
  //                     decoration: const BoxDecoration(),
  //                     child: ClipRRect(
  //                       borderRadius: BorderRadius.circular(12),
  //                       child: DropdownButtonHideUnderline(
  //                         child: DropdownButtonFormField<Regions>(
  //                           focusColor: Colors.white,
  //                           iconSize: 25,
  //                           elevation: 0,
  //                           style: const TextStyle(
  //                               fontSize: 16,
  //                               fontFamily: 'avenirMedium.ttf',
  //                               color: ConstColors.black,
  //                               fontWeight: FontWeight.w600),
  //                           value: regions,
  //                           decoration: const InputDecoration(
  //                             contentPadding: EdgeInsets.symmetric(
  //                                 vertical: 8, horizontal: 16),
  //                             label: Text(
  //                               "Select Region",
  //                               style: TextStyle(
  //                                 fontFamily: 'avenirMedium.ttf',
  //                               ),
  //                             ),
  //                             filled: true,
  //                             fillColor: Colors.white,
  //                             border: InputBorder.none,
  //                             enabledBorder: InputBorder.none,
  //                             errorBorder: InputBorder.none,
  //                             disabledBorder: InputBorder.none,
  //                             floatingLabelStyle: TextStyle(
  //                                 color: ConstColors.black,
  //                                 fontFamily: 'avenirMedium.ttf',
  //                                 fontSize: 16),
  //                           ),
  //                           onTap: () {
  //                             //selectSurveyYear= null;
  //                             selectSurveySalesPerson = null;
  //                           },
  //                           onChanged: (val) {
  //                             regions = val!;
  //                             final queryParams = {
  //                               if (regions?.regionValue != null)
  //                                 'regions': regions?.regionValue
  //                             };
  //                             // Provider.of<
  //                             //     RetailAuditController>(
  //                             //   context,
  //                             //   listen: false,
  //                             // ).getSurveyFilteredData(
  //                             //     queryParams: queryParams);
  //                             setState(() {});
  //                           },
  //                           items: regionList.map((value) {
  //                             return DropdownMenuItem(
  //                               value: value,
  //                               child: Padding(
  //                                 padding: const EdgeInsets.only(left: 8),
  //                                 child: Text(value.regionName!),
  //                               ),
  //                             );
  //                           }).toList(),
  //                         ),
  //                       ),
  //                     )),
  //                 const SizedBox(height: 10),
  //                 Container(
  //                     height: 50,
  //                     width: MediaQuery.of(context).size.width * 1,
  //                     decoration: const BoxDecoration(),
  //                     child: ClipRRect(
  //                       borderRadius: BorderRadius.circular(12),
  //                       child: DropdownButtonHideUnderline(
  //                         child: DropdownButtonFormField<CustomerType>(
  //                           focusColor: Colors.white,
  //                           iconSize: 25,
  //                           elevation: 0,
  //                           style: const TextStyle(
  //                               fontSize: 16,
  //                               fontFamily: 'avenirMedium.ttf',
  //                               color: ConstColors.black,
  //                               fontWeight: FontWeight.w600),
  //                           value: customerType,
  //                           decoration: const InputDecoration(
  //                             contentPadding: EdgeInsets.symmetric(
  //                                 vertical: 8, horizontal: 16),
  //                             label: Text(
  //                               "Customer Type",
  //                               style: TextStyle(
  //                                 fontFamily: 'avenirMedium.ttf',
  //                               ),
  //                             ),
  //                             filled: true,
  //                             fillColor: Colors.white,
  //                             border: InputBorder.none,
  //                             enabledBorder: InputBorder.none,
  //                             errorBorder: InputBorder.none,
  //                             disabledBorder: InputBorder.none,
  //                             floatingLabelStyle: TextStyle(
  //                                 color: ConstColors.black,
  //                                 fontFamily: 'avenirMedium.ttf',
  //                                 fontSize: 16),
  //                           ),
  //                           onTap: () {},
  //                           onChanged: (val) {
  //                             customerType = val!;
  //                             // final queryParams = {
  //                             //   if(customerType?.customerType != null)
  //                             //     'customer_type': customerType!.customerType,
  //                             // };
  //                             // Provider.of<
  //                             //     RetailAuditController>(
  //                             //   context,
  //                             //   listen: false,
  //                             // ).getSurveyFilteredData(
  //                             //     queryParams: queryParams);
  //                             // setState(() {});
  //                           },
  //                           items: customerTypeList.map((value) {
  //                             return DropdownMenuItem(
  //                               value: value,
  //                               child: Padding(
  //                                 padding: const EdgeInsets.only(left: 8),
  //                                 child: Text(
  //                                   value.customerType!,
  //                                   style: const TextStyle(
  //                                     fontFamily: 'avenirMedium.ttf',
  //                                   ),
  //                                 ),
  //                               ),
  //                             );
  //                           }).toList(),
  //                         ),
  //                       ),
  //                     )),
  //                 const SizedBox(height: 10),
  //                 Container(
  //                   height: 50,
  //                   width: MediaQuery.of(context).size.width * 1,
  //                   decoration: BoxDecoration(
  //                     color: Colors.white,
  //                     borderRadius: BorderRadius.circular(12),
  //                   ),
  //                   child: StatefulBuilder(builder: (context, builderState) {
  //                     return Consumer<DbmsController>(
  //                       builder: (context, selesPerson, child) {
  //                         if (selesPerson.isLoading) {
  //                           return const Center(
  //                             child: SizedBox(
  //                               height: 20, // Set the desired height
  //                               width: 20, // Set the desired width
  //                               child: CircularProgressIndicator(),
  //                             ),
  //                           );
  //                         } else {
  //                           Set<String> uniqueValues = <String>{};
  //                           return DropdownButtonHideUnderline(
  //                             child: DropdownButton2<dbms_Data>(
  //                               iconStyleData:
  //                               const IconStyleData(iconSize: 30),
  //                               isExpanded: true,
  //                               value: selectSurveySalesPerson,
  //                               hint: const Text(
  //                                 'Sales Person',
  //                                 style: TextStyle(
  //                                   fontFamily: 'avenirMedium.ttf',
  //                                 ),
  //                               ),
  //                               onChanged: (selectedPerson) {
  //                                 selectSurveySalesPerson = selectedPerson!;
  //                                 builderState(() {});
  //                                 setState(() {});
  //                               },
  //                               items: selesPerson.surveryDataList
  //                                   .where((salesPersons) {
  //                                 String combinedValue =
  //                                     '${salesPersons.salePersons ?? ''} - ${salesPersons.salesPersonName ?? ''}';
  //                                 return uniqueValues.add(combinedValue);
  //                               })
  //                                   .map((salesPersons) =>
  //                                   DropdownMenuItem<dbms_Data>(
  //                                     value: salesPersons,
  //                                     child: Text(
  //                                         '${salesPersons.salePersons ?? ''} - ${salesPersons.salesPersonName ?? ''} '),
  //                                   ))
  //                                   .toList(),
  //                               dropdownStyleData: const DropdownStyleData(
  //                                 maxHeight: 350,
  //                               ),
  //                               dropdownSearchData: DropdownSearchData(
  //                                 searchController: selectSPersonController,
  //                                 searchInnerWidgetHeight: 50,
  //                                 searchInnerWidget: Container(
  //                                   height: 60,
  //                                   padding: const EdgeInsets.only(
  //                                     top: 4,
  //                                     bottom: 4,
  //                                     right: 4,
  //                                     left: 4,
  //                                   ),
  //                                   child: TextFormField(
  //                                     expands: true,
  //                                     maxLines: null,
  //                                     controller: selectSPersonController,
  //                                     decoration: InputDecoration(
  //                                       prefixIcon: const Icon(Icons.search),
  //                                       isDense: true,
  //                                       hintStyle:
  //                                       const TextStyle(fontSize: 12),
  //                                       border: OutlineInputBorder(
  //                                         borderRadius:
  //                                         BorderRadius.circular(1),
  //                                       ),
  //                                     ),
  //                                   ),
  //                                 ),
  //                                 searchMatchFn: (item, searchValues) {
  //                                   final concatenatedValues =
  //                                       '${item.value!.salePersons} ${item.value!.salesPersonName}';
  //                                   return concatenatedValues
  //                                       .toLowerCase()
  //                                       .contains(searchValues.toLowerCase());
  //                                 },
  //                               ),
  //                               onMenuStateChange: (isOpen) {
  //                                 if (!isOpen) {
  //                                   uniqueValues.clear();
  //                                 }
  //                               },
  //                             ),
  //                           );
  //                         }
  //                       },
  //                     );
  //                   }),
  //                 ),
  //                 const SizedBox(height: 10),
  //                 SizedBox(
  //                   height: 50,
  //                   width: MediaQuery.of(context).size.width * 1,
  //                   child: ReusableTextField(
  //                     readonly: true,
  //                     label: "Audit Date",
  //                     radiusValue: 4,
  //                     controllerField: auditDateController,
  //                     sufixicon: IconButton(
  //                       onPressed: () async {
  //                         auditDateController.text =
  //                         await selectDate(auditDateController.text);
  //                       },
  //                       icon: const Icon(Icons.date_range),
  //                     ),
  //                   ),
  //                 ),
  //                 const SizedBox(height: 20),
  //                 Container(
  //                   height: 40,
  //                   width: MediaQuery.of(context).size.width * 1,
  //                   decoration: BoxDecoration(
  //                       borderRadius: BorderRadius.circular(5),
  //                       color: ConstColors.darkblue),
  //                   child: TextButton(
  //                     onPressed: () async {
  //
  //                       final queryParams = {
  //                         if (regions?.regionValue != null)
  //                           'region': regions!.regionValue.toString(),
  //                         if (selectSurveySalesPerson?.salePersons != null)
  //                           'sales_persons':
  //                           selectSurveySalesPerson!.salePersons.toString(),
  //                         if (selectSurveyYear?.auditYear != null)
  //                           'audit_year':
  //                           selectSurveyYear!.auditYear.toString(),
  //                         //
  //                         if (customerType?.customerType != null)
  //                           'customer_type': customerType!.customerType,
  //                         's_date': formatDateToDDMMYYYY(auditDateController.text),
  //                         // if (quaters?.quaterValue != null)
  //                         //   'audit_period': quaters!.quaterValue,
  //                       } as Map<String,
  //                           dynamic>; // Explicit cast to ensure correct type
  //                       final surveryprogress = await Provider.of<DbmsController>(context, listen: false).getDbmsFilteredData(queryParams: queryParams);
  //                       print("queryParams : $queryParams");
  //                       try {
  //
  //
  //                         print(
  //                             'Survey Data List: $surveryprogress'); // Ensure this is properly awaited
  //
  //                         // // Reset the selected values
  //                         // selectSurveySalesPerson = null;
  //                         // selectSurveyYear = null;
  //                         // regions = null;
  //                         // customerType = null;
  //                         // quaters = null;
  //
  //                         Navigator.push(context,
  //                             MaterialPageRoute(builder: (context) {
  //                               return FilteredResultScreenDbms(
  //                                   surveryDataList: surveryprogress
  //                               );
  //                             }));
  //                       } catch (e) {
  //                         print('Exception: $e');
  //                         showDialog(
  //                           context: context,
  //                           builder: (BuildContext context) {
  //                             return AlertDialog(
  //                               title: const Text("Error"),
  //                               content: Text("An error occurred: $e"),
  //                               actions: [
  //                                 TextButton(
  //                                   onPressed: () {
  //                                     Navigator.of(context).pop();
  //                                   },
  //                                   child: const Text("OK"),
  //                                 ),
  //                               ],
  //                             );
  //                           },
  //                         );
  //                       }
  //                     },
  //                     child: const Text(
  //                       "Apply",
  //                       style: TextStyle(
  //                           fontSize: 15,
  //                           fontFamily: 'avenirMedium.ttf',
  //                           color: ConstColors.white),
  //                     ),
  //                   ),
  //                 ),
  //               ],
  //             ),
  //           );
  //         },
  //       ),
  //     ),
  //   );
  // }
  Future<void> filterSurveyData() async {
    return showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: ConstColors.greenColor,
        title: Align(
          alignment: Alignment.topLeft,
          child: IconButton(
            onPressed: () {
              Navigator.pop(context);
            },
            icon: const Icon(Icons.cancel),
          ),
        ),
        shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(10.0))),
        content: Builder(
          builder: (context) {
            var height = MediaQuery.of(context).size.height;
            var width = MediaQuery.of(context).size.width;
            return SizedBox(
              height: height * 0.55,
              width: width * 0.5,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Consumer<DbmsController>(
                    builder: (context, auditYearProvider, child) {
                      if (auditYearProvider.isLoading) {
                        return const Center(
                            child: SizedBox(
                                height: 20, // Set the desired height
                                width: 20,
                                child: CircularProgressIndicator()));
                      } else {
                        // --- AUDIT YEAR DROPDOWN LOGIC ---
                        // 1. Get all unique audit years as integers
                        final List<int?> uniqueAuditYears = auditYearProvider.surveryDataList
                            .map((data) => data.auditYear)
                            .where((year) => year != null) // Filter out null years
                            .toSet() // Get unique years
                            .toList(); // Convert back to list

                        // Sort the years for better display (optional)
                        uniqueAuditYears.sort();

                        // Ensure the currently selected year is still in the unique list
                        if (selectSurveyYear != null && !uniqueAuditYears.contains(selectSurveyYear!.auditYear)) {
                          // If the current selected year is not in the unique list, set it to null
                          // Use addPostFrameCallback to avoid calling setState during build
                          WidgetsBinding.instance.addPostFrameCallback((_) {
                            setState(() {
                              selectSurveyYear = null;
                            });
                          });
                        }

                        return Container(
                          height: 50,
                          width: MediaQuery.of(context).size.width * 1,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            // Changed the generic type to int?
                            child: DropdownButtonFormField<int?>(
                              focusColor: Colors.white,
                              elevation: 0,
                              iconSize: 25,
                              style: const TextStyle(
                                fontSize: 14,
                                fontFamily: 'avenirMedium.ttf',
                                color: ConstColors.black,
                                fontWeight: FontWeight.w600,
                              ),
                              // Now value is directly int?
                              value: selectSurveyYear?.auditYear,
                              decoration: const InputDecoration(
                                contentPadding: EdgeInsets.symmetric(
                                  vertical: 8,
                                  horizontal: 16,
                                ),
                                label: Text(
                                  "Audit Year",
                                  style: TextStyle(
                                    fontFamily: 'avenirMedium.ttf',
                                  ),
                                ),
                                filled: true,
                                fillColor: Colors.white,
                                border: InputBorder.none,
                                focusedBorder: InputBorder.none,
                                enabledBorder: InputBorder.none,
                                errorBorder: InputBorder.none,
                                disabledBorder: InputBorder.none,
                                floatingLabelStyle: TextStyle(
                                  color: ConstColors.black,
                                  fontSize: 16,
                                ),
                              ),
                              onChanged: (selectedYear) {
                                setState(() {
                                  // Re-create a dbms_Data object for the selected year
                                  // This assumes dbms_Data's == and hashCode are implemented
                                  // to only care about auditYear for this specific dropdown.
                                  // If selectSurveyYear needs to hold other data, you'd fetch
                                  // the full dbms_Data object that matches this year from your list.
                                  selectSurveyYear = dbms_Data(auditYear: selectedYear);
                                });
                              },
                              // Items are now DropdownMenuItem<int?>
                              items: uniqueAuditYears.map((year) {
                                return DropdownMenuItem<int?>(
                                  value: year,
                                  child: Text(year.toString()),
                                );
                              }).toList(),
                            ),
                          ),
                        );
                      }
                    },
                  ),
                  const SizedBox(height: 10),
                  SizedBox(
                    height: 50,
                    width: MediaQuery.of(context).size.width * 1,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: DropdownButtonHideUnderline(
                        child: DropdownButtonFormField<Quater>(
                          focusColor: Colors.white,
                          iconSize: 30,
                          elevation: 0,
                          style: const TextStyle(
                              fontSize: 16,
                              color: ConstColors.black,
                              fontWeight: FontWeight.w600),
                          value: quaters,
                          decoration: const InputDecoration(
                            contentPadding: EdgeInsets.symmetric(
                                vertical: 8, horizontal: 16),
                            label: Text(
                              "Quater",
                              style: TextStyle(fontFamily: 'avenirMedium.ttf'),
                            ),
                            filled: true,
                            fillColor: Colors.white,
                            border: InputBorder.none,
                            enabledBorder: InputBorder.none,
                            errorBorder: InputBorder.none,
                            disabledBorder: InputBorder.none,
                            floatingLabelStyle: TextStyle(
                                color: ConstColors.black, fontSize: 18),
                          ),
                          onTap: () {
                            // selectedCity = null;
                            // selectedCustomer = null;
                          },
                          onChanged: (newvalue) {
                            setState(() {
                              quaters = newvalue!;
                            });
                          },
                          items: quaterList.map((valueItem) {
                            return DropdownMenuItem(
                              value: valueItem,
                              child: Text(valueItem.quaterType!),
                            );
                          }).toList(),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Container(
                      height: 50,
                      width: MediaQuery.of(context).size.width * 1,
                      decoration: const BoxDecoration(),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: DropdownButtonHideUnderline(
                          child: DropdownButtonFormField<Regions>(
                            focusColor: Colors.white,
                            iconSize: 25,
                            elevation: 0,
                            style: const TextStyle(
                                fontSize: 16,
                                fontFamily: 'avenirMedium.ttf',
                                color: ConstColors.black,
                                fontWeight: FontWeight.w600),
                            value: regions,
                            decoration: const InputDecoration(
                              contentPadding: EdgeInsets.symmetric(
                                  vertical: 8, horizontal: 16),
                              label: Text(
                                "Select Region",
                                style: TextStyle(
                                  fontFamily: 'avenirMedium.ttf',
                                ),
                              ),
                              filled: true,
                              fillColor: Colors.white,
                              border: InputBorder.none,
                              enabledBorder: InputBorder.none,
                              errorBorder: InputBorder.none,
                              disabledBorder: InputBorder.none,
                              floatingLabelStyle: TextStyle(
                                  color: ConstColors.black,
                                  fontFamily: 'avenirMedium.ttf',
                                  fontSize: 16),
                            ),
                            onTap: () {
                              //selectSurveyYear= null;
                              selectSurveySalesPerson = null;
                            },
                            onChanged: (val) {
                              regions = val!;
                              final queryParams = {
                                if (regions?.regionValue != null)
                                  'regions': regions?.regionValue
                              };
                              // Provider.of<
                              //     RetailAuditController>(
                              //   context,
                              //   listen: false,
                              // ).getSurveyFilteredData(
                              //     queryParams: queryParams);
                              setState(() {});
                            },
                            items: regionList.map((value) {
                              return DropdownMenuItem(
                                value: value,
                                child: Padding(
                                  padding: const EdgeInsets.only(left: 8),
                                  child: Text(value.regionName!),
                                ),
                              );
                            }).toList(),
                          ),
                        ),
                      )),
                  const SizedBox(height: 10),
                  Container(
                    height: 50,
                    width: MediaQuery.of(context).size.width * 1,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: StatefulBuilder(builder: (context, builderState) {
                      return Consumer<DbmsController>(
                        builder: (context, selesPersonProvider, child) {
                          if (selesPersonProvider.isLoading) {
                            return const Center(
                              child: SizedBox(
                                height: 20, // Set the desired height
                                width: 20, // Set the desired width
                                child: CircularProgressIndicator(),
                              ),
                            );
                          } else {
                            // --- SALES PERSON DROPDOWN LOGIC ---
                            // 1. Create a Set to track unique combined string values
                            final Set<String> uniqueSalesPersonStrings = <String>{};
                            // 2. Create a list of unique combined strings for dropdown items
                            final List<String> uniqueSalesPersonDisplayItems = selesPersonProvider.surveryDataList
                                .map((salesPersons) {
                              return '${salesPersons.salePersons ?? ''} - ${salesPersons.salesPersonName ?? ''}';
                            })
                                .where((combinedValue) => uniqueSalesPersonStrings.add(combinedValue)) // Add and check for uniqueness
                                .toList();

                            // Find the combined string value of the currently selected sales person
                            final String? currentSelectedSalesPersonString = selectSurveySalesPerson != null
                                ? '${selectSurveySalesPerson!.salePersons ?? ''} - ${selectSurveySalesPerson!.salesPersonName ?? ''}'
                                : null;

                            // Ensure the currently selected sales person (by string) is still in the unique list
                            if (currentSelectedSalesPersonString != null && !uniqueSalesPersonDisplayItems.contains(currentSelectedSalesPersonString)) {
                              WidgetsBinding.instance.addPostFrameCallback((_) {
                                setState(() {
                                  selectSurveySalesPerson = null; // Set the dbms_Data object to null
                                });
                              });
                            }

                            return DropdownButtonHideUnderline(
                              child: DropdownButton2<String>( // Changed generic type to String
                                iconStyleData:
                                const IconStyleData(iconSize: 30),
                                isExpanded: true,
                                // Value is now the combined string
                                value: currentSelectedSalesPersonString,
                                hint: const Text(
                                  'Sales Person',
                                  style: TextStyle(
                                    fontFamily: 'avenirMedium.ttf',
                                  ),
                                ),
                                onChanged: (selectedString) {
                                  setState(() {
                                    // Find the corresponding dbms_Data object from the original list
                                    selectSurveySalesPerson = selesPersonProvider.surveryDataList.firstWhere(
                                          (element) => '${element.salePersons ?? ''} - ${element.salesPersonName ?? ''}' == selectedString,
                                      orElse: () => null as dbms_Data, // Provide a fallback if not found (shouldn't happen if logic is correct)
                                    );
                                  });
                                  builderState(() {}); // Update StatefulBuilder's state
                                },
                                // Items are now DropdownMenuItem<String>
                                items: uniqueSalesPersonDisplayItems.map((combinedValue) =>
                                    DropdownMenuItem<String>(
                                      value: combinedValue,
                                      child: Text(combinedValue),
                                    ))
                                    .toList(),
                                dropdownStyleData: const DropdownStyleData(
                                  maxHeight: 350,
                                ),
                                dropdownSearchData: DropdownSearchData(
                                  searchController: selectSPersonController,
                                  searchInnerWidgetHeight: 50,
                                  searchInnerWidget: Container(
                                    height: 60,
                                    padding: const EdgeInsets.only(
                                      top: 4,
                                      bottom: 4,
                                      right: 4,
                                      left: 4,
                                    ),
                                    child: TextFormField(
                                      expands: true,
                                      maxLines: null,
                                      controller: selectSPersonController,
                                      decoration: InputDecoration(
                                        prefixIcon: const Icon(Icons.search),
                                        isDense: true,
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
                                    // item.value is now a String
                                    return item.value!
                                        .toLowerCase()
                                        .contains(searchValues.toLowerCase());
                                  },
                                ),
                                onMenuStateChange: (isOpen) {
                                  if (!isOpen) {
                                    // No need to clear uniqueValues here as they are local to the builder
                                  }
                                },
                              ),
                            );
                          }
                        },
                      );
                    }),
                  ),
                  // Container(
                  //   height: 50,
                  //   width: MediaQuery.of(context).size.width * 1,
                  //   decoration: BoxDecoration(
                  //     color: Colors.white,
                  //     borderRadius: BorderRadius.circular(12),
                  //   ),
                  //   child: StatefulBuilder(builder: (context, builderState) {
                  //     return Consumer<DbmsController>(
                  //       builder: (context, selesPersonProvider, child) {
                  //         if (selesPersonProvider.isLoading) {
                  //           return const Center(
                  //             child: SizedBox(
                  //               height: 20, // Set the desired height
                  //               width: 20, // Set the desired width
                  //               child: CircularProgressIndicator(),
                  //             ),
                  //           );
                  //         } else {
                  //           // --- SALES PERSON DROPDOWN LOGIC ---
                  //           // 1. Create a Set to track unique combinations of sales person data
                  //           final Set<String> uniqueSalesPersonCombinations = <String>{};
                  //           // 2. Filter the surveryDataList to get unique dbms_Data objects
                  //           final List<dbms_Data> uniqueSalesPersonItems = selesPersonProvider.surveryDataList
                  //               .where((salesPersons) {
                  //             String combinedValue =
                  //                 '${salesPersons.salePersons ?? ''} - ${salesPersons.salesPersonName ?? ''}';
                  //             return uniqueSalesPersonCombinations.add(combinedValue); // Add and check for uniqueness
                  //           })
                  //               .toList();
                  //
                  //           // Ensure the currently selected sales person is still in the unique list
                  //           if (selectSurveySalesPerson != null && !uniqueSalesPersonItems.contains(selectSurveySalesPerson)) {
                  //             WidgetsBinding.instance.addPostFrameCallback((_) {
                  //               setState(() {
                  //                 selectSurveySalesPerson = null;
                  //               });
                  //             });
                  //           }
                  //
                  //           return DropdownButtonHideUnderline(
                  //             child: DropdownButton2<dbms_Data>(
                  //               iconStyleData:
                  //               const IconStyleData(iconSize: 30),
                  //               isExpanded: true,
                  //               value: selectSurveySalesPerson,
                  //               hint: const Text(
                  //                 'Sales Person',
                  //                 style: TextStyle(
                  //                   fontFamily: 'avenirMedium.ttf',
                  //                 ),
                  //               ),
                  //               onChanged: (selectedPerson) {
                  //                 selectSurveySalesPerson = selectedPerson!;
                  //                 builderState(() {}); // Update StatefulBuilder's state
                  //                 setState(() {}); // Update parent widget's state
                  //               },
                  //               items: uniqueSalesPersonItems.map((salesPersons) =>
                  //                   DropdownMenuItem<dbms_Data>(
                  //                     value: salesPersons,
                  //                     child: Text(
                  //                         '${salesPersons.salePersons ?? ''} - ${salesPersons.salesPersonName ?? ''} '),
                  //                   ))
                  //                   .toList(),
                  //               dropdownStyleData: const DropdownStyleData(
                  //                 maxHeight: 350,
                  //               ),
                  //               dropdownSearchData: DropdownSearchData(
                  //                 searchController: selectSPersonController,
                  //                 searchInnerWidgetHeight: 50,
                  //                 searchInnerWidget: Container(
                  //                   height: 60,
                  //                   padding: const EdgeInsets.only(
                  //                     top: 4,
                  //                     bottom: 4,
                  //                     right: 4,
                  //                     left: 4,
                  //                   ),
                  //                   child: TextFormField(
                  //                     expands: true,
                  //                     maxLines: null,
                  //                     controller: selectSPersonController,
                  //                     decoration: InputDecoration(
                  //                       prefixIcon: const Icon(Icons.search),
                  //                       isDense: true,
                  //                       hintStyle:
                  //                       const TextStyle(fontSize: 12),
                  //                       border: OutlineInputBorder(
                  //                         borderRadius:
                  //                         BorderRadius.circular(1),
                  //                       ),
                  //                     ),
                  //                   ),
                  //                 ),
                  //                 searchMatchFn: (item, searchValues) {
                  //                   final concatenatedValues =
                  //                       '${item.value!.salePersons} ${item.value!.salesPersonName}';
                  //                   return concatenatedValues
                  //                       .toLowerCase()
                  //                       .contains(searchValues.toLowerCase());
                  //                 },
                  //               ),
                  //               onMenuStateChange: (isOpen) {
                  //                 if (!isOpen) {
                  //                   // No need to clear uniqueValues here as they are local to the builder
                  //                 }
                  //               },
                  //             ),
                  //           );
                  //         }
                  //       },
                  //     );
                  //   }),
                  // ),
                  const SizedBox(height: 10),
                  SizedBox(
                    height: 50,
                    width: MediaQuery.of(context).size.width * 1,
                    child: ReusableTextField(
                      readonly: true,
                      label: "Audit Date",
                      radiusValue: 4,
                      controllerField: auditDateController,
                      sufixicon: IconButton(
                        onPressed: () async {
                          auditDateController.text =
                          await selectDate(auditDateController.text);
                        },
                        icon: const Icon(Icons.date_range),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  Container(
                    height: 40,
                    width: MediaQuery.of(context).size.width * 1,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(5),
                        color: ConstColors.darkblue),
                    child: TextButton(
                      onPressed: () async {
                        final queryParams = {
                          if (regions?.regionValue != null)
                            'region': regions!.regionValue.toString(),
                          if (selectSurveySalesPerson?.salePersons != null)
                            'sales_persons':
                            selectSurveySalesPerson!.salePersons.toString(),
                          if (selectSurveyYear?.auditYear != null)
                            'audit_year':
                            selectSurveyYear!.auditYear.toString(),
                          //
                          if (customerType?.customerType != null)
                            'customer_type': customerType!.customerType,
                          's_date': formatDateToDDMMYYYY(auditDateController.text),
                          // if (quaters?.quaterValue != null)
                          //    'audit_period': quaters!.quaterValue,
                        } as Map<String,
                            dynamic>; // Explicit cast to ensure correct type
                        final surveryprogress = await Provider.of<DbmsController>(context, listen: false).getDbmsFilteredData(queryParams: queryParams);
                        print("queryParams : $queryParams");
                        try {
                          print(
                              'Survey Data List: $surveryprogress'); // Ensure this is properly awaited

                          // // Reset the selected values
                          // selectSurveySalesPerson = null;
                          // selectSurveyYear = null;
                          // regions = null;
                          // customerType = null;
                          // quaters = null;

                          Navigator.push(context,
                              MaterialPageRoute(builder: (context) {
                                return FilteredResultScreenDbms(
                                    surveryDataList: surveryprogress);
                              }));
                        } catch (e) {
                          print('Exception: $e');
                          showDialog(
                            context: context,
                            builder: (BuildContext context) {
                              return AlertDialog(
                                title: const Text("Error"),
                                content: Text("An error occurred: $e"),
                                actions: [
                                  TextButton(
                                    onPressed: () {
                                      Navigator.of(context).pop();
                                    },
                                    child: const Text("OK"),
                                  ),
                                ],
                              );
                            },
                          );
                        }
                      },
                      child: const Text(
                        "Apply",
                        style: TextStyle(
                            fontSize: 15,
                            fontFamily: 'avenirMedium.ttf',
                            color: ConstColors.white),
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }


}