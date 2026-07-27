import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';
import 'package:keep_screen_on/keep_screen_on.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';
import 'package:provider/provider.dart';
import 'package:retail_audit_app/controller/auditor_controller.dart';
import 'package:retail_audit_app/services/shared_pref_service.dart';
import 'package:retail_audit_app/ui/screens/survey_filter_data.dart';
import '../../constants/constants.dart';
import '../../services/formater.dart';
import '../widgets/regions.dart';
import '../widgets/reuseable_text_field.dart';
import 'availability_filter_data.dart';


class AuditorScreen extends StatefulWidget {
  const AuditorScreen({super.key});

  @override
  State<AuditorScreen> createState() => _AuditorScreenState();
}

class _AuditorScreenState extends State<AuditorScreen> {
  // DateTime fromDate = DateTime.now();
  // DateTime toDate = DateTime.now();
  @override
  void initState() {
    Provider.of<AuditorController>(context, listen: false)
        .getAuditorSDetail();
    Provider.of<AuditorController>(context, listen: false)
        .getAuditorADetail();
    KeepScreenOn.turnOn(withAllowLockWhileScreenOn: true);
    super.initState();
  }
  Regions? regions;
  Year? year;
  Quater? quater;
  CustomerTypes? customerType;
  // void _selectFromDate(BuildContext context) async {
  //   final DateTime? picked = await showDatePicker(
  //       context: context,
  //       initialDate: fromDate,
  //       firstDate: DateTime(2015, 8),
  //       lastDate: DateTime(2101));
  //   if (picked != null && picked != fromDate)
  //     setState(() {
  //       fromDate = picked;
  //     });
  // }

