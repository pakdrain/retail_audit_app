import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:intl/intl.dart';
import 'package:keep_screen_on/keep_screen_on.dart';
import 'package:provider/provider.dart';
import 'package:retail_audit_app/constants/constants.dart';
import 'package:retail_audit_app/models/survey_models.dart';
import 'package:retail_audit_app/ui/screens/editaddsyrey_screen.dart';
import 'package:retail_audit_app/ui/screens/surveyreports_detail_screen.dart';
import 'package:retail_audit_app/controller/Ar_customer_controller.dart';
import 'package:retail_audit_app/controller/survey_controller.dart';
import 'package:retail_audit_app/ui/widgets/paginated_listview_widget.dart';

import '../widgets/regions.dart';
import '../widgets/reuseable_text_field.dart';
import 'filter_results_screen.dart';

class RetailAuditSurvey extends StatefulWidget {
  const RetailAuditSurvey({super.key});

  @override
  State<RetailAuditSurvey> createState() => _RetailAuditSurveyState();
}

class _RetailAuditSurveyState extends State<RetailAuditSurvey>
    with SingleTickerProviderStateMixin {
  SurveyData? selectSalesPerson;
  SurveyData? selectedYear;
  SurveyData? selectedDate;
  List<SurveyData> filteredsurveryDataList = [];
  List<SurveyData> surveryDataList = [];
  SurveyData? selectSurveySalesPerson;
  SurveyData? selectSurveyCustomer;
  SurveyData? selectSurveyYear;
  Quater? quaters;
  final PagingController<int, SurveyData> _pagingController =
      PagingController(firstPageKey: 0);

  @override
  void initState() {
    super.initState();
    surveryDataList = filteredsurveryDataList;
    Provider.of<ArCustomersController>(context, listen: false)
        .getCustomerData();
    KeepScreenOn.turnOn(withAllowLockWhileScreenOn: true);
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
        iconTheme: const IconThemeData(color: Colors.white),
        backgroundColor: ConstColors.greenColor,
        elevation: 0.0,
        title: const Text(
          "Survey Report",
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
                    child: const Card(
                      elevation: 6,
                      color: ConstColors.yellowColor,
                      child: Padding(
                        padding:
                            EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              "Survey Filter",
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
                      child: PaginatedListView<SurveyData>(
                        pagingController: _pagingController,
                        fetchData: (offset) => context
                            .read<RetailAuditController>()
                            .getSurveyData(offset: offset),
                        noMoreItemBuilder: (acv, as, i) {
                          return const SizedBox(height: 4);
                        },
                        itemBuilder: (context, surveyData, index) {
                          return GestureDetector(
                            onTap: () {
                              print("checks asdnfd ${surveyData.customerType}");
                              Navigator.push(context,
                                  MaterialPageRoute(builder: (_) {
                                return SurveyDetailScreen(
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
                                                  return EditSurveyForm(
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

  Future filterSurveyData() {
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
                  Consumer<RetailAuditController>(
                    builder: (context, auditYear, child) {
                      if (auditYear.isLoading) {
                        return const Center(
                            child: SizedBox(
                                height: 20, // Set the desired height
                                width: 20,
                                child: CircularProgressIndicator()));
                      } else {
                        List<SurveyData> uniqueValues = [];
                        return Container(
                          height: 50,
                          width: MediaQuery.of(context).size.width * 1,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: DropdownButtonFormField<SurveyData>(
                              focusColor: Colors.white,
                              elevation: 0,
                              iconSize: 25,
                              style: const TextStyle(
                                fontSize: 14,
                                fontFamily: 'avenirMedium.ttf',
                                color: ConstColors.black,
                                fontWeight: FontWeight.w600,
                              ),
                              value: selectSurveyYear,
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
                              onChanged: (selectauditYear) {
                                selectSurveyYear = selectauditYear!;
                              },
                              items: auditYear.surveryDataList
                                  .where((valueItem) => !uniqueValues.any(
                                      (uniqueItem) =>
                                          uniqueItem.auditYear ==
                                          valueItem.auditYear))
                                  .map((valueItem) {
                                uniqueValues.add(
                                    valueItem); // Add the item to the uniqueValues list
                                return DropdownMenuItem(
                                  value: valueItem,
                                  child: Text(
                                      valueItem.auditYear.toString() ?? ''),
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
                      decoration: const BoxDecoration(),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: DropdownButtonHideUnderline(
                          child: DropdownButtonFormField<CustomerType>(
                            focusColor: Colors.white,
                            iconSize: 25,
                            elevation: 0,
                            style: const TextStyle(
                                fontSize: 16,
                                fontFamily: 'avenirMedium.ttf',
                                color: ConstColors.black,
                                fontWeight: FontWeight.w600),
                            value: customerType,
                            decoration: const InputDecoration(
                              contentPadding: EdgeInsets.symmetric(
                                  vertical: 8, horizontal: 16),
                              label: Text(
                                "Customer Type",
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
                            onTap: () {},
                            onChanged: (val) {
                              customerType = val!;
                              // final queryParams = {
                              //   if(customerType?.customerType != null)
                              //     'customer_type': customerType!.customerType,
                              // };
                              // Provider.of<
                              //     RetailAuditController>(
                              //   context,
                              //   listen: false,
                              // ).getSurveyFilteredData(
                              //     queryParams: queryParams);
                              // setState(() {});
                            },
                            items: customerTypeList.map((value) {
                              return DropdownMenuItem(
                                value: value,
                                child: Padding(
                                  padding: const EdgeInsets.only(left: 8),
                                  child: Text(
                                    value.customerType!,
                                    style: const TextStyle(
                                      fontFamily: 'avenirMedium.ttf',
                                    ),
                                  ),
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
                      return Consumer<RetailAuditController>(
                        builder: (context, selesPerson, child) {
                          if (selesPerson.isLoading) {
                            return const Center(
                              child: SizedBox(
                                height: 20, // Set the desired height
                                width: 20, // Set the desired width
                                child: CircularProgressIndicator(),
                              ),
                            );
                          } else {
                            Set<String> uniqueValues = <String>{};
                            return DropdownButtonHideUnderline(
                              child: DropdownButton2<SurveyData>(
                                iconStyleData:
                                    const IconStyleData(iconSize: 30),
                                isExpanded: true,
                                value: selectSurveySalesPerson,
                                hint: const Text(
                                  'Sales Person',
                                  style: TextStyle(
                                    fontFamily: 'avenirMedium.ttf',
                                  ),
                                ),
                                onChanged: (selectedPerson) {
                                  selectSurveySalesPerson = selectedPerson!;
                                  builderState(() {});
                                  setState(() {});
                                },
                                items: selesPerson.surveryDataList
                                    .where((salesPersons) {
                                      String combinedValue =
                                          '${salesPersons.salePersons ?? ''} - ${salesPersons.salesPersonName ?? ''}';
                                      return uniqueValues.add(combinedValue);
                                    })
                                    .map((salesPersons) =>
                                        DropdownMenuItem<SurveyData>(
                                          value: salesPersons,
                                          child: Text(
                                              '${salesPersons.salePersons ?? ''} - ${salesPersons.salesPersonName ?? ''} '),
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
                                    final concatenatedValues =
                                        '${item.value!.salePersons} ${item.value!.salesPersonName}';
                                    return concatenatedValues
                                        .toLowerCase()
                                        .contains(searchValues.toLowerCase());
                                  },
                                ),
                                onMenuStateChange: (isOpen) {
                                  if (!isOpen) {
                                    uniqueValues.clear();
                                  }
                                },
                              ),
                            );
                          }
                        },
                      );
                    }),
                  ),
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
                          if (customerType?.customerType != null)
                            'customer_type': customerType!.customerType,
                          's_date': formatDateToDDMMYYYY(auditDateController.text),
                          // if (quaters?.quaterValue != null)
                          //   'audit_period': quaters!.quaterValue,
                        } as Map<String,
                            dynamic>; // Explicit cast to ensure correct type

                        final processlist = await Provider.of<
                                RetailAuditController>(context, listen: false)
                            .getSurveyFilteredData(queryParams: queryParams);

                        print("queryParams : $queryParams");
                        try {
                          // final surveryList = await Provider.of<
                          //         RetailAuditController>(context, listen: false)
                          //     .getSurveyFilteredData(queryParams: queryParams);

                          print(
                              'Survey Data List: $processlist'); // Ensure this is properly awaited

                          // Reset the selected values
                          selectSurveySalesPerson = null;
                          selectSurveyYear = null;
                          regions = null;
                          customerType = null;
                          quaters = null;

                          Navigator.push(context,
                              MaterialPageRoute(builder: (context) {
                            return FilteredResultScreen(
                                surveryDataList: processlist);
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

Widget assetsTiles(
    {required IconData icon,
      required String title,
      required Function() onTap}) {
  return Padding(
    padding: const EdgeInsets.all(6.0),
    child: Card(
      elevation: 6,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: ListTile(
        onTap: onTap,
        style: ListTileStyle.list,
        leading: Icon(
          icon,
          size: 40,
          color: ConstColors.greenColor,
        ),
        title: Text(title,

            style: TextStyle(
            fontSize: 15,
            fontFamily: 'avenirMedium.ttf',
            color: ConstColors.redColor),
      ),
    ),
    ));
}
