import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:intl/intl.dart';
import 'package:keep_screen_on/keep_screen_on.dart';
import 'package:provider/provider.dart';
import 'package:retail_audit_app/constants/constants.dart';
import 'package:retail_audit_app/controller/availabilty_controller.dart';

import 'package:retail_audit_app/controller/Ar_customer_controller.dart';
import 'package:retail_audit_app/ui/widgets/paginated_listview_widget.dart';
import '../../models/ar_customers_models.dart';
import '../../models/availability_model.dart';
import '../widgets/regions.dart';
import '../widgets/reuseable_text_field.dart';
import 'availability_detail_screen.dart';
import 'edit_availability_screen.dart';
import 'filter_results_screen.dart';
class AvailabilityReport extends StatefulWidget {
  const AvailabilityReport ({super.key});
  @override
  State<AvailabilityReport> createState() => _AvailabilityReportState();
}
class _AvailabilityReportState extends State<AvailabilityReport> with SingleTickerProviderStateMixin {

  final PagingController<int, CloseCustomer> _pagingController =
  PagingController(firstPageKey: 0);
  CloseCustomer? selectAvailabilitySalesPerson;
  CloseCustomer? selectAvailabilityCustomer;
  CloseCustomer? selectAvailabilityYear;
  CityOfCustomers? selectCity;
  Quater? quaters;
  final selectAPersonController = TextEditingController();
  final selectACustomerController = TextEditingController();
  @override
  void initState() {
    super.initState();
    Provider.of<ArCustomersController>(context, listen: false)
        .getCustomerData();
    Provider.of<AvailabilityController>(context, listen: false)
        .getAvailabilityData();
    KeepScreenOn.turnOn(withAllowLockWhileScreenOn: true);

  }
  final salesPersonController = TextEditingController();
  final auditDateController = TextEditingController();