  // void _selectToDate(BuildContext context) async {
  //   final DateTime? picked = await showDatePicker(
  //       context: context,
  //       initialDate: toDate,
  //       firstDate: DateTime(2015, 8),
  //       lastDate: DateTime(2101));
  //   if (picked != null && picked != toDate)
  //     setState(() {
  //       toDate = picked;
  //     });
  // }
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
  final toDateController = TextEditingController();
  final fromDateController = TextEditingController();
  @override
  void dispose() {
    toDateController.dispose();
    fromDateController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      appBar: AppBar(
          automaticallyImplyLeading: false,
          toolbarHeight: 40,
          leading: IconButton(onPressed: (){
            Navigator.pop(context);
          }, icon: Icon(Icons.arrow_back_ios_new_outlined,size: 15,)),
          elevation: 0.0,
          iconTheme: const IconThemeData(color: Colors.white),
          title:Text('Activity Reports',style: TextStyle(color: Colors.white,fontFamily: 'avenirMedium.ttf',fontSize: 16,fontWeight: FontWeight.w700),),
          backgroundColor: ConstColors.greenColor
      ),
      body: LayoutBuilder(
          builder: (BuildContext context, BoxConstraints constraints){
            return Consumer2<AuditorController,AuditorController>(
              builder: (context, auditController,availabilityController, child) {
                if (auditController.auditorSDetail.isEmpty && availabilityController.auditorADetails.isEmpty) {
                  return CircularProgressIndicator(); // or any other placeholder widget
                }
                return Container(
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
                        SizedBox(height: 20),
                        SizedBox(
                          width: MediaQuery.of(context).size.width*0.95,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              Container(
                                height: 55,
                                width: size.width * 0.43,
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(12),
                                  child: DropdownButtonHideUnderline(
                                    child: DropdownButtonFormField<Year>(
                                      focusColor: Colors.white,
                                      iconSize: 30,
                                      elevation: 0,
                                      style: const TextStyle(
                                          fontSize: 16,
                                          color: ConstColors.black,
                                          fontWeight: FontWeight.w600),
                                      value: year,
                                      decoration: const InputDecoration(
                                        contentPadding: EdgeInsets.symmetric(
                                            vertical: 8, horizontal: 16),
                                        label: Text("Year",style: TextStyle(fontFamily: 'avenirMedium.ttf'),),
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
                                           year = newvalue!;
                                         });

                                      },
                                      items: yearList.map((valueItem) {
                                        return DropdownMenuItem(
                                          value: valueItem,
                                          child: Text(valueItem.yearType!),
                                        );
                                      }).toList(),
                                    ),
                                  ),
                                ),
                              ),
                              Container(
                                height: 55,
                                width: MediaQuery.of(context).size.width*0.43,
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
                                      value: quater,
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
                                          quater = newvalue!;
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

                            ],
                          ),
                        ),
                        SizedBox(height: 10),
                        SizedBox(
                          width: MediaQuery.of(context).size.width*0.95,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              Container(
                                height: 55,
                                width: MediaQuery.of(context).size.width*0.43,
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
                                      value: regions,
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
                                      onChanged: (newvalue) {
                                        setState(() {
                                          regions = newvalue!;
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
                              Container(
                                height: 55,
                                width: MediaQuery.of(context).size.width*0.43,
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  // boxShadow: [
                                  //   BoxShadow(
                                  //     color: Colors.blue,
                                  //     blurRadius: 16,
                                  //     offset:
                                  //     const Offset(8, 2), // Shadow position
                                  //   ),
                                  // ],
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(12),
                                  child: DropdownButtonHideUnderline(
                                    child: DropdownButtonFormField<CustomerTypes>(
                                      focusColor: Colors.white,
                                      elevation: 0,
                                      // validator: (v){
                                      //   if(v?.custType == null){
                                      //     return "Customer type is required";
                                      //   }else
                                      //     null;
                                      // },
                                      iconSize: 30,
                                      style: const TextStyle(
                                          fontSize: 14,
                                          color: ConstColors.black,
                                          fontWeight: FontWeight.w600),
                                      value: customerType,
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
                                            color: ConstColors.black,
                                            fontSize: 18),
                                      ),
                                      onTap: () {
                                      },
                                      onChanged: (value) {
                                        setState(() {
                                          customerType = value!;
                                          setState(() {});
                                        });
                                      },
                                      items: customerTypesList.map((
                                          valueItem) {
                                        return DropdownMenuItem(
                                          value: valueItem,
                                          child: Text(
                                              valueItem.custType!),
                                        );
                                      }).toList(),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: 10),
                        SizedBox(
                          width: MediaQuery.of(context).size.width*0.95,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              // Column(crossAxisAlignment: CrossAxisAlignment.start,
                              //   children: [
                              //     Text('To Date', style: TextStyle(fontSize: 16, color: Colors.white,fontFamily: 'avenirMedium.ttf'),),
                              //     Container(
                              //       // height: MediaQuery.of(context).size.height*0.06,
                              //       width: MediaQuery.of(context).size.width*0.43,
                              //       height: 55,
                              //       decoration: BoxDecoration(
                              //           borderRadius: BorderRadius.circular(12),
                              //           color: Colors.white,
                              //          // border: Border.all(color: Colors.black, width: 2),
                              //           boxShadow: [
                              //             BoxShadow(
                              //                 color: Colors.grey,
                              //                 blurRadius: 10,
                              //                 spreadRadius: 1,
                              //                 offset: Offset(0,0),
                              //                 blurStyle: BlurStyle.outer
                              //             )
                              //           ]
                              //       ),
                              //       child: Row(
                              //         mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              //         children: [
                              //           TextButton(
                              //             onPressed: ()
                              //         { _selectFromDate(context);
                              //                },
                              //             child: Text(
                              //               '${fromDate.day}-${fromDate.month}-${fromDate.year}',
                              //               style: TextStyle(fontSize: 16, color: Colors.grey.shade600),
                              //             ),
                              //           ),
                              //         ],
                              //       ),
                              //     ),
                              //   ],
                              // ),
                              SizedBox(
                                height: 55,
                                width: MediaQuery.of(context).size.width * 0.43,
                                child: ReusableTextField(
                                  readonly: true,
                                  label: "To Date",
                                  radiusValue: 4,
                                  controllerField: toDateController,
                                  sufixicon: IconButton(
                                    onPressed: () async {
                                      toDateController.text =
                                      await selectDate(toDateController.text);
                                    },
                                    icon: const Icon(Icons.date_range),
                                  ),
                                ),
                              ),
                              SizedBox(width: 3),
                              SizedBox(
                                height: 55,
                                width: MediaQuery.of(context).size.width * 0.43,
                                child: ReusableTextField(
                                  readonly: true,
                                  label: "From Date",
                                  radiusValue: 4,
                                  controllerField: fromDateController,
                                  sufixicon: IconButton(
                                    onPressed: () async {
                                      fromDateController.text =
                                      await selectDate(fromDateController.text);
                                    },
                                    icon: const Icon(Icons.date_range),
                                  ),
                                ),
                              ),
                              // Column(crossAxisAlignment: CrossAxisAlignment.start,
                              //   children: [
                              //     Text('From Date', style: TextStyle(fontSize: 16, color: Colors.white,fontFamily: 'avenirMedium.ttf'),),
                              //     Container(
                              //       //height: MediaQuery.of(context).size.height*0.06,
                              //       width: MediaQuery.of(context).size.width*0.43,
                              //       height: 55,
                              //       decoration: BoxDecoration(
                              //           borderRadius: BorderRadius.circular(12),
                              //           color: Colors.white,
                              //           boxShadow: [
                              //             BoxShadow(
                              //                 color: Colors.grey,
                              //                 blurRadius: 10,
                              //                 spreadRadius: 1,
                              //                 offset: Offset(0,0),
                              //                 blurStyle: BlurStyle.outer
                              //             )
                              //           ]
                              //       ),
                              //       child: Row(
                              //         mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              //         children: [
                              //           TextButton(
                              //             onPressed: () {
                              //               _selectToDate(context);
                              //             },
                              //
                              //             child: Text(
                              //               '${toDate.day}-${toDate.month}-${toDate.year}',
                              //               style: TextStyle(fontSize: 16,fontFamily: 'avenirMedium.ttf', color: Colors.grey.shade600),
                              //             ),
                              //           ),
                              //         ],
                              //       ),
                              //     ),
                              //   ],
                              // )
                            ],
                          ),
                        ),
                        SizedBox(height: 10),
                        SizedBox(
                          width: MediaQuery.of(context).size.width*0.91,
                          child:ElevatedButton(

                              style: ButtonStyle(
                                  backgroundColor: MaterialStateProperty
                                      .all<Color>(ConstColors.yellowColor),
                                  shape: MaterialStateProperty.all<
                                      RoundedRectangleBorder>(
                                      RoundedRectangleBorder(
                                          borderRadius: BorderRadius
                                              .circular(8),
                                          side: BorderSide(color: Colors.white,width: 2)
                                      )
                                  )
                              ),
                              onPressed: () async{
                                String? userId = AppPreferences.getString(
                                    AppPreferences.userID);
                            final queryParams = {
                              "auditor_id": userId,
                              if (year?.yearType != null) 'audit_year': year!.yearType,
                              if (quater?.quaterValue != null) 'audit_period': quater!.quaterValue,
                              if (regions?.regionValue!= null) 'regions': regions!.regionValue.toString(),
                              if (customerType?.custTypeValue != null) 'customer_type': customerType!.custTypeValue,
                               if (toDateController.text!=null) 's_date': toDateController.text,
                              if (fromDateController.text!=null) 'e_date': fromDateController.text,
                            };
                            // print("quater: ${queryParams}");


                            try {
                              auditController.getAuditorSDetail(
                                  queryParams: queryParams);
                              availabilityController.getAuditorADetail(
                                  queryParam: queryParams);

                              setState(() {});
                            } catch (e) {
                              // Handle exceptions and print the error message
                              print('Exception: $e');
                            };
                              }, child:Text("Show",style: TextStyle(fontWeight:FontWeight.w600,fontSize: 14,color: ConstColors.black),) ),
                        ),
                        SizedBox(height: 10),
                        Container(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            boxShadow: [
                              BoxShadow(
                                color: Colors.grey.withOpacity(0.5),
                                spreadRadius: 6,
                                blurRadius: 6,
                                offset: Offset(0, 3), // changes position of shadow
                              ),
                            ],
                            //borderRadius: BorderRadius.only(topRight: Radius.circular(100), topLeft: Radius.circular(12), bottomLeft: Radius.circular(12), bottomRight: Radius.circular(12))
                            borderRadius: BorderRadius.all(Radius.circular(12)),
                           // border: Border.all(color: Colors.black, width: 2),
                          ),
                          width: MediaQuery.of(context).size.width*0.91,
                          child: Column(
                            children: [
                              Align(
                                  alignment: Alignment.topLeft,
                                  child: Padding(
                                    padding: const EdgeInsets.all(10),
                                    child: Text('Survey', style: TextStyle(fontWeight: FontWeight.bold, fontFamily: 'avenirMedium.ttf',fontSize: 16),),
                                  )),

                              Padding(
                                padding: const EdgeInsets.all(10),

                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                  children: [
                                    Column(
                                      children: [
                                        Center(
                                          child: DecoratedBox(
                                            decoration: BoxDecoration(
                                                shape: BoxShape.circle,
                                                boxShadow: [
                                                  BoxShadow(
                                                      color: ConstColors.blueColor,
                                                      blurRadius: 12,
                                                      spreadRadius: -9,
                                                      offset: Offset(0,0),
                                                      blurStyle: BlurStyle.outer
                                                  )
                                                ]
                                            ),
                                            child: CircularPercentIndicator(
                                              radius: 62,
                                              backgroundWidth: 10,
                                              lineWidth: 10,
                                              // percent: 0.49,
                                              percent: (auditController.auditorSDetail.first.salesPerson!.toDouble() / 100).clamp(0.0, 0.56),
                                              progressColor: ConstColors.greenColor,
                                              backgroundColor: ConstColors.blueColor,
                                              circularStrokeCap: CircularStrokeCap.round,
                                              center: Text('${ValueFormatter.formatPrice(auditController.auditorSDetail.first.salesPerson!)}', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),),
                                            ),
                                          ),
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.all(8.0),
                                          child: ElevatedButton(
                                            style: ButtonStyle(
                                              backgroundColor: MaterialStateProperty.all<Color>(ConstColors.yellowColor),
                                              foregroundColor: MaterialStateProperty.all<Color>(Colors.black),
                                            ),
                                            child: Text('Sales Person', style: TextStyle(fontSize: 14,fontFamily: 'avenirMedium.ttf', fontWeight: FontWeight.bold),),
                                            onPressed: () async{
                                              String? userId = AppPreferences.getString(
                                                  AppPreferences.userID);
                                            final queryParams = {
                                              "auditor_id": userId,
                                              if (regions?.regionValue!= null) 'regions': regions!.regionValue.toString(),
                                              if (year?.yearType != null) 'audit_year': year!.yearType,
                                              if (customerType?.custTypeValue != null) 'customer_type': customerType!.custTypeValue,
                                              if (quater?.quaterValue != null) 'audit_period': quater!.quaterValue,
                                              if (toDateController.text!=null) 's_date': toDateController.text,
                                              if (fromDateController.text!=null) 'e_date': fromDateController.text,
                                            };
                                            try {
                                              final surveryList = await  Provider.of<AuditorController>(
                                                context,
                                                listen: false,
                                              ).getAuditorSurSP(queryParam: queryParams);
                                              // Reset the selected values
                                              Navigator.push(context, MaterialPageRoute(builder: (context){
                                                return Filtersurvey(sales_persons: surveryList);

                                              }));
                                              setState(() {});
                                            } catch (e) {
                                              // Handle exceptions and print the error message
                                              print('Exception: $e');
                                            };
                                            setState(() {
                                              regions = null;
                                              customerType = null;
                                              quater = null;
                                              year=null;
                                              toDateController.text==null;
                                              toDateController.text==null;
                                            });

                                          },),
                                        )
                                      ],
                                    ),

                                    Column(
                                      children: [
                                        Center(
                                          child: DecoratedBox(
                                            decoration: BoxDecoration(
                                                shape: BoxShape.circle,
                                                boxShadow: [
                                                  BoxShadow(
                                                      color: ConstColors.blueColor,
                                                      blurRadius: 12,
                                                      spreadRadius: -9,
                                                      offset: Offset(0,0),
                                                      blurStyle: BlurStyle.outer
                                                  )
                                                ]
                                            ),
                                            child: CircularPercentIndicator(
                                              radius: 62,
                                              backgroundWidth: 10,
                                              lineWidth: 10,
                                              //percent: 0.49,
                                              percent: (auditController.auditorSDetail.first.customer!.toDouble() / 100).clamp(0.0, 0.56),
                                              progressColor: ConstColors.greenColor,
                                              backgroundColor: ConstColors.blueColor,
                                              circularStrokeCap: CircularStrokeCap.round,
                                              center: Text('${ValueFormatter.formatPrice(auditController.auditorSDetail.first.customer!)}', style: TextStyle(fontSize: 20,fontFamily: 'avenirMedium.ttf', fontWeight: FontWeight.bold),),
                                            ),
                                          ),
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.all(8.0),
                                          child: ElevatedButton(
                                            style: ButtonStyle(
                                              backgroundColor: MaterialStateProperty.all<Color>(ConstColors.yellowColor),
                                              foregroundColor: MaterialStateProperty.all<Color>(Colors.black),
                                            ),
                                            child: Text('Customer', style: TextStyle(fontSize: 14, fontFamily: 'avenirMedium.ttf',fontWeight: FontWeight.bold),),
                                            onPressed: ()async{
                                              String? userId = AppPreferences.getString(
                                                  AppPreferences.userID);
                                            final queryParams = {
                                              "auditor_id": userId,
                                              if (regions?.regionValue!= null) 'regions': regions!.regionValue.toString(),
                                              if (year?.yearType != null) 'audit_year': year!.yearType,
                                              if (customerType?.custTypeValue != null) 'customer_type': customerType!.custTypeValue,
                                              if (quater?.quaterValue != null) 'audit_period': quater!.quaterValue,
                                              if (toDateController.text!=null) 's_date': toDateController.text,
                                              if (fromDateController.text!=null) 'e_date': fromDateController.text,
                                            };
                                            try {
                                              final surveryList = await  Provider.of<AuditorController>(
                                                context,
                                                listen: false,
                                              ).getAuditorSurCustomer(queryParam: queryParams);
                                              // Reset the selected values
                                              Navigator.push(context, MaterialPageRoute(builder: (context){
                                                return Filtersurvey(cutomer: surveryList);

                                              }));
                                              setState(() {});
                                            } catch (e) {
                                              // Handle exceptions and print the error message
                                              print('Exception: $e');
                                            };
                                            setState(() {
                                              regions = null;
                                              customerType = null;
                                              quater = null;
                                              year=null;
                                              toDateController.text==null;
                                              toDateController.text==null;
                                            });
                                          },),
                                        )
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                       SizedBox(height: 20),
                        Container(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            boxShadow: [
                              BoxShadow(
                                color: Colors.grey.withOpacity(0.5),
                                spreadRadius: 6,
                                blurRadius: 6,
                                offset: Offset(0, 3), // changes position of shadow
                              ),
                            ],
                            // borderRadius: BorderRadius.only(topRight: Radius.circular(100), topLeft: Radius.circular(12), bottomLeft: Radius.circular(12), bottomRight: Radius.circular(12))
                            borderRadius: BorderRadius.all(Radius.circular(12)),
                           // border: Border.all(color: Colors.black, width: 2),
                          ),
                          width: MediaQuery.of(context).size.width*0.91,
                          child: Column(
                            children: [
                              Align(
                                  alignment: Alignment.topLeft,
                                  child: Padding(
                                    padding: const EdgeInsets.all(10),
                                    child: Text('Availability', style: TextStyle(fontWeight: FontWeight.bold,fontFamily: 'avenirMedium.ttf', fontSize: 16),),
                                  )),
                              Padding(
                                padding: const EdgeInsets.all(10),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                  children: [
                                    Column(
                                      children: [
                                        Center(
                                          child: DecoratedBox(
                                            decoration: BoxDecoration(
                                                shape: BoxShape.circle,
                                                boxShadow: [
                                                  BoxShadow(
                                                      color: ConstColors.blueColor,
                                                      blurRadius: 12,
                                                      spreadRadius: -9,
                                                      offset: Offset(0,0),
                                                      blurStyle: BlurStyle.outer
                                                  )
                                                ]
                                            ),
                                            child: CircularPercentIndicator(
                                              radius: 62,
                                              backgroundWidth: 10,
                                              lineWidth: 10,
                                              // percent: 0.49,
                                              percent: (availabilityController.auditorADetails.first.salesPerson!.toDouble() / 100).clamp(0.0, 0.56),
                                              progressColor: ConstColors.greenColor,
                                              backgroundColor: ConstColors.blueColor,
                                              circularStrokeCap: CircularStrokeCap.round,
                                              center: Text('${ValueFormatter.formatPrice(availabilityController.auditorADetails.first.salesPerson!)}', style: TextStyle(fontSize: 20,fontFamily: 'avenirMedium.ttf', fontWeight: FontWeight.bold),),
                                            ),
                                          ),
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.all(8.0),
                                          child: ElevatedButton(
                                            style: ButtonStyle(
                                              backgroundColor: MaterialStateProperty.all<Color>(ConstColors.yellowColor),
                                              foregroundColor: MaterialStateProperty.all<Color>(Colors.black),
                                            ),
                                            child: Text('Sales Person', style: TextStyle(fontSize: 14,fontFamily: 'avenirMedium.ttf', fontWeight: FontWeight.bold),),onPressed: () async{
                                            String? userId = AppPreferences.getString(
                                                AppPreferences.userID);
                                            final queryParams = {
                                              "auditor_id": userId,
    if (regions?.regionValue!= null) 'regions': regions!.regionValue.toString(),
    if (year?.yearType != null) 'audit_year': year!.yearType,
    if (customerType?.custTypeValue != null) 'customer_type': customerType!.custTypeValue,
    if (quater?.quaterValue != null) 'audit_period': quater!.quaterValue,
      if (toDateController.text!=null) 's_date': toDateController.text,
      if (fromDateController.text!=null) 'e_date': fromDateController.text,
    };
    try {
    final surveryList = await  Provider.of<AuditorController>(
    context,
    listen: false,
    ).getAvailabilitySp(queryParam: queryParams);
    // Reset the selected values
    Navigator.push(context, MaterialPageRoute(builder: (context){
    return FilterAvailability(sales_persons: surveryList);

    }));
    setState(() {});
    } catch (e) {
    // Handle exceptions and print the error message
    print('Exception: $e');
    };
    setState(() {
      regions = null;
      customerType = null;
      quater = null;
      year=null;
      toDateController.text==null;
      toDateController.text==null;
    });
    },
                                              //Navigator.push(context, MaterialPageRoute(builder: (context)=> AvailabilitySalesPerson()));
                                         ),
                                        )
                                      ],
                                    ),
                                    Column(
                                      children: [
                                        Center(
                                          child: DecoratedBox(
                                            decoration: BoxDecoration(
                                                shape: BoxShape.circle,
                                                boxShadow: [
                                                  BoxShadow(
                                                      color: ConstColors.blueColor,
                                                      blurRadius: 12,
                                                      spreadRadius: -9,
                                                      offset: Offset(0,0),
                                                      blurStyle: BlurStyle.outer
                                                  )
                                                ]
                                            ),
                                            child: CircularPercentIndicator(
                                              radius: 62,
                                              backgroundWidth: 10,
                                              lineWidth: 10,
                                              // percent: 0.49,
                                              percent: (availabilityController.auditorADetails.first.customer!.toDouble() / 100).clamp(0.0, 0.56),
                                              progressColor: ConstColors.greenColor,
                                              backgroundColor: ConstColors.blueColor,
                                              circularStrokeCap: CircularStrokeCap.round,
                                              center: Text('${ValueFormatter.formatPrice(availabilityController.auditorADetails.first.customer!)}', style: TextStyle(fontSize: 20,fontFamily: 'avenirMedium.ttf', fontWeight: FontWeight.bold),),
                                            ),
                                          ),
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.all(8.0),
                                          child: ElevatedButton(
                                            style: ButtonStyle(
                                              backgroundColor: MaterialStateProperty.all<Color>(ConstColors.yellowColor),
                                              foregroundColor: MaterialStateProperty.all<Color>(Colors.black),
                                            ),
                                            child: Text('Customer', style: TextStyle(fontSize: 14,fontFamily: 'avenirMedium.ttf', fontWeight: FontWeight.bold),),onPressed: () async{
                                            String? userId = AppPreferences.getString(
                                                AppPreferences.userID);
                                            final queryParams = {
                                              "auditor_id": userId,
            if (regions?.regionValue!= null) 'regions': regions!.regionValue.toString(),
            if (year?.yearType != null) 'audit_year': year!.yearType,
            if (customerType?.custTypeValue != null) 'customer_type': customerType!.custTypeValue,
            if (quater?.quaterValue != null) 'audit_period': quater!.quaterValue,
              if (toDateController.text!=null) 's_date': toDateController.text,
              if (fromDateController.text!=null) 'e_date': fromDateController.text,
            };
            try {
            final surveryList = await  Provider.of<AuditorController>(
            context,
            listen: false,
            ).getAvailabilityCust(queryParam: queryParams);
            // Reset the selected values
            Navigator.push(context, MaterialPageRoute(builder: (context){
            return FilterAvailability(cutomer: surveryList);

            }));
            setState(() {});
            } catch (e) {
            // Handle exceptions and print the error message
            print('Exception: $e');
            };
            setState(() {
              regions = null;
              customerType = null;
              quater = null;
              year=null;
              toDateController.text==null;
              toDateController.text==null;
            });
            },
                                           // Navigator.push(context, MaterialPageRoute(builder: (context)=> AvailabilityCustomer()));
                                         ),
                                        )
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: 20,)
                      ],
                    ),
                   ),
                 );
              }
            );
          }
      ),
    );
    }
}