  @override
  void dispose() {
    salesPersonController.dispose();
    auditDateController.dispose();
    selectAPersonController.dispose();
    selectACustomerController.dispose();
    super.dispose();
  }
  Regions? regions;
  CustomerTypes? customerType;
  late DateTime date;
  Future<String> selectDate(String dateformat) async {
    DateTime? pickedDate = await showDatePicker(
        context: context,
        initialDate: DateTime.now(),
        firstDate: DateTime(2000),
        lastDate: DateTime(2030));
    if (pickedDate != null) {
      dateformat = DateFormat("dd_MM_yyyy").format(pickedDate);
      date = DateTime.parse(dateformat);
    }
    return dateformat;
  }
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
          "Availability Report",
          style: TextStyle(
              color: ConstColors.white,
              fontSize: 16,
              fontWeight: FontWeight.w700,
              fontFamily: 'avenirMedium.ttf'),
        ),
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
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(left: 12, right: 12),
                        child: GestureDetector(
                          onTap: () {
                            setState(() {
                              filterAvailabilityData();
                            });
                          },
                          child: Card(
                            elevation: 6,
                            color: ConstColors.yellowColor,
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 8, vertical: 4),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text("Availability Filter",
                                    style: TextStyle(color: ConstColors.black,fontFamily: 'avenirMedium.ttf',),),
                                  Icon(Icons.arrow_drop_down_circle_sharp,
                                      color: ConstColors.white,
                                  )
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: SizedBox(
                          height: MediaQuery
                              .of(context)
                              .size
                              .height * 0.8,
                          child: PaginatedListView<CloseCustomer>(
                            pagingController: _pagingController,
                            fetchData: (offset) {
                              final query = {
                                "offset": "$offset"
                              };
                              final availabiltyList = context
                                  .read<AvailabilityController>()
                                  .getAvailabilityData(queryParams:
                              query);
                              return availabiltyList;
                            },
                            noMoreItemBuilder: (acv, as, i) {
                              return const SizedBox(height: 4);
                            },
                            itemBuilder: (context, closeCustomer, index) {
                              return GestureDetector(
                                onTap: () {
                                  Navigator.push(context,
                                      MaterialPageRoute(builder: (_) {
                                        return AvailabioltyDetail(
                                          availability: closeCustomer,
                                        );
                                      }));
                                },
                                child: Card(
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12.0),
                                  ),
                                  color: ConstColors.white,
                                  child: Padding(
                                    padding: const EdgeInsets.only(
                                        top: 8, bottom: 8),
                                    child: Column(
                                      children: [
                                        Padding(
                                          padding: const EdgeInsets.only(
                                              right: 0, left: 16),
                                          child: Row(
                                              mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                              children: [
                                                SizedBox(
                                                  width: MediaQuery
                                                      .of(context)
                                                      .size
                                                      .width * 0.7,
                                                  child: Text(
                                                      closeCustomer.customerName != null ? closeCustomer.customerName.toString() : '0',
                                                    maxLines: 3,
                                                    textAlign: TextAlign.start,
                                                    style: const TextStyle(
                                                        fontSize: 14,
                                                        fontWeight: FontWeight
                                                            .w600,fontFamily: 'avenirMedium.ttf',
                                                        color: Colors.black),
                                                  ),
                                                ),
                                                IconButton(
                                                  padding: const EdgeInsets.all(
                                                      4),
                                                  onPressed: () {
                                                    Navigator.push(context,
                                                        MaterialPageRoute(
                                                            builder: (_) {
                                                              return EditAvailability(
                                                                availabilityData: closeCustomer,
                                                              );
                                                            }));

                                                    // Your onPressed logic here
                                                  },
                                                  icon: Image.asset(
                                                    "assets/images/edit.png",
                                                    // color: Colors.white,
                                                    width: 20,
                                                    // Set the desired width
                                                    height: 20, // Set the desired height
                                                  ),
                                                ),
                                              ]
                                          ),
                                        ),
                                        myText(
                                          "SalePersons:",
                                          closeCustomer.salesPersonName != null ? closeCustomer.salesPersonName.toString() : '0',
                                        ),
                                        myText(
                                          "CustomerType:",
                                          closeCustomer.customerType != null ? closeCustomer.customerType.toString() : '0',
                                        ),
                                        myText(
                                          "City:",
                                          "${closeCustomer.cityName ?? '0'}",
                                        ),
                                        // myText(
                                        //   "Audit Date:",
                                        //   availalabilatyData.createdDate != null
                                        //       ? DateFormat('yyyy-MM-dd').format(
                                        //       DateTime.parse(
                                        //           availalabilatyData.createdDate!))
                                        //       : '',
                                        // ),
                                      ],
                                    ),
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
          }
      ),
    );
  }
  Widget myText(String title, String description) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: const TextStyle(
                fontSize: 14, fontWeight: FontWeight.w600, fontFamily: 'avenirMedium.ttf',color: Colors.black),
          ),
          SizedBox(
            width: MediaQuery.of(context).size.width * 0.5,
            child: Text(
              description,
              maxLines: 3,
              textAlign: TextAlign.end,
              style: const TextStyle(
                  fontSize: 14,fontFamily: 'avenirMedium.ttf', fontWeight: FontWeight.w600, color: Colors.grey),
            ),
          ),
        ],
      ),
    );
  }

  Future filterAvailabilityData() {
    return showDialog(
        context: context,
        builder: (_) =>
            AlertDialog(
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
                  borderRadius: BorderRadius.all(
                      Radius.circular(10.0))),
              content: Builder(
                builder: (context) {
                  var height =MediaQuery.of(context).size.height;
                  var width = MediaQuery.of(context).size.width;
                  return SizedBox(
                    height: height * 0.63,
                    width: width * 0.5,
                    child: Column(
                      crossAxisAlignment:
                      CrossAxisAlignment.start,
                      children: [
                        Consumer<AvailabilityController>(
                          builder: (context, auditYear, child) {
                            if (auditYear.isLoading) {
                              return const Center(child: SizedBox(
                                  height: 20, // Set the desired height
                                  width: 20, child: CircularProgressIndicator()));
                            } else {
                              List<CloseCustomer> uniqueValues = [];
                              return Container(
                                height: 50,
                                width: MediaQuery.of(context).size.width * 1,
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(12),
                                  child: DropdownButtonFormField<CloseCustomer>(
                                    focusColor: Colors.white,
                                    elevation: 0,
                                    iconSize: 30,
                                    style: const TextStyle(
                                      fontSize: 14,fontFamily: 'avenirMedium.ttf',
                                      color: ConstColors.black,
                                      fontWeight: FontWeight.w600,
                                    ),
                                    value: selectAvailabilityYear,
                                    decoration: const InputDecoration(
                                      contentPadding: EdgeInsets.symmetric(
                                        vertical: 8,
                                        horizontal: 16,
                                      ),
                                      label: Text("Audit Year"),
                                      filled: true,
                                      fillColor: Colors.white,
                                      border: InputBorder.none,
                                      focusedBorder: InputBorder.none,
                                      enabledBorder: InputBorder.none,
                                      errorBorder: InputBorder.none,
                                      disabledBorder: InputBorder.none,
                                      floatingLabelStyle: TextStyle(
                                        color: ConstColors.black,fontFamily: 'avenirMedium.ttf',
                                        fontSize: 18,
                                      ),
                                    ),
                                    onChanged: (selectauditYear) {
                                      selectAvailabilityYear = selectauditYear!;
                                    },
                                    items: auditYear.availabilityList
                                        .where((valueItem) =>
                                    !uniqueValues.any((uniqueItem) =>
                                    uniqueItem.auditYear == valueItem?.auditYear))
                                        .map((valueItem) {
                                      uniqueValues.add(valueItem!); // Add the item to the uniqueValues list
                                      return DropdownMenuItem(
                                        value: valueItem,
                                        child: Text(valueItem?.auditYear.toString()?? ''),
                                      );
                                    })
                                        .toList(),
                                  ),
                                ),
                              );
                            }
                          },
                        ),
                        const SizedBox(height: 10),

                        Container(
                          height: 50,
                          width: MediaQuery.of(context).size.width*1,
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
                                  label: Text("Quater",style: TextStyle(fontFamily: 'avenirMedium.ttf'),),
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
                                  // selectedCity = null;
                                  // selectedCustomer = null;
                                },
                                onChanged: (newvalue) {
                                  setState(() {
                                    quaters = newvalue!;
                                  });
                                },
                                items:quaterList.map((valueItem) {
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
                            decoration: BoxDecoration(
                            ),
                            child:
                            ClipRRect(
                              borderRadius:
                              BorderRadius.circular(12),
                              child: DropdownButtonHideUnderline(
                                child:
                                DropdownButtonFormField<Regions>(
                                  focusColor: Colors.white,
                                  iconSize: 30,
                                  elevation: 0,
                                  style: const TextStyle(
                                      fontSize: 16,fontFamily: 'avenirMedium.ttf',
                                      color: ConstColors.black,
                                      fontWeight: FontWeight.w600),
                                  value: regions,
                                  decoration: const InputDecoration(
                                    contentPadding: EdgeInsets.symmetric(
                                        vertical: 8, horizontal: 16),
                                    label: Text("Select Region"),
                                    filled: true,
                                    fillColor: Colors.white,
                                    border: InputBorder.none,
                                    enabledBorder: InputBorder.none,
                                    errorBorder: InputBorder.none,
                                    disabledBorder: InputBorder.none,
                                    floatingLabelStyle: TextStyle(
                                        color: ConstColors.black,fontFamily: 'avenirMedium.ttf',
                                        fontSize: 18),
                                  ),
                                  onTap: () {
                                    selectCity= null;
                                    selectAvailabilityYear= null;
                                    selectAvailabilityCustomer = null;
                                    //selectAvailabilitySalesPerson = null;
                                  },
                                  onChanged: (val) {
                                    regions = val!;
                                    Provider.of<ArCustomersController>(
                                        context,listen: false).getCityOfCustomers(
                                      regions: regions!.regionValue,
                                    );
                                    final queryParams = {
                                      if(regions?.regionValue.toString() !=null)
                                        'regions': regions?.regionValue.toString(),
                                    };
                                    Provider.of<
                                        AvailabilityController>(
                                      context,
                                      listen: false,
                                    ).getAvailabilityData(
                                        queryParams: queryParams);
                                    setState(() {});
                                  },
                                  items:
                                  regionList.map((value) {
                                    return DropdownMenuItem(
                                      value: value,
                                      child: Padding(
                                        padding:
                                        const EdgeInsets
                                            .only(
                                            left: 8),
                                        child: Text(value
                                            .regionName!),
                                      ),
                                    );
                                  }).toList(),
                                ),
                              ),
                            )),
                        const SizedBox(height: 10),
                        Container(
                            height: 50,
                            width: MediaQuery
                                .of(context)
                                .size
                                .width * 1,
                            decoration: BoxDecoration(
                            ),
                            child:
                            ClipRRect(
                              borderRadius:
                              BorderRadius.circular(12),
                              child: DropdownButtonHideUnderline(
                                child:
                                DropdownButtonFormField<CustomerTypes>(
                                  focusColor: Colors.white,
                                  iconSize: 30,
                                  elevation: 0,
                                  style: const TextStyle(
                                      fontSize: 16,
                                      color: ConstColors.black,
                                      fontWeight: FontWeight.w600),
                                  value: customerType,
                                  decoration: const InputDecoration(
                                    contentPadding: EdgeInsets.symmetric(
                                        vertical: 8, horizontal: 16),
                                    label: Text("Customer Type"),
                                    filled: true,
                                    fillColor: Colors.white,
                                    border: InputBorder.none,
                                    enabledBorder: InputBorder.none,
                                    errorBorder: InputBorder.none,
                                    disabledBorder: InputBorder.none,
                                    floatingLabelStyle: TextStyle(
                                        color: ConstColors.black,fontFamily: 'avenirMedium.ttf',
                                        fontSize: 18),
                                  ),
                                  onTap: () {
                                    selectAvailabilityYear= null;
                                    selectAvailabilityCustomer = null;
                                    selectAvailabilitySalesPerson = null;

                                  },
                                  onChanged: (val) {
                                    customerType = val!;
                                    final queryParams = {
                                      if(customerType?.custTypeValue !=null)
                                        'customer_type': customerType?.custTypeValue,
                                    };
                                    Provider.of<
                                        AvailabilityController>(
                                      context,
                                      listen: false,
                                    ).getAvailabilityData(
                                        queryParams: queryParams);
                                    setState(() {});
                                  },
                                  items:
                                  customerTypesList.map((value) {
                                    return DropdownMenuItem(
                                      value: value,
                                      child: Padding(
                                        padding:
                                        const EdgeInsets
                                            .only(
                                            left: 8),
                                        child: Text(value
                                            .custType!),
                                      ),
                                    );
                                  }).toList(),
                                ),
                              ),
                            )),
                        const SizedBox(height: 10),
                        Consumer<ArCustomersController>(
                          builder: (context, city, child) {
                            if (city.isLoading) {
                              return const SizedBox(
                                  height: 20,
                                  width: 20,child: const CircularProgressIndicator());
                            } else {
                              return ClipRRect(
                                borderRadius: BorderRadius.circular(12),
                                child: DropdownButtonFormField<CityOfCustomers>(
                                  focusColor: Colors.white,
                                  elevation: 0,
                                  iconSize: 20,
                                  style: const TextStyle(
                                    fontSize: 14,
                                    color: ConstColors.black,fontFamily: 'avenirMedium.ttf',
                                    fontWeight: FontWeight.w600,
                                  ),
                                  value: selectCity,
                                  decoration: const InputDecoration(
                                    contentPadding: EdgeInsets.symmetric(
                                      vertical: 8,
                                      horizontal: 16,
                                    ),
                                    label: Text("City"),
                                    filled: true,
                                    fillColor: Colors.white,
                                    border: InputBorder.none,
                                    focusedBorder: InputBorder.none,
                                    enabledBorder: InputBorder.none,
                                    errorBorder: InputBorder.none,
                                    disabledBorder: InputBorder.none,
                                    floatingLabelStyle: TextStyle(
                                      color: ConstColors.black,fontFamily: 'avenirMedium.ttf',
                                      fontSize: 18,
                                    ),
                                  ),
                                  onTap: () {
                                   // selectAvailabilityYear= null;
                                    selectAvailabilityCustomer = null;
                                    //selectAvailabilitySalesPerson = null;
                                  },
                                  onChanged: (value) {
                                    selectCity=value!;
                                    final queryParams = {
                                      if(selectCity?.cityName != null)
                                        'city': selectCity!.cityId,
                                    };
                                    Provider.of<
                                        AvailabilityController>(
                                      context,
                                      listen: false,
                                    ).getAvailabilityData(
                                        queryParams: queryParams);
                                    setState(() {
                                    });
                                  },
                                  items: city.cityLists.map((valueItem) {
                                    return DropdownMenuItem(
                                      value: valueItem,
                                      child: Text(valueItem!.cityName??''),
                                    );
                                  }).toList(),
                                ),
                              );
                            }
                          },
                        ),
                        const SizedBox(height: 10),

                        Container(
                          height: 50,
                          width: MediaQuery.of(context).size.width * 1,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: StatefulBuilder(builder: (context, builderState) {
                            return Consumer<AvailabilityController>(
                              builder: (context, customer, child) {
                                if (customer.isLoading) {
                                  return const Center(
                                    child: SizedBox(
                                      height: 20,
                                      width: 20,
                                      child: CircularProgressIndicator(),
                                    ),
                                  );
                                } else {
                                  List<String> uniqueValues = [];

                                  return DropdownButtonHideUnderline(
                                    child: DropdownButton2<CloseCustomer>(
                                      iconStyleData: const IconStyleData(iconSize: 30),
                                      isExpanded: true,
                                      value: selectAvailabilityCustomer,
                                      hint: const Text('Select Customer',style: TextStyle(fontFamily: 'avenirMedium.ttf',),),
                                      onChanged: (selectCustomer) {
                                        selectAvailabilityCustomer = selectCustomer!;
                                        uniqueValues.add(
                                          '${selectCustomer.customerId ?? ''} - ${selectCustomer.customerName ?? ''}',
                                        );
                                        selectAPersonController.text =
                                        '${selectAvailabilityCustomer!.salesPersonId ?? ''} - ${selectAvailabilityCustomer!.salesPersonName ?? ''} ';
                                        builderState(() {});
                                      },
                                      items: customer.availabilityList
                                          .where((customer) {
                                        String combinedValue =
                                            '${customer.customerId ?? ''} - ${customer.customerName ?? ''}';
                                        return !uniqueValues.contains(combinedValue);
                                      })
                                          .map((customer) => DropdownMenuItem<CloseCustomer>(
                                        value: customer,
                                        child: Text(
                                          '${customer.customerId ?? ''} - ${customer.customerName ?? ''} ',
                                        ),
                                      ))
                                          .toList(),
                                      dropdownStyleData: const DropdownStyleData(
                                        maxHeight: 350,
                                      ),
                                      dropdownSearchData: DropdownSearchData(
                                        searchController: selectACustomerController,
                                        // ... (your other search configurations)
                                      ),
                                      onMenuStateChange: (isOpen) {
                                        if (!isOpen) {
                                          // Clear the uniqueValues list when the dropdown is closed
                                          builderState(() {
                                            uniqueValues.clear();
                                          });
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
                          width: MediaQuery
                              .of(context)
                              .size
                              .width * 1,
                          decoration: BoxDecoration(
                              borderRadius:
                              BorderRadius.circular(5),
                              color: ConstColors.darkblue),
                          child: TextButton(
                            onPressed: () async{
                              final queryParams = {
                                if(selectAvailabilityYear?.auditYear.toString() != null)
                                  'audit_year': selectAvailabilityYear?.auditYear.toString(),
                                if (quaters?.quaterValue != null) 'audit_period': quaters!.quaterValue,
                                if(regions?.regionValue.toString() != null)
                                  'region': regions?.regionValue.toString(),

                                if(customerType?.custTypeValue != null)
                                  'customer_type': customerType!.custTypeValue,
                                if(selectCity?.cityName != null)
                                  'city': selectCity!.cityId,
                                if(selectAvailabilityCustomer?.customerId.toString() != null)
                                  'customer_id': selectAvailabilityCustomer?.customerId.toString(),
                                if (auditDateController.text!=null) 's_date': auditDateController.text,
                              };
                              final availList = await   Provider.of<
                                  AvailabilityController>(
                                context,
                                listen: false,
                              ).getAvailabilityData(
                                  queryParams: queryParams);
                              selectAvailabilityCustomer = null;
                              // selectAvailabilitySalesPerson = null;
                              selectAPersonController.text == null;
                              selectAvailabilityYear = null;
                              regions = null;
                              customerType = null;
                              selectCity = null;
                              quaters = null;
                              Navigator.push(context, MaterialPageRoute(builder: (context){
                                return FilteredResultScreen(avalablitylist: availList);
                              }));
                              setState(() {});
                            },
                            child: const Text(
                              "Apply",
                              style: TextStyle(
                                  fontSize: 14,fontFamily: 'avenirMedium.ttf',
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